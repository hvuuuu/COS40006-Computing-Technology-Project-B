
import { S3Client, PutObjectCommand, GetObjectCommand, HeadObjectCommand } from "@aws-sdk/client-s3";import { getSignedUrl } from "@aws-sdk/s3-request-presigner";

import dotenv from "dotenv";

dotenv.config();

const bucketName = process.env.BUCKET_NAME;
const bucketRegion = process.env.BUCKET_REGION;
const accessKey = process.env.ACCESS_KEY;
const secretAccessKey = process.env.SECRET_ACCESS_KEY;

const s3 = new S3Client({
    credentials: {
        accessKeyId: accessKey,
        secretAccessKey: secretAccessKey
    },
    region: bucketRegion
});

import {fetchAllInfluencers, saveInfluencer} from "../services/influencersService.js";
import { fetchInfluencerById } from "../services/influencersService.js";
import { searchAndFilterInfluencers } from "../services/influencersService.js";
import { unsaveInfluencer } from "../services/influencersService.js";
import { fetchSavedInfluencers } from "../services/influencersService.js";
import { fetchSavedInfluencer } from "../services/influencersService.js";
import { fetchCurrentLoginInfluencer } from "../services/influencersService.js";
import { updateInfluencerProfile } from '../services/influencersService.js';
import { fetchInfluencerImages } from '../services/influencersService.js';
import { updateInfluencerImages } from '../services/influencersService.js';
import { updateInfluencerCV } from '../services/influencersService.js';

// get all influencers information
export const getAllInfluencers = async (req, res) => {
    try {
        const influencers = await fetchAllInfluencers();
        res.json(influencers);
    } catch (err) {
        console.error('Error fetching influencers:', err);
        res.status(500).json({
            error: 'Error fetching influencers',
            details: err.message
        });
    }
};

// get influencer information based on id
export const getInfluencerById = async (req, res) => {
    const { id } = req.params;

    if (!id) {
        return res.status(400).json({ error: 'Missing id parameter' });
    }

    try {
        const influencer = await fetchInfluencerById(id);
        if(influencer) {
            res.json(influencer);
        }
        else {
            res.status(404).json({
                error: 'Influencer not found'
            });
        }
    } catch (err) {
        console.error('Error fetching influencer:', err);
        res.status(500).json({
            error: 'Error fetching influencer',
            details: err.message
        });
    }
};

// search and filter influencers by business
export const searchInfluencers = async (req, res) => {
    const { sq, field, num, pla, er, loc } = req.query;

    const searchData = {
        searchQuery: sq,
        field: field ? field.split(',') : [],
        num: num ? num.split(',') : [],
        pla: pla ? pla.split(',') : [],
        er: er ? er.split(',') : [],
        loc: loc ? loc.split(',') : [],
    };

    try {
        const influencers = await searchAndFilterInfluencers(searchData);
        res.json(influencers);
    } catch (err) {
        console.error('Error searching influencers:', err);
        res.status(500).json({
            error: 'Error searching influencers',
            details: err.message
        });
    }
};

export const addSavedInfluencer = async (req, res) => {
    const { business_id, influencer_id } = req.body;

    if (!business_id || !influencer_id) {
        return res.status(400).json({ error: 'Missing business_id or influencer_id parameter' });
    }

    try {
        await saveInfluencer(business_id, influencer_id);
        res.status(201).json({ message: 'Influencer saved successfully' });
    } catch (err) {
        console.error('Error saving influencer:', err);
        res.status(500).json({
            error: 'Error saving influencer',
            details: err.message
        });
    }
};

export const removeSavedInfluencer = async (req, res) => {
    const { business_id, influencer_id } = req.query;

    if (!business_id || !influencer_id) {
        return res.status(400).json({ error: 'Missing business_id or influencer_id parameter' });
    }

    try {
        await unsaveInfluencer(business_id, influencer_id);
        res.json({ message: 'Influencer removed from saved list' });
    } catch (err) {
        console.error('Error removing saved influencer:', err);
        res.status(500).json({
            error: 'Error removing saved influencer',
            details: err.message
        });
    }
};

