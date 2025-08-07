import connection from "../config/db.js";

// Service: Fetch a single influencer criteria using campaign_id and influencer_id from CampaignApplication table
export const getInfluencerCriteriaByApplication = (campaignID, influencerID) => {
    return new Promise((resolve, reject) => {
        const query = `
            SELECT tt.influencer_id, tt.followers, tt.num_views, tt.num_likes, tt.num_comments, tt.num_shares, tt.engagement_rate,
            ca.apply_campaign_reason, ca.similarity_score, ia.nick_name
            FROM CampaignApplication ca
            JOIN tiktok_data tt ON ca.influencer_id = tt.influencer_id
            JOIN InfluencerAccount ia ON ca.influencer_id = ia.influencer_id
            WHERE ca.campaign_id = ? AND ca.influencer_id = ?
        `;
        connection.query(query, [campaignID, influencerID], (err, results) => {
            if (err) {
                return reject(err);
            }
            resolve(results.length > 0 ? results[0] : null); // Return a single influencer criteria or null if no results
        });
    });
};

//Service: Fetch campaign description by campaign_id and use it as an input for APIs endpoint /predict of the AI model
export const getCampaignDescription = (campaignID) => {
    return new Promise((resolve, reject) => {
        const query = `SELECT description FROM Campaign WHERE campaign_id = ?`;
        connection.query(query, [campaignID], (err, results) => {
            if (err) return reject(err);
            resolve(results.length > 0 ? results[0].description : null);
        });
    });
};