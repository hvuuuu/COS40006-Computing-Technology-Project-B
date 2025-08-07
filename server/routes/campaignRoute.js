import express from 'express';
import multer from "multer";

import { getAllCampaigns } from '../controllers/campaignController.js';
import { getCampaignsByBusinessId } from "../controllers/campaignController.js";
import { getCampaignById } from "../controllers/campaignController.js";
import { getMilestonesByCampaignId } from "../controllers/campaignController.js";
import { addCampaign } from "../controllers/campaignController.js";
import { getTasks } from "../controllers/campaignController.js";
import { postTask } from "../controllers/campaignController.js";
import { postCampaignApplication } from "../controllers/campaignController.js";
import { searchCampaigns } from "../controllers/campaignController.js";
import { approvedCampaigns } from "../controllers/campaignController.js";
import { savedCampaigns } from "../controllers/campaignController.js";
import { savedCampaign } from "../controllers/campaignController.js";
import { addSavedCampaign } from "../controllers/campaignController.js";
import { removeSavedCampaign } from "../controllers/campaignController.js";
import { updateCampaign } from '../controllers/campaignController.js';
import { deleteCampaign } from '../controllers/campaignController.js';
import { postCampaignImages } from '../controllers/campaignController.js';
import { getCampaignImages } from '../controllers/campaignController.js';

const router = express.Router();
const storage = multer.memoryStorage();
const upload = multer({ storage: storage });

router.put('/campaigns/:id', updateCampaign);

// Fetch all campaigns by influencers for searching
router.get('/allCampaigns', getAllCampaigns);

//Fetch campaigns based on business ID
router.get('/campaigns_business', getCampaignsByBusinessId);

//Fetch campaigns based on ID 
router.get('/campaigns/:id', getCampaignById);

//Fetch milestones based on campaign ID
router.get('/milestones', getMilestonesByCampaignId);

//Create campaigns by business
router.post('/campaigns', addCampaign);

// Fetch tasks by campaign ID
router.get('/tasks/:id', getTasks);

// Create a new task by business
router.post('/tasks', postTask);

// Apply for a campaign by Influencer
router.post('/applyCampaign', postCampaignApplication);

// Search and sort campaigns by Influencer
router.get('/searchCampaigns', searchCampaigns);

// Fetch the campaigns in influencer's saved list
router.get('/savedCampaigns', savedCampaigns);

// Check a single campaign in influencer's saved list
router.get('/savedCampaign', savedCampaign);

// Add a campaign to influencer's saved list
router.post('/savedCampaign', addSavedCampaign);

// Remove a campaign from influencer's saved list
router.delete('/savedCampaign', removeSavedCampaign);

router.delete('/campaigns/:id', deleteCampaign);

// Fetch approved campaigns
router.get('/approvedCampaigns', approvedCampaigns);

// Post campaign images
router.post('/postCampaignImages/:id', upload.fields([{ name: 'avatar_image', maxCount: 1 }]), postCampaignImages);

// Get campaign images
router.get('/getCampaignImages/:id', getCampaignImages);

export const campaignAPIs = router;