export const savedInfluencers = async (req, res) => {
    const { business_id } = req.query;

    if (!business_id) {
        return res.status(400).json({ error: 'Missing business_id parameter' });
    }

    try {
        const results = await fetchSavedInfluencers(business_id);
        res.json(results);
    } catch (err) {
        console.error('Error fetching saved influencers:', err);
        res.status(500).json({
            error: 'Error fetching saved influencers',
            details: err.message
        });
    }
};

export const savedInfluencer = async (req, res) => {
    const { business_id, influencer_id } = req.query;

    if (!business_id || !influencer_id) {
        return res.status(400).json({ error: 'Missing business_id or influencer_id parameter' });
    }

    try {
        const results = await fetchSavedInfluencer(business_id, influencer_id);

        if (results.length === 0) {
            return res.status(404).json({ error: 'Influencer not found in saved list' });
        }

        res.json(results[0]);
    } catch (err) {
        console.error('Error fetching saved influencer:', err);
        res.status(500).json({
            error: 'Error fetching saved influencer',
            details: err.message
        });
    }
};

export const getCurrentInfluencerProfile = async (req, res) => {
    const user = req.session.user;

    if (!user || user.accountType !== 'influencer') {
        return res.status(401).json({ error: 'Unauthorized' });
    }

    try {
        const currentInfluencerProfile = await fetchCurrentLoginInfluencer(user.id);
        res.json(currentInfluencerProfile);
    } catch (err) {
        console.error('Error fetching current influencer details:', err);
        if (err.message === 'Influencer profile not found') {
            res.status(404).json({ error: 'Influencer not found' });
        } else {
            res.status(500).json({ error: 'Error fetching current influencer details', details: err.message });
        }
    }
};

export const updateInfluencerProfileInfo = async (req, res) => {
    const user = req.session.user;

    if (!user || user.accountType !== 'influencer') {
        return res.status(401).json({ error: 'Unauthorized' });
    }

    try {
        await updateInfluencerProfile(user.id, req.body);
        res.json({ message: 'Profile updated successfully' });
    } catch (err) {
        console.error('Error updating influencer profile:', err);
        res.status(500).json({ error: 'Error updating profile' });
    }
};

export const getInfluencerImages = async (req, res) => {
    let userId;
    if (req.session.user && req.session.user.accountType === 'influencer') {
        userId = req.session.user.id;
    } else if (req.session.user && req.session.user.accountType === 'business') {
        const { id } = req.params;
        userId = id;
    } else {
        return res.status(401).json({ error: 'Unauthorized' });
    }
    try {
        const images = await fetchInfluencerImages(userId);
        const getAvatarParams = {
            Bucket: bucketName,
            Key: images.avatar_image
        };
        const getBackgroundParams = {
            Bucket: bucketName,
            Key: images.background_image
        };
        const avatarCommand = new GetObjectCommand(getAvatarParams);
        const backgroundCommand = new GetObjectCommand(getBackgroundParams);
        const avatarUrl = await getSignedUrl(s3, avatarCommand, { expiresIn: 3600 });
        const backgroundUrl = await getSignedUrl(s3, backgroundCommand, { expiresIn: 3600 });
        res.json({ avatarUrl, backgroundUrl });
    } catch (err) {
        console.error('Error fetching influencer images:', err);
        res.status(500).json({ error: 'Error fetching influencer images' });
    }
};

