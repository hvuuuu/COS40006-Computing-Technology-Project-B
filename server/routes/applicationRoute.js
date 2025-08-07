import express from 'express';
import { 
    getPendingApplications,
    getActiveKOLs,
    acceptKOLs,
    rejectKOLs,
    updateSimilarityScore,
    updateExplanation
} from '../controllers/applicationController.js';

const router = express.Router();

router.get('/pending-application/:campaignId', getPendingApplications);
// get approved applications of each campaign
router.get('/active/:campaignId', getActiveKOLs);

// put applications to be accepted
router.post('/accept/:applicationId', acceptKOLs);

// delete applications to be rejected
router.delete('/reject/:applicationId', rejectKOLs);

// put new similarity_score to the database
router.post('/similarity/:applicationId', updateSimilarityScore);

router.post('/explain/:applicationId', updateExplanation);


export const applicationAPIs = router;