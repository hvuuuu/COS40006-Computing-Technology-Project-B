import connection from '../config/db.js';

export const deleteCampaignById = async (campaignId) => {
    const deleteAcceptedApplicationQuery = 'DELETE FROM AcceptedApplication WHERE campaign_id = ?';
    const deleteCampaignQuery = 'DELETE FROM Campaign WHERE campaign_id = ?';

    return new Promise((resolve, reject) => {
        connection.beginTransaction((err) => {
            if (err) return reject(err);

            connection.query(deleteAcceptedApplicationQuery, [campaignId], (err) => {
                if (err) {
                    return connection.rollback(() => reject(err));
                }

                connection.query(deleteCampaignQuery, [campaignId], (err, results) => {
                    if (err) {
                        return connection.rollback(() => reject(err));
                    }

                    connection.commit((err) => {
                        if (err) {
                            return connection.rollback(() => reject(err));
                        }
                        resolve(results);
                    });
                });
            });
        });
    });
};

export const deleteSavelistByCampaignId = (campaignId) => {
    const query = 'DELETE FROM CampaignSavelist WHERE campaign_id = ?';

    return new Promise((resolve, reject) => {
        connection.query(query, [campaignId], (err, results) => {
            if (err) return reject(err);
            resolve(results);
        });
    });
};


export const deleteMilestonesByCampaignId = (campaignId) => {
    const query = 'DELETE FROM CampaignMilestone WHERE campaign_id = ?';

    return new Promise((resolve, reject) => {
        connection.query(query, [campaignId], (err, results) => {
            if (err) return reject(err);
            resolve(results);
        });
    });
};

export const deleteTasksByCampaignId = (campaignId) => {
    const query = 'DELETE FROM Task WHERE campaign_id = ?';

    return new Promise((resolve, reject) => {
        connection.query(query, [campaignId], (err, results) => {
            if (err) return reject(err);
            resolve(results);
        });
    });
};

export const deleteApplicationById = (applicationId) => {
    const deleteAcceptedApplicationQuery = 'DELETE FROM AcceptedApplication WHERE application_id = ?';
    const deleteApplicationQuery = 'DELETE FROM CampaignApplication WHERE application_id = ?';

    return new Promise((resolve, reject) => {
        connection.beginTransaction((err) => {
            if (err) return reject(err);

            connection.query(deleteAcceptedApplicationQuery, [applicationId], (err) => {
                if (err) {
                    return connection.rollback(() => reject(err));
                }

                connection.query(deleteApplicationQuery, [applicationId], (err, results) => {
                    if (err) {
                        return connection.rollback(() => reject(err));
                    }

                    connection.commit((err) => {
                        if (err) {
                            return connection.rollback(() => reject(err));
                        }
                        resolve(results);
                    });
                });
            });
        });
    });
};

export const updateCampaignById = (campaignId, campaignData) => {
    const { campaignName, industry, platform, location, candidateCount, followerCount, payment, description } = campaignData;

    const query = `
    UPDATE Campaign
    SET campaign_title = ?, industry = ?, platform = ?, location = ?, number_of_application = ?, followerCount = ?, prize = ?, description = ?
    WHERE campaign_id = ?
  `;

    return new Promise((resolve, reject) => {
        connection.query(query, [campaignName, industry, platform, location, candidateCount, followerCount, payment, description, campaignId], (err, results) => {
            if (err) return reject(err);
            resolve(results);
        });
    });
};

export const updateMilestonesByCampaignId = (campaignId, milestones) => {
    const deleteQuery = 'DELETE FROM CampaignMilestone WHERE campaign_id = ?';
    const insertQuery = `
        INSERT INTO CampaignMilestone (campaign_id, milestone_title, milestone_start_date, milestone_end_date)
        VALUES ?
    `;

    const milestoneValues = milestones.map((milestone) => [campaignId, milestone.name, milestone.startDate, milestone.endDate]);

    return new Promise((resolve, reject) => {
        connection.beginTransaction((err) => {
            if (err) return reject(err);

            connection.query(deleteQuery, [campaignId], (err) => {
                if (err) {
                    return connection.rollback(() => reject(err));
                }

                connection.query(insertQuery, [milestoneValues], (err) => {
                    if (err) {
                        return connection.rollback(() => reject(err));
                    }

                    connection.commit((err) => {
                        if (err) {
                            return connection.rollback(() => reject(err));
                        }
                        resolve();
                    });
                });
            });
        });
    });
};

