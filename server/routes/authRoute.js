import express from 'express';
import { login } from '../controllers/authController.js';
import { checkSession } from "../controllers/authController.js";
import { fetchUserInfo } from "../controllers/authController.js";
import { logout } from "../controllers/authController.js";
import { registerInfluencer } from "../controllers/authController.js";
import { registerBusiness } from "../controllers/authController.js";
import { businessProfileCreation } from "../controllers/authController.js";
import { influencerProfileCreation } from '../controllers/authController.js';
import { validateEmail } from "../controllers/authController.js";
import { validatePhone } from "../controllers/authController.js";
import { admin } from "../controllers/authController.js";
import { fetchInfluencers } from "../controllers/authController.js";
import { fetchBusinesses } from "../controllers/authController.js";
import { deleteInfluencer } from "../controllers/authController.js";
import { deleteBusiness } from "../controllers/authController.js";
import { fetchCampaign } from "../controllers/authController.js";
import {validateTaxNumber} from "../controllers/authController.js";
import { deleteCampaign } from '../controllers/authController.js';



const router = express.Router();

router.post('/login', login);
router.get('/check-session', checkSession)
router.get('/user-info', fetchUserInfo)
router.post('/logout', logout)
router.post('/register/influencer', registerInfluencer)
router.post('/register/business', registerBusiness)
router.post('/saveBusinessProfile', businessProfileCreation);
router.post('/saveInfluencerProfile', influencerProfileCreation);
router.post('/checkEmail', validateEmail)
router.post('/checkPhone', validatePhone)
router.post('/checkTaxNumber', validateTaxNumber);
router.post('/admin', admin)
router.get('/influencers', fetchInfluencers);
router.get('/businesses', fetchBusinesses);
router.delete('/influencers/:id', deleteInfluencer);
router.delete('/businesses/:id', deleteBusiness);
router.get('/campaigns', fetchCampaign);
router.delete('/delete_campaigns/:id', deleteCampaign);

export const authAPIs = router;
