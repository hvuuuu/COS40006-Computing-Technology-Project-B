import multer from "multer";

import { S3Client, PutObjectCommand, GetObjectCommand, HeadObjectCommand } from "@aws-sdk/client-s3";
import { getSignedUrl } from "@aws-sdk/s3-request-presigner";

import dotenv from "dotenv";
import sharp from "sharp";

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

import { fetchBusinessDetails, updateBusinessProfileData, fetchBusinessImages, updateBusinessImages  } from '../services/businessService.js';

export const getBusinessDetails = async (req, res) => {
    const user = req.session.user;

    if (!user || user.accountType !== 'business') {
        return res.status(401).json({ error: 'Unauthorized' });
    }

    try {
        const businessDetails = await fetchBusinessDetails(user.id);
        res.json(businessDetails);
    } catch (err) {
        console.error('Error fetching business details:', err);
        if (err.message === 'Business not found') {
            res.status(404).json({ error: 'Business not found' });
        } else {
            res.status(500).json({ error: 'Error fetching business details', details: err.message });
        }
    }
};

export const updateBusinessProfile = async (req, res) => {
    const user = req.session.user;
    const { 
        business_name, 
        email, 
        phone_number, 
        introduction, 
        profile_picture,
        field,
        area,
        link_website 
    } = req.body;

    if (!user || user.accountType !== 'business') {
        return res.status(401).json({ error: 'Unauthorized' });
    }

    try {
        await updateBusinessProfileData(user.id, {
            business_name, 
            email, 
            phone_number, 
            introduction, 
            profile_picture,
            field,
            area,
            link_website 
        });
        res.json({ message: 'Profile updated successfully' });
    } catch (err) {
        console.error('Error updating business profile:', err);
        res.status(500).json({ error: 'Error updating profile' });
    }
};

export const getBusinessImages = async (req, res) => {
    let userId;
    if (req.session.user && req.session.user.accountType === 'business') {
        userId = req.session.user.id;
    } else if (req.session.user && req.session.user.accountType === 'influencer') {
        const { id } = req.params;
        userId = id;
    } else {
        return res.status(401).json({ error: 'Unauthorized' });
    }
    try {
        const images = await fetchBusinessImages(userId);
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
        console.error('Error fetching business images:', err);
        res.status(500).json({ error: 'Error fetching business images' });
    }
};

export const postBusinessImages = async (req, res) => {
    try {
        const avatarFile = req.files['avatar_image'] ? req.files['avatar_image'][0] : null;
        const backgroundFile = req.files['background_image'] ? req.files['background_image'][0] : null;

        if (!avatarFile && !backgroundFile) {
            return res.status(400).send('No files uploaded');
        }

        const updateFields = [];
        if (avatarFile) {
            const avatarExtension = avatarFile.mimetype.split('/')[1];
            const avatarKey = `business/${req.session.user.id}/avatar_image.${avatarExtension}`;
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
            const backgroundKey = `business/${req.session.user.id}/background_image.${backgroundExtension}`;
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
            await updateBusinessImages(req.session.user.id, updateFields);
        }

        res.send('Images uploaded successfully');
    } catch (error) {
        console.error('Error uploading images:', error);
        res.status(500).send('Error uploading images');
    }
}

export const getBusinessInfluencerReport = async (req, res) => {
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