import { S3Client, PutObjectCommand, GetObjectCommand } from "@aws-sdk/client-s3";
import { getSignedUrl } from "@aws-sdk/s3-request-presigner";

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

import {deleteApplicationById, fetchAllCampaigns} from '../services/campaignService.js';
import { fetchCampaignsByBusinessId } from "../services/campaignService.js";
import { fetchCampaignById } from "../services/campaignService.js";
import { fetchMilestonesByCampaignId } from "../services/campaignService.js";
import { createCampaign, createMilestones } from "../services/campaignService.js";
import { fetchTasksByCampaignId } from "../services/campaignService.js";
import { createTask } from "../services/campaignService.js";
import { applyCampaign } from "../services/campaignService.js";
import { searchAndFilterCampaigns } from "../services/campaignService.js";
import { fetchApprovedCampaigns } from "../services/campaignService.js";
import { fetchSavedCampaigns } from "../services/campaignService.js";
import { fetchSavedCampaign } from "../services/campaignService.js";
import { saveCampaign, unsaveCampaign } from "../services/campaignService.js";
import { updateCampaignById, updateMilestonesByCampaignId } from '../services/campaignService.js';
import { deleteCampaignById, deleteMilestonesByCampaignId, deleteTasksByCampaignId, deleteSavelistByCampaignId } from '../services/campaignService.js';
import { fetchCampaignImages, updateCampaignImages } from '../services/campaignService.js';

export const deleteCampaign = async (req, res) => {
    const { id } = req.params;

    try {

        await deleteSavelistByCampaignId(id);

        // Delete tasks associated with the campaign
        await deleteTasksByCampaignId(id);

        // Delete milestones associated with the campaign
        await deleteMilestonesByCampaignId(id);

        await deleteApplicationById(id);

        // Delete the campaign
        const result = await deleteCampaignById(id);
        if (result.affectedRows === 0) {
            return res.status(404).json({ error: 'Campaign not found' });
        }
        res.json({ message: 'Campaign deleted successfully' });
    } catch (err) {
        console.error('Error deleting campaign:', err);
        res.status(500).json({ error: 'Error deleting campaign', details: err.message });
    }
};

export const updateCampaign = async (req, res) => {
    const { id } = req.params;
    const campaignData = req.body;

    try {
        const result = await updateCampaignById(id, campaignData);
        if (result.affectedRows === 0) {
            return res.status(404).json({ error: 'Campaign not found' });
        }

        // Update milestones
        if (campaignData.milestones && campaignData.milestones.length > 0) {
            await updateMilestonesByCampaignId(id, campaignData.milestones);
        }

        res.json({ message: 'Campaign updated successfully' });
    } catch (err) {
        console.error('Error updating campaign:', err);
        res.status(500).json({ error: 'Error updating campaign', details: err.message });
    }
};

export const getAllCampaigns = async (req, res) => {
    try {
        const campaigns = await fetchAllCampaigns();
        res.json(campaigns);
    } catch (err) {
        console.error('Error fetching campaigns:', err);
        res.status(500).json({
            error: 'Error fetching campaigns',
            details: err.message
        });
    }
};

export const getCampaignsByBusinessId = async (req, res) => {
    const { business_id } = req.query;

    if (!business_id) {
        return res.status(400).json({ error: 'Missing business_id parameter' });
    }

    try {
        const campaigns = await fetchCampaignsByBusinessId(business_id);
        res.json(campaigns);
    } catch (err) {
        console.error('Error fetching campaigns:', err);
        res.status(500).json({
            error: 'Error fetching campaigns',
            details: err.message
        });
    }
};

export const getCampaignById = async (req, res) => {
    const { id } = req.params;

    if (!id) {
        return res.status(400).json({ error: 'Missing campaign ID parameter' });
    }

    try {
        const results = await fetchCampaignById(id);

        if (results.length === 0) {
            return res.status(404).json({ error: 'Campaign not found' });
        }

        res.json(results[0]);
    } catch (err) {
        console.error('Error fetching campaign:', err);
        res.status(500).json({
            error: 'Error fetching campaign',
            details: err.message,
        });
    }
};

