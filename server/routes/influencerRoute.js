import express from "express";
import multer from "multer";


import { getAllInfluencers } from "../controllers/influencerController.js";
import { getInfluencerById } from "../controllers/influencerController.js";
import { searchInfluencers } from "../controllers/influencerController.js";
import { addSavedInfluencer } from "../controllers/influencerController.js";
import { removeSavedInfluencer } from "../controllers/influencerController.js";
import { savedInfluencers } from "../controllers/influencerController.js";
import { savedInfluencer } from "../controllers/influencerController.js";
import { getCurrentInfluencerProfile } from "../controllers/influencerController.js";
import { updateInfluencerProfileInfo } from "../controllers/influencerController.js";
import { getInfluencerImages } from "../controllers/influencerController.js";
import { postInfluencerImages } from "../controllers/influencerController.js";
import { postInfluencerCV } from "../controllers/influencerController.js";
import { postInfluencerReport } from "../controllers/influencerController.js";
import { getInfluencerReport } from "../controllers/influencerController.js";

const router = express.Router();
const storage = multer.memoryStorage();
const upload = multer({ storage: storage });

// Fetch all influencers
router.get('/influencers_profile', getAllInfluencers);

// Fetch influencers based on influencer id
router.get('/influencers_profile/:id', getInfluencerById);

// Search and filter influencers by business
router.get('/searchInfluencers', searchInfluencers);

// Fetch the influencers in business's saved list
router.get('/savedInfluencers', savedInfluencers);

// Check a single influencer in business's saved list
router.get('/savedInfluencer', savedInfluencer);

// Add a campaign to influencer's saved list
router.post('/savedInfluencer', addSavedInfluencer);

// Remove a campaign from influencer's saved list
router.delete('/savedInfluencer', removeSavedInfluencer);

//Fetch information about the current-login influencer
router.get('/current-login-influencer', getCurrentInfluencerProfile);

//Fetch information about the current-login influencer to setting page
router.get('/influencer/setting', getCurrentInfluencerProfile);

// Update influencer profile information
router.put('/influencer/profile/update', updateInfluencerProfileInfo);

// Post influencer images
router.post('/postInfluencerImages', upload.fields([{ name: 'avatar_image', maxCount: 1 }, { name: 'background_image', maxCount: 1 }]), postInfluencerImages);

// Get influencer images
router.get('/getInfluencerImages/:id', getInfluencerImages);

// Post influencer CV
router.post('/postInfluencerCV/:id', upload.single('cv'), postInfluencerCV);

// Post influencer report
router.post('/postInfluencerReport/:id-:task_name', upload.single('report-file'), postInfluencerReport);

router.get('/getInfluencerReport/:id/:task_name', getInfluencerReport);

export const influencerAPIs = router;