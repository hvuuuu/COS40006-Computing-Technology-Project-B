import { findAccount, comparePassword } from '../services/authService.js';
import { checkEmailExists, checkPhoneExists, checkTaxNumberExists, hashPassword, saveInfluencer,
     saveBusiness, saveBusinessProfile, saveInfluencerProfile  }
    from "../services/authService.js";
import connection from "../config/db.js";

export const login = async (req, res) => {
    const { email, password } = req.body;

    try {
        // Check for business account
        const businessResults = await findAccount(email, 'business');
        if (businessResults.length > 0) {
            const isMatch = await comparePassword(password, businessResults[0].password);
            if (isMatch) {
                req.session.user = {
                    id: businessResults[0].business_id,
                    email: businessResults[0].email,
                    accountType: 'business',
                    businessName: businessResults[0].business_name,
                };
                req.session.save((err) => {
                    if (err) {
                        console.error('Session save error:', err);
                        return res.status(500).json({ error: 'Session save failed' });
                    }
                    return res.json({ success: true, accountType: 'business', businessName: businessResults[0].business_name });
                });
            } else {
                return res.status(401).json({ success: false, message: 'Invalid email or password' });
            }
        } else {
            // Check for influencer account
            const influencerResults = await findAccount(email, 'influencer');
            if (influencerResults.length > 0) {
                const isMatch = await comparePassword(password, influencerResults[0].password);
                if (isMatch) {
                    req.session.user = {
                        id: influencerResults[0].influencer_id,
                        email: influencerResults[0].email,
                        accountType: 'influencer',
                        name: influencerResults[0].name,
                    };
                    req.session.save((err) => {
                        if (err) {
                            console.error('Session save error:', err);
                            return res.status(500).json({ error: 'Session save failed' });
                        }
                        return res.json({ success: true, accountType: 'influencer', name: influencerResults[0].name });
                    });
                } else {
                    return res.status(401).json({ success: false, message: 'Invalid email or password' });
                }
            } else {
                return res.status(401).json({ success: false, message: 'Invalid email or password' });
            }
        }
    } catch (err) {
        console.error('Error during login:', err);
        res.status(500).json({ success: false, message: 'Internal server error' });
    }
};

export const checkSession = (req, res) => {
    if (req.session.user) {
        res.json({ user: req.session.user });
    } else {
        res.status(401).json({ error: 'No active session' });
    }
};

export const fetchUserInfo = (req, res) => {
    if (req.session.user) {
        res.json({ user: req.session.user });
    } else {
        res.status(401).json({ error: 'No active session' });
    }
};

export const logout = (req, res) => {
    req.session.destroy((err) => {
        if (err) {
            console.error('Error destroying session:', err);
            return res.status(500).json({ error: 'Failed to log out' });
        }
        res.clearCookie('connect.sid'); // Clear the session cookie
        res.status(200).json({ message: 'Logged out successfully' });
    });
};


export const validateEmail = async (req, res) => {
    const { email } = req.body;
    try {
      const results = await checkEmailExists(email);
      if (results.length > 0) {
        return res.status(400).json({ error: 'Email đã tồn tại' });
      }
      res.json({ message: 'Email khả dụng' });
    } catch (err) {
      res.status(500).json({ error: 'Server error' });
    }
  };
  
  export const validatePhone = async (req, res) => {
    const { phone } = req.body;
    try {
      const results = await checkPhoneExists(phone);
      if (results.length > 0) {
        return res.status(400).json({ error: 'Số điện thoại đã tồn tại' });
      }
      res.json({ message: 'Số điện thoại khả dụng' });
    } catch (err) {
      res.status(500).json({ error: 'Server error' });
    }
  };

  export const validateTaxNumber = async (req, res) => {
    const { tax_number } = req.body;
  
    if (!tax_number) {
      return res.status(400).json({ error: 'Tax number is required' });
    }
  
    try {
      const results = await checkTaxNumberExists(tax_number);
      if (results.length > 0) {
        return res.status(400).json({ error: 'Mã số thuế đã tồn tại' });
      }
  
      res.json({ message: 'Mã số thuế khả dụng' });
    } catch (err) {
      console.error('Error checking tax number:', err);
      res.status(500).json({ error: 'Server error' });
    }
  };

