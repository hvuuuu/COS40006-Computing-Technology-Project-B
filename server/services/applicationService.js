import connection from '../config/db.js';

export const getInfluencerInfo = (campaignId) => {
    return new Promise((resolve, reject) => {
        const query = `
            SELECT ca.application_id, ca.resume_file, ca.similarity_score, ca.explanation, ia.*, ip.*, tt.*
            FROM CampaignApplication ca
            JOIN InfluencerAccount ia ON ca.influencer_id = ia.influencer_id
            JOIN InfluencerProfile ip ON ia.influencer_id = ip.influencer_id
            JOIN tiktok_data tt ON ip.influencer_id = tt.influencer_id
            WHERE ca.campaign_id = ? AND ca.state = 0
        `;
        
        connection.query(query, [campaignId], (err, results) => {
            if (err) return reject(err);
            resolve(results);
        });
    });
};

export const getAcceptedKOLs = (campaignId) => {
    return new Promise((resolve, reject) => {
        const query = `
            SELECT ia.*, tt.*
            FROM AcceptedApplication aa
            JOIN InfluencerAccount ia ON aa.influencer_id = ia.influencer_id
            JOIN tiktok_data tt ON ia.influencer_id = tt.influencer_id
            WHERE aa.campaign_id = ?
        `;
        
        connection.query(query, [campaignId], (err, results) => {
            if (err) return reject(err);
            resolve(results);
        });
    });
};


export const approveInfluencer = (applicationId) => {
    return new Promise((resolve, reject) => {
        const insertQuery = `
            INSERT INTO AcceptedApplication (application_id, influencer_id, campaign_id)
            SELECT application_id, influencer_id, campaign_id
            FROM CampaignApplication
            WHERE application_id = ?
        `;

        connection.query(insertQuery, [applicationId], (err, results) => {
            if (err) return reject(err);

            const updateQuery = `
                UPDATE CampaignApplication
                SET state = 1
                WHERE application_id = ?
            `;

            connection.query(updateQuery, [applicationId], (err, results) => {
                if (err) return reject(err);
                resolve(results);
            });
        });
    });
};

export const deleteInfluencer = (applicationId) => {
    return new Promise((resolve, reject) => {
        const updateQuery = `
            UPDATE CampaignApplication
            SET state = 2
            WHERE application_id = ?
        `;

        connection.query(updateQuery, [applicationId], (err, results) => {
            if (err) return reject(err);
            resolve(results);
        });
    });
};

export const updateScore = (applicationId, similarityScore) => {
    return new Promise((resolve, reject) => {
        const query = `
            UPDATE CampaignApplication
            SET similarity_score = ?
            WHERE application_id = ?
        `;

        connection.query(query, [similarityScore, applicationId], (err, results) => {
            if (err) return reject(err);
            resolve(results);
        });
    });
}

export const updateExplanations = (applicationId, explanation) => {
    return new Promise((resolve, reject) => {
        const query = `
            UPDATE CampaignApplication
            SET explanation = ?
            WHERE application_id = ?
        `;

        connection.query(query, [explanation, applicationId], (err, results) => {
            if (err) return reject(err);
            resolve(results);
        });
    });
}
