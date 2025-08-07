import connection from "../config/db.js";

//Service: This service receives requests from fetching all influencers
export const fetchAllInfluencers = () => {
    return new Promise((resolve, reject) => {
        const query = `
            SELECT InfluencerProfile.*, InfluencerAccount.* 
            FROM InfluencerProfile 
            JOIN InfluencerAccount ON InfluencerProfile.influencer_id = InfluencerAccount.influencer_id
        `;
        connection.query(query, (err, results) => {
            if (err) {
                return reject(err);
            }
            resolve(results);
        });
    });
};

//Service: This service receives requests from fetching influencer based on name and ID
export const fetchInfluencerById = (id) => {
    return new Promise((resolve, reject) => {
        const query = `
            SELECT InfluencerProfile.*, InfluencerAccount.* 
            FROM InfluencerProfile 
            JOIN InfluencerAccount ON InfluencerProfile.influencer_id = InfluencerAccount.influencer_id 
            WHERE InfluencerAccount.influencer_id = ?
        `;
        connection.query(query, [id], (err, results) => {
            if (err) {
                return reject(err);
            }
            resolve(results);
        });
    });
};


//Service: This service receives requests from searching and filtering influencers by business
export const searchAndFilterInfluencers = (searchData) => {
    const { searchQuery, field, num, loc } = searchData;
    let query = `
        SELECT InfluencerProfile.*, InfluencerAccount.*, tiktok_data.* 
        FROM InfluencerProfile 
        JOIN InfluencerAccount ON InfluencerProfile.influencer_id = InfluencerAccount.influencer_id 
        JOIN tiktok_data ON InfluencerProfile.influencer_id = tiktok_data.influencer_id
        WHERE 1=1
    `;
    const queryParams = [];

    if (searchQuery) {
        query += ' AND InfluencerAccount.nick_name LIKE ?';
        queryParams.push(`%${searchQuery}%`);
    }
    if (field && field.length > 0) {
        const fieldConditions = field.map(() => 'InfluencerProfile.experience_field LIKE ?').join(' OR ');
        query += ` AND (${fieldConditions})`;
        field.forEach(a => queryParams.push(`%${a}%`));
    }
    if (loc && loc.length > 0) {
        const locationConditions = loc.map(() => 'InfluencerProfile.work_location LIKE ?').join(' OR ');
        query += ` AND (InfluencerProfile.work_location = 'Toàn quốc' OR (${locationConditions}))`;
        loc.forEach(l => queryParams.push(`%${l}%`));
    }
    if (num && num.length > 0) {
        const numConditions = num.map(range => {
            if (range === '< 10K') return 'tiktok_data.followers < 10000';
            if (range === '10K - 50K') return 'tiktok_data.followers BETWEEN 10000 AND 50000';
            if (range === '50K - 100K') return 'tiktok_data.followers BETWEEN 50000 AND 100000';
            if (range === '100K - 500K') return 'tiktok_data.followers BETWEEN 100000 AND 500000';
            if (range === '> 500K') return 'tiktok_data.followers > 500000';
        }).join(' OR ');
        query += ` AND (${numConditions})`;
    }

    return new Promise((resolve, reject) => {
        connection.query(query, queryParams, (err, results) => {
            if (err) return reject(err);
            resolve(results);
        });
    });
};

// Service: This service receives requests from adding an influencer to the saved list
export const saveInfluencer = (business_id, influencer_id) => {
    const query = 'INSERT INTO InfluencerSavelist (business_id, influencer_id) VALUES (?, ?)';

    return new Promise((resolve, reject) => {
        connection.query(query, [business_id, influencer_id], (err, results) => {
            if (err) return reject(err);
            resolve(results);
        });
    });
};

// Service: This service receives requests from removing an influencer from the saved list
export const unsaveInfluencer = (business_id, influencer_id) => {
    const query = 'DELETE FROM InfluencerSavelist WHERE business_id = ? AND influencer_id = ?';

    return new Promise((resolve, reject) => {
        connection.query(query, [business_id, influencer_id], (err, results) => {
            if (err) return reject(err);
            resolve(results);
        });
    });
};

// Service: This service receives requests from fetching saved influencers in the business's saved list
export const fetchSavedInfluencers = (business_id) => {
    const query = `
        SELECT InfluencerProfile.*, InfluencerAccount.*, tiktok_data.*
        FROM InfluencerProfile
        JOIN InfluencerAccount ON InfluencerProfile.influencer_id = InfluencerAccount.influencer_id
        JOIN InfluencerSavelist ON InfluencerProfile.influencer_id = InfluencerSavelist.influencer_id
        JOIN tiktok_data ON InfluencerProfile.influencer_id = tiktok_data.influencer_id
        WHERE InfluencerSavelist.business_id = ?
    `;

    return new Promise((resolve, reject) => {
        connection.query(query, [business_id], (err, results) => {
            if (err) return reject(err);
            resolve(results);
        });
    });
};