export const registerInfluencer = async (req, res) => {
    const { influencerName, nickName, email, phone, password } = req.body;
  
    if (!influencerName || !nickName || !email || !phone || !password) {
      return res.status(400).json({ error: 'Missing required fields' });
    }
  
    try {
      const hashedPassword = await hashPassword(password);

      const emailExists = await checkEmailExists(email);
      if (emailExists.length > 0) {
        return res.status(400).json({ error: 'Email đã tồn tại' });
      }
      const phoneExists = await checkPhoneExists(phone);
      if (phoneExists.length > 0) {
        return res.status(400).json({ error: 'Số điện thoại đã tồn tại' });
      }
  
      const influencerId = await saveInfluencer({
        influencerName,
        nickName,
        email,
        phone,
        hashedPassword,
      });
  
      req.session.user = {
        id: influencerId.insertId,
        email,
        nickName,
        accountType: 'influencer',
        name: influencerName,
        phone_number: phone,
      };
  
      req.session.save((err) => {
        if (err) {
          console.error('Session save error:', err);
          return res.status(500).json({ error: 'Session save failed' });
        }
  
        res.status(201).json({
          message: 'Influencer đã đăng ký thành công',
          user: req.session.user,
        });
      });
    } catch (err) {
      console.error('Registration error:', err);
      res.status(500).json({ error: 'Server error' });
    }
  };

export const registerBusiness = async (req, res) => {
    const { businessName, email, phone, password } = req.body;

    // Validate input
    if (!businessName || !email || !phone || !password) {
        return res.status(400).json({ error: 'Missing required fields' });
    }

    try {
        // Check if the email already exists
        const emailExists = await checkEmailExists(email);
        if (emailExists.length > 0) {
            return res.status(400).json({ error: 'Email already exists' });
        }

        // Hash the password
        const hashedPassword = await hashPassword(password);

        // Save the business data
        const result = await saveBusiness({
            businessName,
            email,
            phone,
            hashedPassword,
        });

        // Set up the session
        req.session.user = {
            id: result.insertId,
            email,
            accountType: 'business',
            businessName,
        };

        req.session.save((err) => {
            if (err) {
                console.error('Session save error:', err);
                return res.status(500).json({ error: 'Session save failed' });
            }

            res.status(201).json({
                message: 'Registration successful',
                user: req.session.user,
            });
        });
    } catch (err) {
        console.error('Error registering business:', err);
        res.status(500).json({ error: 'Internal server error' });
    }
};

export const businessProfileCreation = async (req, res) => {
    const { tax_number, introduction, link_website, field, area } = req.body;
    const user = req.session.user;
  
    if (!user || user.accountType !== 'business') {
      return res.status(401).json({ error: 'Unauthorized' });
    }
  
    try {
      await saveBusinessProfile({
        businessId: user.id,
        tax_number,
        introduction,
        link_website,
        field,
        area,
      });
  
      res.json({ message: 'Business profile saved successfully' });
    } catch (err) {
      console.error('Error saving business profile:', err);
      res.status(500).json({ error: 'Error saving business profile' });
    }
  };

  export const influencerProfileCreation = async (req, res) => {
    const { biography, experience_field, work_location, tiktok_url } = req.body;
    const user = req.session.user;
  
    if (!user || user.accountType !== 'influencer') {
      return res.status(401).json({ error: 'Unauthorized' });
    }
  
    try {
      await saveInfluencerProfile({
        influencerId: user.id,
        biography,
        experience_field,
        work_location,
        tiktok_url
      });
  
      res.json({ message: 'Influencer profile saved successfully' });
    } catch (err) {
      console.error('Error saving influencer profile:', err);
      res.status(500).json({ error: 'Error saving influencer profile' });
    }
  };
  

export const admin = (req, res) => {
    if (req.session.user && req.session.user.accountType === 'business') {
        res.json({ message: 'Admin page' });
    } else {
        res.status(401).json({ error: 'Unauthorized' });
    }
};

export const fetchInfluencers = async (req, res) => {
    try {
        const query = 'SELECT name, nick_name, email FROM InfluencerAccount';
        connection.query(query, (err, results) => {
            if (err) {
                console.error('Error fetching influencers:', err);
                return res.status(500).json({ error: 'Internal server error' });
            }
            res.json(results);
        });
    } catch (err) {
        console.error('Error:', err);
        res.status(500).json({ error: 'Internal server error' });
    }
};

