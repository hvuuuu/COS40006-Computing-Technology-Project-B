import axios from "axios";
import { getInfluencerCriteriaByApplication, getCampaignDescription } from "../services/recommendAlgoService.js";

// Controller: Calculate similarity using influencer criteria and campaign description
export const calculateSimilarity = async (req, res) => {
    try {
        const campaignID = req.params.id;
        const influencerID = req.params.influencer_id;
        console.log("Campaign ID received:", campaignID);
        console.log("Influencer ID received:", influencerID);

        // 1. Fetch influencer criteria
        const influencerCriteria = await getInfluencerCriteriaByApplication(campaignID, influencerID);
        if (!influencerCriteria) {
            return res.status(404).json({ error: "Influencer criteria not found for this campaign and influencer" });
        }

        // 2. Fetch campaign description
        const campaignDescription = await getCampaignDescription(campaignID);
        if (!campaignDescription) {
            return res.status(404).json({ error: "Campaign description not found" });
        }

        // 3. Send influencer criteria + campaign description to AI model
        const requestData = {
            followers: influencerCriteria.followers,
            views: influencerCriteria.num_views,
            likes: influencerCriteria.num_likes,
            comments: influencerCriteria.num_comments,
            shares: influencerCriteria.num_shares,
            engagement_rate: influencerCriteria.engagement_rate,
            campaign_description: campaignDescription, 
        };
        try {
            const aiResponse = await axios.post('http://ai_integration:5001/predict', requestData);
            const similarityResult = {
                influencer_id: influencerCriteria.influencer_id,
                similarity_rate: aiResponse.data.similarity_rate,
                campaign_feature: aiResponse.data.campaign_feature 
            };
            console.log("Similarity result:", similarityResult);

            // 4. Send response back to frontend
            res.json(similarityResult);

        } catch (aiError) {
            console.error(`Error processing influencer ${influencerCriteria.influencer_id}:`, aiError.response ? aiError.response.data : aiError.message);
            res.status(500).json({
                error: "Error processing similarity",
                details: aiError.response ? aiError.response.data : aiError.message
            });
        }

    } catch (err) {
        console.error("Error calculating similarity:", err);
        res.status(500).json({
            error: "Error calculating similarity",
            details: err.message
        });
    }
};

// Controller: Explain similarity using influencer criteria and campaign description
export const explainSimilarityRate = async (req, res) => {
    try {
        const campaignID = req.params.id;
        const influencerID = req.params.influencer_id;
        console.log("CID received:", campaignID);
        console.log("IID received:", influencerID);

        // 1. Fetch influencer criteria
        const influencerCriteria = await getInfluencerCriteriaByApplication(campaignID, influencerID);
        if (!influencerCriteria) {
            return res.status(404).json({ error: "Influencer criteria not found for this campaign and influencer" });
        }

        // 2. Fetch campaign description
        const campaignDescription = await getCampaignDescription(campaignID);
        if (!campaignDescription) {
            return res.status(404).json({ error: "Campaign description not found" });
        }

        // 3. Send influencer criteria + campaign description to AI model
        const requestData = {
            nick_name: influencerCriteria.nick_name,
            reason: influencerCriteria.apply_campaign_reason,
            followers: influencerCriteria.followers,
            views: influencerCriteria.num_views,
            likes: influencerCriteria.num_likes,
            comments: influencerCriteria.num_comments,
            shares: influencerCriteria.num_shares,
            engagement_rate: influencerCriteria.engagement_rate,
            similarity_score: influencerCriteria.similarity_score,
            campaign_description: campaignDescription, 
        };
        console.log("Request data to AI model:", requestData);
        try {
            const aiResponse = await axios.post('http://ai_integration:5001/explain', requestData);
            const similarityResult = aiResponse.data;
            console.log("Similarity result:", similarityResult);

            // 4. Send response back to frontend
            res.json(similarityResult);

        } catch (aiError) {
            console.error(`Error processing influencer ${influencerCriteria.influencer_id}:`, aiError.response ? aiError.response.data : aiError.message);
            res.status(500).json({
                error: "Error processing similarity",
                details: aiError.response ? aiError.response.data : aiError.message
            });
        }

    } catch (err) {
        console.error("Error explaining similarity:", err);
        res.status(500).json({
            error: "Error explainingsimilarity",
            details: err.message
        });
    }
};