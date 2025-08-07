from fastapi import FastAPI, HTTPException
from pydantic import BaseModel
from googletrans import Translator
import pickle
import requests
import numpy as np
import uvicorn
from sklearn.metrics.pairwise import cosine_similarity
import json

app = FastAPI()

# Load the trained AI model
try:
    with open("models/final_model.pkl", "rb") as file:
        model = pickle.load(file)  # Ensure it's a trained KNN model
except Exception as e:
    raise RuntimeError(f"Failed to load model: {e}")

# Define the input schema
class Criteria(BaseModel):
    followers: float
    views: float
    likes: float
    comments: float
    shares: float
    engagement_rate: float
    campaign_description: str  

class ExplainationCriteria(BaseModel):
    nick_name: str
    reason: str
    followers: int
    views: int
    likes: int
    comments: int
    shares: int
    engagement_rate: float
    similarity_score: float
    campaign_description: str
   
def extract_campaign_criteria(text :str):
    res = requests.post('http://ollama:11434/api/generate', json={
        "prompt": f"""
            Return only the following JSON format without explanation or analysis:

            {{
                "followers_range": "follower_min-follower_max",
                "views_range": "view_min-view_max",
                "likes_range": "like_min-like_max",
                "comments_range": "comment_min-comment_max",
                "shares_range": "share_min-share_max"
            }}

            Rules:
            - Extract numbers exactly as written in the campaign data.
            - Do not infer or modify values—only copy explicitly stated numbers.
            - Use numerical format without thousand separators (e.g., use 1000000 instead of 1.000.000).
            - If only one value is provided for a metric, set both min and max to that value (e.g., "20000-20000").
            - If no values are specified for either min or max, default to "0-0".
            - Ensure that both min and max values are integers.
            - Do not allow formats like "min-0" or "0-max". Use "0-0" only when both values are missing.
            - Always return JSON format without explanations.

            Extract details from this campaign description:
            Campaign Data: {text}
            """,
        "stream" : False,
        "model" : "mistral:7b-instruct-q4_0"
    })

    try:
        response_data = res.json().get('response', '')
        Translator().translate(response_data, dest='vi').text
        response_data = json.loads(response_data)
        return response_data
    except (json.JSONDecodeError, HTTPException) as e:
        raise RuntimeError(f"Failed to extract campaign criteria: {str(e)}")


def keep_json(text):
    start = text.find('```json')
    if start == -1:
        raise ValueError("No JSON object found in the text")
    start = text.find('{', start)
    end = text.rfind('}') + 1
    if start == -1 or end == -1:
        raise ValueError("No JSON object found in the text")
    return text[start:end]

@app.get("/")
def home():
    return "Expose APIs from AI model"