export const fetchBusinesses = async (req, res) => {
    try {
        const query = 'SELECT business_name, email FROM BusinessAccount';
        connection.query(query, (err, results) => {
            if (err) {
                console.error('Error fetching businesses:', err);
                return res.status(500).json({ error: 'Internal server error' });
            }
            res.json(results);
        });
    } catch (err) {
        console.error('Error:', err);
        res.status(500).json({ error: 'Internal server error' });
    }
};

export const deleteCampaign = async (req, res) => {
    const { id } = req.params;
    try {
        // Start a transaction
        connection.beginTransaction((err) => {
            if (err) {
                console.error('Error starting transaction:', err);
                return res.status(500).json({ error: 'Internal server error' });
            }

            // Delete related entries in CampaignMilestone first
            const deleteMilestoneQuery = 'DELETE FROM CampaignMilestone WHERE campaign_id = ?';
            connection.query(deleteMilestoneQuery, [id], (err, results) => {
                if (err) {
                    console.error('Error deleting campaign milestone entries:', err);
                    return connection.rollback(() => {
                        res.status(500).json({ error: 'Internal server error' });
                    });
                }

                // Delete related entries in CampaignSavelist
                const deleteSavelistQuery = 'DELETE FROM CampaignSavelist WHERE campaign_id = ?';
                connection.query(deleteSavelistQuery, [id], (err, results) => {
                    if (err) {
                        console.error('Error deleting campaign savelist entries:', err);
                        return connection.rollback(() => {
                            res.status(500).json({ error: 'Internal server error' });
                        });
                    }

                    // Delete the campaign
                    const deleteCampaignQuery = 'DELETE FROM Campaign WHERE campaign_id = ?';
                    connection.query(deleteCampaignQuery, [id], (err, results) => {
                        if (err) {
                            console.error('Error deleting campaign:', err);
                            return connection.rollback(() => {
                                res.status(500).json({ error: 'Internal server error' });
                            });
                        }

                        if (results.affectedRows === 0) {
                            return connection.rollback(() => {
                                res.status(404).json({ error: 'Campaign not found' });
                            });
                        }

                        // Commit the transaction
                        connection.commit((err) => {
                            if (err) {
                                console.error('Error committing transaction:', err);
                                return connection.rollback(() => {
                                    res.status(500).json({ error: 'Internal server error' });
                                });
                            }

                            res.json({ message: 'Campaign deleted successfully' });
                        });
                    });
                });
            });
        });
    } catch (err) {
        console.error('Error:', err);
        res.status(500).json({ error: 'Internal server error' });
    }
};

export const deleteInfluencer = async (req, res) => {
    const { id } = req.params;
    try {
        const query = 'DELETE FROM InfluencerAccount WHERE influencer_id = ?';
        connection.query(query, [id], (err, results) => {
            if (err) {
                console.error('Error deleting influencer:', err);
                return res.status(500).json({ error: 'Internal server error' });
            }
            res.json({ message: 'Influencer deleted successfully' });
        });
    } catch (err) {
        console.error('Error:', err);
        res.status(500).json({ error: 'Internal server error' });
    }
};

export const deleteBusiness = async (req, res) => {
    const { id } = req.params;
    try {
        const query = 'DELETE FROM BusinessAccount WHERE business_id = ?';
        connection.query(query, [id], (err, results) => {
            if (err) {
                console.error('Error deleting business:', err);
                return res.status(500).json({ error: 'Internal server error' });
            }
            res.json({ message: 'Business deleted successfully' });
        });
    } catch (err) {
        console.error('Error:', err);
        res.status(500).json({ error: 'Internal server error' });
    }
};

export const fetchCampaign = async (req, res) => {
    try {
        const query = 'SELECT campaign_id, campaign_title, create_date, location, description, platform, number_of_application, industry, campaignImage, followerCount, prize FROM Campaign';
        connection.query(query, (err, results) => {
            if (err) {
                console.error('Error fetching campaigns:', err);
                return res.status(500).json({ error: 'Internal server error' });
            }
            res.json(results);
        });
    } catch (err) {
        console.error('Error:', err);
        res.status(500).json({ error: 'Internal server error' });
    }
};
