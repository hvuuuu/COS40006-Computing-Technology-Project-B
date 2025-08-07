import express from "express";
import { calculateSimilarity, explainSimilarityRate } from "../controllers/recommendAlgoController.js";


const router = express.Router();

// Fetch similarity rate 
router.get('/similarity/:id-:influencer_id', calculateSimilarity);

router.get('/explanation/:id-:influencer_id', explainSimilarityRate);

// Fetch explanation of the similarity rate

export const recommendationAPIs = router;