export const postInfluencerImages = async (req, res) => {
    try {
        const avatarFile = req.files['avatar_image'] ? req.files['avatar_image'][0] : null;
        const backgroundFile = req.files['background_image'] ? req.files['background_image'][0] : null;

        if (!avatarFile && !backgroundFile) {
            return res.status(400).send('No files uploaded');
        }

        const updateFields = [];
        if (avatarFile) {
            const avatarExtension = avatarFile.mimetype.split('/')[1];
            const avatarKey = `influencer/${req.session.user.id}/avatar_image.${avatarExtension}`;
            const avatarParams = {
                Bucket: bucketName,
                Key: avatarKey,
                Body: avatarFile.buffer,
                ContentType: avatarFile.mimetype
            };
            const avatarCommand = new PutObjectCommand(avatarParams);
            await s3.send(avatarCommand);
            updateFields.push(`avatar_image = '${avatarKey}'`);
        }

        if (backgroundFile) {
            const backgroundExtension = backgroundFile.mimetype.split('/')[1];
            const backgroundKey = `influencer/${req.session.user.id}/background_image.${backgroundExtension}`;
            const backgroundParams = {
                Bucket: bucketName,
                Key: backgroundKey,
                Body: backgroundFile.buffer,
                ContentType: backgroundFile.mimetype
            };
            const backgroundCommand = new PutObjectCommand(backgroundParams);
            await s3.send(backgroundCommand);
            updateFields.push(`background_image = '${backgroundKey}'`);
        }

        if (updateFields.length > 0) {
            await updateInfluencerImages(req.session.user.id, updateFields);
        }

        res.send('Images uploaded successfully');
    } catch (error) {
        console.error('Error uploading images:', error);
        res.status(500).send('Error uploading images');
    }
}

export const postInfluencerCV = async (req, res) => {
    const { id } = req.params;
    try {
        const cvFile = req.file; // Multer stores the file in req.file when using upload.single

        if (!cvFile) {
            return res.status(400).send('No files uploaded');
        }

        const cvKey = `campaign/${id}/cv/cv_${req.session.user.id}.pdf`;
        const cvParams = {
            Bucket: bucketName,
            Key: cvKey,
            Body: cvFile.buffer, // Use buffer instead of data
            ContentType: cvFile.mimetype,
        };
        const cvCommand = new PutObjectCommand(cvParams);
        await s3.send(cvCommand);

        // Get the URL of the uploaded file
        const cvUrl = `https://${bucketName}.s3.${bucketRegion}.amazonaws.com/${cvKey}`;
        await updateInfluencerCV(req.session.user.id, id, cvUrl);

        res.send({ message: 'CV uploaded successfully', url: cvUrl });
    } catch (error) {
        console.error('Error uploading CV:', error);
        res.status(500).send('Error uploading CV');
    }
};

export const postInfluencerReport = async (req, res) => {
    const { id, task_name } = req.params;
    try {
        const reportFile = req.file; // Multer stores the file in req.file when using upload.single

        if (!reportFile) {
            return res.status(400).send('No files uploaded');
        }

        const reportKey = `campaign/${id}/report/${task_name}/report_${req.session.user.id}.pdf`;
        const reportParams = {
            Bucket: bucketName,
            Key: reportKey,
            Body: reportFile.buffer, // Use buffer instead of data
            ContentType: reportFile.mimetype,
        };
        const reportCommand = new PutObjectCommand(reportParams);
        await s3.send(reportCommand);

        res.send({ message: 'Report uploaded successfully'});
    } catch (error) {
        console.error('Error uploading Report:', error);
        res.status(500).send('Error uploading Report');
    }
};

export const getInfluencerReport = async (req, res) => {
    const { id, task_name } = req.params;

    try {
        // Construct the same key pattern used when uploading
        const reportKey = `campaign/${id}/report/${task_name}/report_${req.session.user.id}.pdf`;

        // Create parameters for getting the report
        const reportParams = {
            Bucket: bucketName,
            Key: reportKey
        };

        try {
            // First check if the object exists
            const headCommand = new HeadObjectCommand(reportParams);
            await s3.send(headCommand);

            // If we get here, the object exists, so generate a URL
            const reportCommand = new GetObjectCommand(reportParams);
            const reportUrl = await getSignedUrl(s3, reportCommand, { expiresIn: 3600 });
            res.json({ reportUrl });
        } catch (error) {
            // If the object doesn't exist, return a 404
            if (error.name === 'NotFound') {
                return res.status(404).json({ error: 'Report not found' });
            }
            throw error;
        }
    } catch (error) {
        console.error('Error fetching report:', error);
        res.status(500).json({ error: 'Error fetching report' });
    }
};