export const getMilestonesByCampaignId = async (req, res) => {
    const { campaign_id } = req.query;

    if (!campaign_id) {
        return res.status(400).json({ error: 'Missing campaign_id parameter' });
    }

    try {
        const results = await fetchMilestonesByCampaignId(campaign_id);
        res.json(results);
    } catch (err) {
        console.error('Error fetching milestones:', err);
        res.status(500).json({
            error: 'Error fetching milestones',
            details: err.message,
        });
    }
};

export const addCampaign = async (req, res) => {
    const { business_id, campaignName, industry, platform, location, candidateCount, followerCount, payment, description, milestones } = req.body;

    if (!business_id || !campaignName || !industry || !platform || !location || !candidateCount || !followerCount || !payment || !description) {
        return res.status(400).json({ error: 'Missing required fields' });
    }

    const createDate = new Date().toISOString().split('T')[0];
    const campaignData = {
        business_id,
        campaignName,
        industry,
        platform,
        location,
        candidateCount,
        followerCount,
        payment,
        description,
        createDate,
    };

    try {
        const campaignId = await createCampaign(campaignData);
        await createMilestones(campaignId, milestones);

        res.status(201).json({ message: 'Campaign and milestones created successfully' });
    } catch (err) {
        console.error('Error creating campaign or milestones:', err);
        res.status(500).json({ error: 'Error creating campaign or milestones', details: err.message });
    }
};

export const getTasks = async (req, res) => {
    const { id } = req.params;

    if (!id) {
        return res.status(400).json({ error: 'Missing campaign ID parameter' });
    }

    try {
        const tasks = await fetchTasksByCampaignId(id);
        res.json(tasks);
    } catch (err) {
        console.error('Error fetching tasks:', err);
        res.status(500).json({ error: 'Error fetching tasks', details: err.message });
    }
};

export const postTask = async (req, res) => {
    const { title, description, time_deadline, campaign_id, business_id } = req.body;

    if (!title || !description || !time_deadline || !campaign_id || !business_id) {
        console.error('Missing required fields:', req.body);
        return res.status(400).json({ error: 'Missing required fields' });
    }

    try {
        const newTask = await createTask({ title, description, time_deadline, campaign_id, business_id });
        res.status(201).json(newTask);
    } catch (err) {
        console.error('Error creating task:', err);
        res.status(500).json({ error: 'Error creating task', details: err.message });
    }
};

export const postCampaignApplication = async (req, res) => {
    const { influencer_id, campaign_id, coverLetter, area, file_name } = req.body;

    if (!influencer_id || !campaign_id || !coverLetter || !area) {
        console.error('Missing required fields:', req.body);
        return res.status(400).json({ error: 'Missing required fields' });
    }

    try {
        await applyCampaign({ influencer_id, campaign_id, coverLetter, area, file_name });
        res.status(201).json({ message: 'Application submitted successfully' });
    } catch (err) {
        if (err.message === 'AAE_01') {
            res.status(400).json({ error: 'AAE_01', message: 'Application already exists' });
        } else {
            console.error('Error applying campaign:', err);
            res.status(500).json({ error: 'Error applying campaign', details: err.message });
        }
    }
};

export const searchCampaigns = async (req, res) => {
    const { sq, area, num, pla, loc, time } = req.query;

    const searchData = {
        searchQuery: sq,
        area: area ? area.split(',') : [],
        num: num ? num.split(',') : [],
        pla: pla ? pla.split(',') : [],
        loc: loc ? loc.split(',') : [],
        time: time ? time.split(',') : [],
    };

    try {
        const campaigns = await searchAndFilterCampaigns(searchData);
        res.json(campaigns);
    } catch (err) {
        console.error('Error searching campaigns:', err);
        res.status(500).json({
            error: 'Error searching campaigns',
            details: err.message
        });
    }
};

