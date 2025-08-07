import bcrypt from 'bcryptjs';
import connection from '../config/db.js';

//Service: This service is received request from login controller
export const findAccount = async (email, accountType) => {
    return new Promise((resolve, reject) => {
        const query =
            accountType === 'business'
                ? 'SELECT * FROM BusinessAccount WHERE email = ?'
                : 'SELECT * FROM InfluencerAccount WHERE email = ?';
        connection.query(query, [email], (err, results) => {
            if (err) return reject(err);
            resolve(results);
        });
    });
};

export const comparePassword = async (plainPassword, hashedPassword) => {
    return new Promise((resolve, reject) => {
        bcrypt.compare(plainPassword, hashedPassword, (err, isMatch) => {
            if (err) return reject(err);
            resolve(isMatch);
        });
    });
};


export const hashPassword = (password) => {
    return new Promise((resolve, reject) => {
        bcrypt.hash(password, 10, (err, hashedPassword) => {
            if (err) {
                return reject(err);
            }
            resolve(hashedPassword);
        });
    });
};

export const saveInfluencer = (influencerData) => {
  return new Promise((resolve, reject) => {
    const { influencerName, nickName, email, phone, hashedPassword } = influencerData;

    // Query to get the latest influencer_id
    const getLastInfluencerIdQuery = 'SELECT MAX(influencer_id) AS lastInfluencerId FROM InfluencerAccount';

    connection.query(getLastInfluencerIdQuery, (err, results) => {
      if (err) {
        return reject(err);
      }

      const lastInfluencerId = results[0]?.lastInfluencerId || 0;
      const newInfluencerId = lastInfluencerId + 1;

      // Insert the new influencer account with the new influencer_id
      const insertQuery = `
        INSERT INTO InfluencerAccount (influencer_id, name, nick_name, email, phone_number, password)
        VALUES (?, ?, ?, ?, ?, ?)
      `;

      connection.query(insertQuery, [newInfluencerId, influencerName, nickName, email, phone, hashedPassword], (err, result) => {
        if (err) {
          if (err.code === 'ER_DUP_ENTRY') {
            return reject(new Error('Duplicate entry detected'));
          }
          return reject(err);
        }
        resolve(result);
      });
    });
  });
};


export const checkEmailExists = async (email) => {
    const query = `
      SELECT email FROM InfluencerAccount WHERE email = ?
      UNION ALL
      SELECT email FROM BusinessAccount WHERE email = ?
    `;
    return new Promise((resolve, reject) => {
      connection.query(query, [email, email], (err, results) => {
        if (err) return reject(err);
        resolve(results);
      });
    });
  };
  
  export const checkPhoneExists = async (phone) => {
    const query = `
      SELECT phone_number FROM InfluencerAccount WHERE phone_number = ?
      UNION ALL 
      SELECT phone_number FROM BusinessAccount WHERE phone_number = ?
    `;
    return new Promise((resolve, reject) => {
      connection.query(query, [phone, phone], (err, results) => {
        if (err) return reject(err);
        resolve(results); 
      });
    });
  };

  export const checkTaxNumberExists = async (tax_number) => {
    const query = 'SELECT * FROM BusinessProfile WHERE tax_number = ?';
    return new Promise((resolve, reject) => {
      connection.query(query, [tax_number], (err, results) => {
        if (err) return reject(err);
        resolve(results);
      });
    });
  };
  

export const saveBusiness = (businessData) => {
  return new Promise((resolve, reject) => {
    const { businessName, email, phone, hashedPassword } = businessData;

    // Query to get the latest business_id
    const getLastBusinessIdQuery = 'SELECT MAX(business_id) AS lastBusinessId FROM BusinessAccount';

    connection.query(getLastBusinessIdQuery, (err, results) => {
      if (err) {
        return reject(err);
      }

      const lastBusinessId = results[0]?.lastBusinessId || 0;
      const newBusinessId = lastBusinessId + 1;

      // Insert the new business account with the new business_id
      const insertQuery = `
        INSERT INTO BusinessAccount (business_id, business_name, email, phone_number, password)
        VALUES (?, ?, ?, ?, ?)
      `;

      connection.query(insertQuery, [newBusinessId, businessName, email, phone, hashedPassword], (err, result) => {
        if (err) {
          if (err.code === 'ER_DUP_ENTRY') {
            return reject(new Error('Duplicate entry detected'));
          }
          return reject(err);
        }
        resolve(result);
      });
    });
  });
};

export const saveBusinessProfile = async (profileData) => {
  const { tax_number, introduction, link_website, field, area } = profileData;

  return new Promise((resolve, reject) => {
    // Query to get the latest business_id
    const getLastBusinessIdQuery = 'SELECT MAX(business_id) AS lastBusinessId FROM BusinessProfile';

    connection.query(getLastBusinessIdQuery, (err, results) => {
      if (err) {
        return reject(err);
      }

      const lastBusinessId = results[0]?.lastBusinessId || 0;
      const newBusinessId = lastBusinessId + 1;

      // Insert the new business profile with the new business_id
      const query = `
        INSERT INTO BusinessProfile (business_id, tax_number, introduction, link_website, field, area, creation_date, verification_status)
        VALUES (?, ?, ?, ?, ?, ?, CURDATE(), 0)
        ON DUPLICATE KEY UPDATE
        tax_number = VALUES(tax_number),
        introduction = VALUES(introduction),
        link_website = VALUES(link_website),
        field = VALUES(field),
        area = VALUES(area)
      `;

      connection.query(query, [newBusinessId, tax_number, introduction, link_website, field, area], (err, results) => {
        if (err) {
          if (err.code === 'ER_DUP_ENTRY') {
            return reject(new Error('Duplicate entry detected'));
          }
          return reject(err);
        }
        resolve(results);
      });
    });
  });
};


export const saveInfluencerProfile = async (profileData) => {
  const { biography, experience_field, work_location, tiktok_url } = profileData;

  return new Promise((resolve, reject) => {
    // Query to get the latest influencer_id
    const getLastInfluencerIdQuery = 'SELECT MAX(influencer_id) AS lastInfluencerId FROM InfluencerProfile';

    connection.query(getLastInfluencerIdQuery, (err, results) => {
      if (err) {
        return reject(err);
      }

      const lastInfluencerId = results[0]?.lastInfluencerId || 0;
      const newInfluencerId = lastInfluencerId + 1;

      // Insert the new influencer profile with the new influencer_id
      const query = `
        INSERT INTO InfluencerProfile (influencer_id, biography, experience_field, work_location, tiktok_url)
        VALUES (?, ?, ?, ?, ?)
        ON DUPLICATE KEY UPDATE
        biography = VALUES(biography),
        experience_field = VALUES(experience_field),
        work_location = VALUES(work_location),
        tiktok_url = VALUES(tiktok_url)
      `;

      connection.query(query, [newInfluencerId, biography, experience_field, work_location, tiktok_url], (err, results) => {
        if (err) {
          if (err.code === 'ER_DUP_ENTRY') {
            return reject(new Error('Duplicate entry detected'));
          }
          return reject(err);
        }
        resolve(results);
      });
    });
  });
};

