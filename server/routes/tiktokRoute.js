import express from 'express';
import { connectTikTok, getTikTok } from '../controllers/tiktokController.js';

const router = express.Router();

// Endpoint to connect and fetch TikTok data
router.post('/connectTikTok', connectTikTok);

router.get('/getTikTokData', getTikTok);

export const tiktokAPIs = router;