@app.post("/predict")
def predict(criteria: Criteria):
    try:
        # Convert input into NumPy array
        influencer_features = np.array([[criteria.followers, criteria.views, criteria.likes, 
                                         criteria.comments, criteria.shares, criteria.engagement_rate]])

        # Get neighbors from KNN model (use n_neighbors=5 to get top 5 closest matches)
        distances, indices = model.kneighbors(influencer_features, n_neighbors=5)
        
        # Extract nearest influencers
        recommended_influencers = indices.flatten().tolist()  

        # Extract campaign criteria from description
        campaign_criteria = extract_campaign_criteria(criteria.campaign_description)
        
        # Extract min and max values from range strings
        def extract_range(range_str):
            if '-' in range_str:
                min_value_str, max_value_str = range_str.split('-')
                if min_value_str in ["", "N/A"]:
                    min_value_str = max_value_str if max_value_str not in ["", "N/A"] else "0"
                if max_value_str in ["", "N/A"]:
                    max_value_str = min_value_str if min_value_str not in ["", "N/A"] else "0"
                min_val = float(min_value_str) if min_value_str not in ["", "N/A"] else 0.0
                max_val = float(max_value_str) if max_value_str not in ["", "N/A"] else 0.0
            else:
                min_val = max_val = float(range_str) if range_str not in ["", "N/A"] else 0.0
            return min_val, max_val

        followers_min, followers_max = extract_range(campaign_criteria["followers_range"])
        views_min, views_max = extract_range(campaign_criteria["views_range"])
        likes_min, likes_max = extract_range(campaign_criteria["likes_range"])
        comments_min, comments_max = extract_range(campaign_criteria["comments_range"])
        shares_min, shares_max = extract_range(campaign_criteria["shares_range"])

        # Compute average values for engagement rate calculation
        avg_views = (views_min + views_max) / 2
        avg_followers = (followers_min + followers_max) / 2
        avg_likes = (likes_min + likes_max) / 2
        avg_comments = (comments_min + comments_max) / 2
        avg_shares = (shares_min + shares_max) / 2

        # Calculate engagement rate
        engagement_rate = ((avg_likes + avg_comments + avg_shares) / avg_followers) * 100 if avg_followers > 0 else 0

        # Apply a logarithmic scaling factor to dampen ER for large accounts
        scaleFactor = 1 / np.log10(avg_followers + 10)  # Adjusts ER downward for large influencers
        engagement_rate = engagement_rate * scaleFactor

        # Convert extracted campaign criteria into NumPy array
        campaign_features = np.array([[avg_followers, avg_views, avg_likes, avg_comments, avg_shares, engagement_rate]])

        # Compute cosine similarity (higher values = more similar)
        similarity_score = cosine_similarity(influencer_features, campaign_features).flatten()[0]

        return {
            "similarity_rate": float(similarity_score), 
            "recommended_influencers": recommended_influencers,  
            "campaign_feature": {
                "followers_range": [followers_min, followers_max],
                "avg_followers_of_campaign": avg_followers,
                
                "views_range": [views_min, views_max],
                "avg_views_of_campaign": avg_views,
                
                "likes_range": [likes_min, likes_max],
                "avg_likes_of_campaign": avg_likes,
                
                "comments_range": [comments_min, comments_max],
                "avg_comments_of_campaign": avg_comments,
                
                "shares_range": [shares_min, shares_max],
                "avg_shares_of_campaign": avg_shares,

                "engagement_rate": engagement_rate
            }
        }

    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))
    
@app.post("/explain")
def explain(request: ExplainationCriteria):
    text = f"""
        nick_name: {request.nick_name}
        reason: {request.reason}
        followers: {request.followers}
        views: {request.views}
        likes: {request.likes}
        comments: {request.comments}
        shares: {request.shares}
        engagement_rate: {request.engagement_rate}
        similarity_score: {request.similarity_score}
        campaign_description: {request.campaign_description}
    """
    res = requests.post('http://ollama:11434/api/generate', json={
        "prompt": f"""
            Generate ONE paragraph (less than 100 words) following this structure: 
            {request.nick_name} received {request.similarity_score}% similarity score due to alignment with the campaign. With [num_followers], [num_views], [num_likes], [num_comments], [num_share_videos], and [engagement_rate]% engagement rate, this candidate [satisfied] [specific requirement]. [Strengths from video requirements/hashtags]. [Final compatibility statement].

            RULES: 
            - Start with the exact score and the brand's campaign goal from the description. 
            - Format all numbers without commas/dots for thousands (e.g., 1000000 followers, 5000 views)
            - Keep decimal points ONLY for engagement rate (e.g., 9.08% not 9,08%)
            - Compare metrics to campaign targets, mention ONLY gaps where creator's metric is BELOW target
            - For ranges (e.g., 1-3M), treat the lower value as the minimum. 
            - Use only "{request.nick_name}" or "this candidate". 
            - Use only data from {text} with NO external information; if campaign descriptions are missing, do not add any new data. 
            - Output MUST be enclosed in double quotes ("...") with NO escape characters or line breaks.
        """,
        "stream" : False,
        "model" : "mistral:7b-instruct-q4_0"
    })

    try:
        response_data = res.json().get('response', '').strip('"')
        translated_text = Translator().translate(response_data, dest='vi').text
        return translated_text
    except (json.JSONDecodeError, HTTPException) as e:
        raise RuntimeError(f"Failed to extract campaign criteria: {str(e)}")

# Run server
if __name__ == "__main__":
    uvicorn.run(app, host="0.0.0.0", port=5001)
