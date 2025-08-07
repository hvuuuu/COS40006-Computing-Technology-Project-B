import connection from '../config/db.js';

export const fetchBusinessDetails = (business_id) => {
    const query = `
    SELECT 
      ba.business_id,
      ba.business_name, 
      ba.email, 
      ba.phone_number,
      bp.tax_number,
      bp.introduction, 
      bp.field,
      bp.area,
      bp.link_website
    FROM 
      BusinessAccount AS ba
    INNER JOIN  
      BusinessProfile AS bp 
    ON 
      ba.business_id = bp.business_id
    WHERE 
      ba.business_id = ?
  `;

    return new Promise((resolve, reject) => {
        connection.query(query, [business_id], (err, results) => {
            if (err) return reject(err);
            if (results.length === 0) return reject(new Error('Business not found'));
            resolve(results[0]);
        });
    });
};


export const updateBusinessProfileData = (business_id, updateData) => {
  const {
      business_name,
      email,
      phone_number,
      introduction,
      field,
      area,
      link_website
  } = updateData;

  const updateBusinessAccount = `
      UPDATE BusinessAccount 
      SET business_name = ?, email = ?, phone_number = ?
      WHERE business_id = ?
  `;

  const updateBusinessProfile = `
      UPDATE BusinessProfile 
      SET  introduction = ?, field = ?, area = ?, link_website = ?
      WHERE business_id = ?
  `;

  return new Promise((resolve, reject) => {
      connection.beginTransaction(err => {
          if (err) return reject(err);

          connection.query(updateBusinessAccount, [business_name, email, phone_number, business_id], (err) => {
              if (err) {
                  return connection.rollback(() => reject(err));
              }

              connection.query(updateBusinessProfile, 
                  [ introduction, field, area, link_website, business_id], 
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
          });
      });
  });
};

export const fetchBusinessImages = async (business_id) => {
    const query = `
        SELECT avatar_image, background_image
        FROM BusinessProfile
        WHERE business_id = ?
    `;

    return new Promise((resolve, reject) => {
        connection.query(query, [business_id], (err, results) => {
            if (err) return reject(err);
            if (results.length === 0) return reject(new Error('No images found for the business'));
            resolve(results[0]);
        });
    });
};

export const updateBusinessImages = (businessId, updateFields) => {
    const query = `
        UPDATE BusinessProfile
        SET ${updateFields.join(', ')}
        WHERE business_id = ?
    `;
    return new Promise((resolve, reject) => {
        connection.query(query, [businessId], (err, results) => {
            if (err) {
                return reject(err);
            }
            resolve(results);
        });
    });
};