export const savedCampaigns = async (req, res) => {
    const { influencer_id } = req.query;

    if (!influencer_id) {
        return res.status(400).json({ error: 'Missing influencer_id parameter' });
    }

    try {
        const results = await fetchSavedCampaigns(influencer_id);
        res.json(results);
    } catch (err) {
        console.error('Error fetching saved campaigns:', err);
        res.status(500).json({
            error: 'Error fetching saved campaigns',
            details: err.message
        });
    }
};

export const savedCampaign = async (req, res) => {
    const { influencer_id, campaign_id } = req.query;

    if (!influencer_id || !campaign_id) {
        return res.status(400).json({ error: 'Missing influencer_id or campaign_id parameter' });
    }

    try {
        const results = await fetchSavedCampaign(influencer_id, campaign_id);

        if (results.length === 0) {
            return res.status(404).json({ error: 'Campaign not found in saved list' });
        }

        res.json(results[0]);
    } catch (err) {
        console.error('Error fetching saved campaign:', err);
        res.status(500).json({
            error: 'Error fetching saved campaign',
            details: err.message
        });
    }
};

export const addSavedCampaign = async (req, res) => {
    const { influencer_id, campaign_id } = req.body;

    if (!influencer_id || !campaign_id) {
        return res.status(400).json({ error: 'Missing influencer_id or campaign_id parameter' });
    }

    try {
        await saveCampaign(influencer_id, campaign_id);
        res.status(201).json({ message: 'Campaign saved successfully' });
    } catch (err) {
        console.error('Error saving campaign:', err);
        res.status(500).json({
            error: 'Error saving campaign',
            details: err.message
        });
    }
};

export const removeSavedCampaign = async (req, res) => {
    const { influencer_id, campaign_id } = req.query;

    if (!influencer_id || !campaign_id) {
        return res.status(400).json({ error: 'Missing influencer_id or campaign_id parameter' });
    }

    try {
        await unsaveCampaign(influencer_id, campaign_id);
        res.json({ message: 'Campaign removed from saved list' });
    } catch (err) {
        console.error('Error removing saved campaign:', err);
        res.status(500).json({
            error: 'Error removing saved campaign',
            details: err.message
        });
    }
}

export const approvedCampaigns = async (req, res) => {
    const user = req.session.user;

    if(!user || user.accountType !== 'influencer') {
        return res.status(401).json({ error: 'Unauthorized' });
    }

    try {
        const campaigns = await fetchApprovedCampaigns(user.id);
        res.json(campaigns);
    } catch (err) {
        console.error('Error fetching approved campaigns:', err);
        res.status(500).json({
            error: 'Error fetching approved campaigns',
            details: err.message
        });
    }
}

export const getCampaignImages = async (req, res) => {
    const { id } = req.params;
    try {
        const images = await fetchCampaignImages(id);
        const getAvatarParams = {
            Bucket: bucketName,
            Key: images.campaignImage
        };
        const avatarCommand = new GetObjectCommand(getAvatarParams);
        const avatarUrl = await getSignedUrl(s3, avatarCommand, { expiresIn: 3600 });
        res.json({ avatarUrl });
    } catch (err) {
        console.error('Error fetching campaign images:', err);
        res.status(500).json({ error: 'Error fetching influencer images' });
    }
};

export const postCampaignImages = async (req, res) => {
    const { id } = req.params;
    try {
        const avatarFile = req.files['avatar_image'] ? req.files['avatar_image'][0] : null;

        if (!avatarFile) {
            return res.status(400).send('No files uploaded');
        }

        if (avatarFile) {
            const avatarExtension = avatarFile.mimetype.split('/')[1];
            const avatarKey = `campaign/${id}/avatar_image.${avatarExtension}`;
            const avatarParams = {
                Bucket: bucketName,
                Key: avatarKey,
                Body: avatarFile.buffer,
                ContentType: avatarFile.mimetype
            };
            const avatarCommand = new PutObjectCommand(avatarParams);
            await s3.send(avatarCommand);
            await updateCampaignImages(id, avatarKey);
        }

        res.send('Images uploaded successfully');
    } catch (error) {
        console.error('Error uploading images:', error);
        res.status(500).send('Error uploading images');
    }
}