//Service: This service receives requests from fetching all campaign controller
export const fetchAllCampaigns = () => {
    return new Promise((resolve, reject) => {
        const query = 'SELECT * FROM Campaign';
        connection.query(query, (err, results) => {
            if (err) {
                return reject(err);
            }
            resolve(results);
        });
    });
};

//Service: This service receives requests from fetching campaign based on business ID controller
export const fetchCampaignsByBusinessId = (business_id) => {
    return new Promise((resolve, reject) => {
        const query = 'SELECT * FROM Campaign WHERE business_id = ?';
        connection.query(query, [business_id], (err, results) => {
            if (err) {
                return reject(err);
            }
            resolve(results);
        });
    });
};

//Service: This service receives requests from fetching campaign based on ID by Influencer controller
export const fetchCampaignById = (campaignId) => {
    return new Promise((resolve, reject) => {
        const query = 'SELECT * FROM Campaign WHERE campaign_id = ?';
        connection.query(query, [campaignId], (err, results) => {
            if (err) {
                return reject(err);
            }
            resolve(results);
        });
    });
};

//Service: This service receives requests from fetching milestones based on campaign ID by Influencer controller
export const fetchMilestonesByCampaignId = (campaignId) => {
    return new Promise((resolve, reject) => {
        const query = 'SELECT * FROM CampaignMilestone WHERE campaign_id = ?';
        connection.query(query, [campaignId], (err, results) => {
            if (err) {
                return reject(err);
            }
            resolve(results);
        });
    });
};

//Service: This service receives requests from creating campaigns by business controller
export const createCampaign = (campaignData) => {
    const { business_id, campaignName, industry, platform, location, candidateCount, followerCount, payment, description, createDate } = campaignData;

    const getMaxIdQuery = 'SELECT MAX(campaign_id) AS maxId FROM Campaign';
    const insertQuery = `
        INSERT INTO Campaign (campaign_id, business_id, campaign_title, industry, platform, location, number_of_application, followerCount, prize, description, create_date)
        VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
    `;

    return new Promise((resolve, reject) => {
        connection.query(getMaxIdQuery, (err, results) => {
            if (err) return reject(err);

            const newCampaignId = (results[0].maxId || 0) + 1;

            connection.query(
                insertQuery,
                [newCampaignId, business_id, campaignName, industry, platform, location, candidateCount, followerCount, payment, description, createDate],
                (err, results) => {
                    if (err) return reject(err);
                    resolve(newCampaignId);
                }
            );
        });
    });
};

export const createMilestones = (campaignId, milestones) => {
    if (!milestones || milestones.length === 0) return Promise.resolve();

    const getMaxMilestoneNumQuery = `
        SELECT MAX(milestoneNum) AS maxMilestoneNum
        FROM CampaignMilestone
    `;

    const insertQuery = `
        INSERT INTO CampaignMilestone (campaign_id, milestoneNum, milestone_title, milestone_start_date, milestone_end_date)
        VALUES ?
    `;

    return new Promise((resolve, reject) => {
        connection.query(getMaxMilestoneNumQuery, [campaignId], (err, results) => {
            if (err) return reject(err);

            const maxMilestoneNum = results[0]?.maxMilestoneNum !== null ? results[0].maxMilestoneNum : 0;
            const milestoneValues = milestones.map((milestone, index) => [
                campaignId,
                maxMilestoneNum + index + 1,
                milestone.name,
                milestone.startDate,
                milestone.endDate,
            ]);

            connection.query(insertQuery, [milestoneValues], (err, results) => {
                if (err) {
                    return connection.rollback(() => reject(err));
                }
                resolve(results);
            });
        });
    });
};

//Service: This service receives requests from fetching tasks based on campaign ID by business controller
export const fetchTasksByCampaignId = (campaignId) => {
    const query = 'SELECT * FROM Task WHERE campaign_id = ?';

    return new Promise((resolve, reject) => {
        connection.query(query, [campaignId], (err, results) => {
            if (err) return reject(err);
            resolve(results);
        });
    });
};

