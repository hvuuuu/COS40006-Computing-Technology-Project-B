import express from 'express';
import multer from "multer";
import {
    getBusinessDetails,
    updateBusinessProfile,
    postBusinessImages,
    getBusinessImages,
    getBusinessInfluencerReport,
} from '../controllers/businessController.js';

const router = express.Router();
const storage = multer.memoryStorage();
const upload = multer({ storage: storage });

// Fetch business details from its profile by business_id
router.get('/business/setting', getBusinessDetails);
// Update business profile
router.put('/business/profile/update', updateBusinessProfile);
// Fetch business details from its profile by business_id fetched from session
router.get('/business-profiles', getBusinessDetails);

// Post business images
router.post('/postBusinessImages', upload.fields([{ name: 'avatar_image', maxCount: 1 }, { name: 'background_image', maxCount: 1 }]), postBusinessImages);

// Get business images
router.get('/getBusinessImages/:id', getBusinessImages);

router.get('/getBusinessInfluencerReport/:id/:task_name', getBusinessInfluencerReport);

export const businessAPIs = router;