// Service: This service receives requests from fetching a single saved influencer in the business's saved list
export const fetchSavedInfluencer = (business_id, influencer_id) => {
    const query = `
        SELECT InfluencerProfile.*, InfluencerAccount.*, tiktok_data.*
        FROM InfluencerProfile
        JOIN InfluencerAccount ON InfluencerProfile.influencer_id = InfluencerAccount.influencer_id
        JOIN InfluencerSavelist ON InfluencerProfile.influencer_id = InfluencerSavelist.influencer_id
        JOIN tiktok_data ON InfluencerProfile.influencer_id = tiktok_data.influencer_id
        WHERE InfluencerSavelist.business_id = ? AND InfluencerSavelist.influencer_id = ?
    `;

    return new Promise((resolve, reject) => {
        connection.query(query, [business_id, influencer_id], (err, results) => {
            if (err) return reject(err);
            resolve(results);
        });
    });
};

// Service: This service receives requests from fetching information about current-login influencer
export const fetchCurrentLoginInfluencer = (influencer_id) => {
    const query = `
    SELECT 
      ia.influencer_id,
      ia.name,
      ia.nick_name,
      ia.email,
      ia.phone_number, 
      ip.biography,
      ip.work_location,
      ip.experience_field,
      ip.tiktok_url
    FROM 
      InfluencerAccount AS ia
    INNER JOIN 
      InfluencerProfile AS ip 
    ON 
      ia.influencer_id = ip.influencer_id
    WHERE 
      ia.influencer_id = ?
  `;

    return new Promise((resolve, reject) => {
        connection.query(query, [influencer_id], (err, results) => {
            if (err) return reject(err);
            if (results.length === 0) return reject(new Error('Influencer profile information not found'));
            resolve(results[0]);
        });
    });
};

// Service: This service update influencer profile data
export const updateInfluencerProfile = (influencer_id, updateData) => {
    const {
        name,
        nick_name,
        email,
        phone_number,
        biography,
        work_location,
        experience_field,
        tiktok_url
    } = updateData;

    const updateInfluencerAccount = `
        UPDATE InfluencerAccount 
        SET name = ?, nick_name = ?, email = ?, phone_number = ?
        WHERE influencer_id = ?
    `;

    const updateInfluencerProfile = `
        UPDATE InfluencerProfile 
        SET biography = ?, work_location = ?, experience_field = ?, tiktok_url = ?
        WHERE influencer_id = ?
    `;

    return new Promise((resolve, reject) => {
        connection.beginTransaction(err => {
            if (err) return reject(err);

            connection.query(updateInfluencerAccount, 
                [name, nick_name, email, phone_number, influencer_id], 
                (err) => {
                    if (err) {
                        return connection.rollback(() => reject(err));
                    }

                    connection.query(updateInfluencerProfile, 
                        [biography, work_location, experience_field, tiktok_url, influencer_id], 
                        (err) => {
                            if (err) {
                                return connection.rollback(() => reject(err));
                            }

                            connection.commit(err => {
                                if (err) {
                                    return connection.rollback(() => reject(err));
                                }
                                resolve();
                            });
                        }
                    );
                }
            );
        });
    });
};

export const fetchInfluencerImages = async (influencer_id) => {
    const query = `
        SELECT avatar_image, background_image
        FROM InfluencerProfile
        WHERE influencer_id = ?
    `;

    return new Promise((resolve, reject) => {
        connection.query(query, [influencer_id], (err, results) => {
            if (err) return reject(err);
            if (results.length === 0) return reject(new Error('No images found for the influencer'));
            resolve(results[0]);
        });
    });
};

export const updateInfluencerImages = (influencerId, updateFields) => {
    const query = `
        UPDATE InfluencerProfile
        SET ${updateFields.join(', ')}
        WHERE influencer_id = ?
    `;
    return new Promise((resolve, reject) => {
        connection.query(query, [influencerId], (err, results) => {
            if (err) {
                return reject(err);
            }
            resolve(results);
        });
    });
};

export const updateInfluencerCV = (influencerId, campaignId, cvUrl) => {
    const query = `
        UPDATE CampaignApplication
        SET resume_file = ?
        WHERE influencer_id = ? AND campaign_id = ?
    `;
    return new Promise((resolve, reject) => {
        connection.query(query, [cvUrl, influencerId, campaignId], (err, results) => {
            if (err) {
                return reject(err);
            }
            resolve(results);
        });
    });
};