//Service: This service receives requests from creating a new task by business controller
export const createTask = (taskData) => {
    const { title, description, time_deadline, campaign_id, business_id } = taskData;

    const query = `
    INSERT INTO Task (title, description, time_deadline, campaign_id, business_id)
    VALUES (?, ?, ?, ?, ?)
  `;

    return new Promise((resolve, reject) => {
        connection.query(
            query,
            [title, description, time_deadline, campaign_id, business_id],
            (err, results) => {
                if (err) return reject(err);
                resolve({ id: results.insertId, ...taskData });
            }
        );
    });
};

//Service: This service receives requests from applying campaigns by Influencer controller
export const applyCampaign = (applicationData) => {
    const { influencer_id, campaign_id, coverLetter, area } = applicationData;
    const createDate = new Date().toISOString().split('T')[0];

    const checkQuery = 'SELECT * FROM CampaignApplication WHERE influencer_id = ? AND campaign_id = ?';
    const getMaxApplicationIdQuery = 'SELECT MAX(application_id) AS maxId FROM CampaignApplication';
    const insertQuery = `
        INSERT INTO CampaignApplication (application_id, influencer_id, campaign_id, apply_campaign_reason, work_location, application_date, state)
        VALUES (?, ?, ?, ?, ?, ?, 0)
    `;

    return new Promise((resolve, reject) => {
        connection.query(checkQuery, [influencer_id, campaign_id], (err, results) => {
            if (err) return reject(err);
            if (results.length > 0) return reject(new Error('AAE_01'));

            connection.query(getMaxApplicationIdQuery, (err, results) => {
                if (err) return reject(err);

                const newApplicationId = (results[0].maxId || 0) + 1;

                // Ensure the correct order of values
                connection.query(insertQuery, [newApplicationId, influencer_id, campaign_id, coverLetter, area, createDate], (err, results) => {
                    if (err) return reject(err);
                    resolve(results);
                });
            });
        });
    });
};

// Helper function to get the start and end dates for the time filters
const getTimeRange = (filter) => {
    const now = new Date();
    let startDate, endDate;

    switch (filter) {
        case 'Hôm nay':
            startDate = new Date(now.setHours(0, 0, 0, 0));
            endDate = new Date(now.setHours(23, 59, 59, 999));
            break;
        case 'Tuần này':
            const startOfWeek = now.getDate() - now.getDay() + (now.getDay() === 0 ? -6 : 1);
            startDate = new Date(now.setDate(startOfWeek));
            startDate.setHours(0, 0, 0, 0);
            endDate = new Date(now.setDate(startOfWeek + 6));
            endDate.setHours(23, 59, 59, 999);
            break;
        case 'Tháng này':
            startDate = new Date(now.getFullYear(), now.getMonth(), 1);
            endDate = new Date(now.getFullYear(), now.getMonth() + 1, 0);
            endDate.setHours(23, 59, 59, 999);
            break;
        case 'Năm nay':
            startDate = new Date(now.getFullYear(), 0, 1);
            endDate = new Date(now.getFullYear(), 11, 31);
            endDate.setHours(23, 59, 59, 999);
            break;
        default:
            startDate = null;
            endDate = null;
    }

    return { startDate, endDate };
};

// Service: This service receives requests from searching and sorting campaigns by Influencer controller
export const searchAndFilterCampaigns = (searchData) => {
    const { searchQuery, area, num, pla, loc, time } = searchData;
    let query = 'SELECT * FROM Campaign WHERE 1=1';
    const queryParams = [];

    if (searchQuery) {
        query += ' AND campaign_title LIKE ?';
        queryParams.push(`%${searchQuery}%`);
    }
    if (area && area.length > 0) {
        const areaConditions = area.map(() => 'industry LIKE ?').join(' OR ');
        query += ` AND (${areaConditions})`;
        area.forEach(a => queryParams.push(`%${a}%`));
    }
    if (num && num.length > 0) {
        const numConditions = num.map(range => {
            if (range === '1000+') {
                return 'number_of_application >= 1000';
            } else {
                const [min, max] = range.split('-').map(Number);
                return `number_of_application >= ${min} AND number_of_application < ${max}`;
            }
        }).join(' OR ');
        query += ` AND (${numConditions})`;
    }
    if (pla && pla.length > 0) {
        const platformConditions = pla.map(() => 'platform LIKE ?').join(' OR ');
        query += ` AND (${platformConditions})`;
        pla.forEach(p => queryParams.push(`%${p}%`));
    }
    if (loc && loc.length > 0) {
        const locationConditions = loc.map(() => 'location LIKE ?').join(' OR ');
        query += ` AND (${locationConditions})`;
        loc.forEach(l => queryParams.push(`%${l}%`));
    }
    if (time && time.length > 0) {
        const timeConditions = time.map(filter => {
            const { startDate, endDate } = getTimeRange(filter);
            if (startDate && endDate) {
                queryParams.push(startDate.toISOString(), endDate.toISOString());
                return '(create_date BETWEEN ? AND ?)';
            }
            return null;
        }).filter(Boolean).join(' OR ');
        query += ` AND (${timeConditions})`;
    }

    return new Promise((resolve, reject) => {
        connection.query(query, queryParams, (err, results) => {
            if (err) return reject(err);
            resolve(results);
        });
    });
};

// Service: This service receives requests from fetching saved campaigns by Influencer controller
export const fetchSavedCampaigns = (influencer_id) => {
    const query = `
        SELECT c.*
        FROM Campaign c
        JOIN CampaignSavelist cs ON c.campaign_id = cs.campaign_id
        WHERE cs.influencer_id = ?
    `;

    return new Promise((resolve, reject) => {
        connection.query(query, [influencer_id], (err, results) => {
            if (err) return reject(err);
            resolve(results);
        });
    });
};

// Service: This service receives requests from fetching a single saved campaign by Influencer controller
export const fetchSavedCampaign = (influencer_id, campaign_id) => {
    const query = `
        SELECT c.*
        FROM Campaign c
        JOIN CampaignSavelist cs ON c.campaign_id = cs.campaign_id
        WHERE cs.influencer_id = ? AND cs.campaign_id = ?
    `;

    return new Promise((resolve, reject) => {
        connection.query(query, [influencer_id, campaign_id], (err, results) => {
            if (err) return reject(err);
            resolve(results);
        });
    });
};

// Service: This service receives requests from adding a campaign to the saved list by Influencer controller
export const saveCampaign = (influencer_id, campaign_id) => {
    const query = 'INSERT INTO CampaignSavelist (influencer_id, campaign_id) VALUES (?, ?)';

    return new Promise((resolve, reject) => {
        connection.query(query, [influencer_id, campaign_id], (err, results) => {
            if (err) return reject(err);
            resolve(results);
        });
    });
};

// Service: This service receives requests from removing a campaign from the saved list by Influencer controller
export const unsaveCampaign = (influencer_id, campaign_id) => {
    const query = 'DELETE FROM CampaignSavelist WHERE influencer_id = ? AND campaign_id = ?';

    return new Promise((resolve, reject) => {
        connection.query(query, [influencer_id, campaign_id], (err, results) => {
            if (err) return reject(err);
            resolve(results);
        });
    });
};
// Service: This service receives requests from displaying approved campaigns by Influencer controller
export const fetchApprovedCampaigns = (influencerId) => {
    const query = `
        SELECT c.*
        FROM Campaign c
        JOIN AcceptedApplication aa ON c.campaign_id = aa.campaign_id
        WHERE aa.influencer_id = ? 
    `;

    return new Promise((resolve, reject) => {
        connection.query(query, [influencerId], (err, results) => {
            if (err) return reject(err);
            resolve(results);
        });
    });
};

export const fetchCampaignImages = async (campaign_id) => {
    const query = `
        SELECT campaignImage
        FROM Campaign
        WHERE campaign_id = ?
    `;

    return new Promise((resolve, reject) => {
        connection.query(query, [campaign_id], (err, results) => {
            if (err) return reject(err);
            if (results.length === 0) return resolve({});
            resolve(results[0]);
        });
    });
};

export const updateCampaignImages = (campaign_id, avatarKey) => {
    const query = `
        UPDATE Campaign
        SET campaignImage = ?
        WHERE campaign_id = ?
    `;
    return new Promise((resolve, reject) => {
        connection.query(query, [avatarKey, campaign_id], (err, results) => {
            if (err) {
                return reject(err);
            }
            resolve(results);
        });
    });
};