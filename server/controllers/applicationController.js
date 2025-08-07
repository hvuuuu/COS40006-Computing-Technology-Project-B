import { getAcceptedKOLs, getInfluencerInfo, approveInfluencer, deleteInfluencer, updateScore, updateExplanations } from '../services/applicationService.js';

export const getPendingApplications = async (req, res) => {
    try {
        const { campaignId } = req.params;
        const pendingApplications = await getInfluencerInfo(campaignId);
        res.status(200).json({
            status: 'success',
            message: 'Retrieved pending applications successfully',
            data: pendingApplications
        });
    } catch (error) {
        res.status(500).json({
            status: 'error',
            message: error.message || 'Error retrieving pending applications'
        });
    }
};

export const getActiveKOLs = async (req, res) => {
    try {
        const { campaignId } = req.params;
        const activeKOLs = await getAcceptedKOLs(campaignId);
        res.status(200).json({
            status: 'success',
            message: 'Retrieved active KOLs successfully',
            data: activeKOLs
        });
    } catch (error) {
        res.status(500).json({
            status: 'error',
            message: error.message || 'Error retrieving active KOLs'
        });
    }
};

export const acceptKOLs = async (req, res) => {
    try {
        const { applicationId } = req.params;
        const result = await approveInfluencer(applicationId);
        res.status(200).json({
            status: 'success',
            message: 'Influencer application accepted successfully',
            data: result
        });
    } catch (error) {
        if (error.message === 'AAE_01') {
            res.status(400).json({
                status: 'error',
                error: 'AAE_01',
                message: 'Influencer has already been accepted for this campaign'
            });
        } else {
            res.status(500).json({
                status: 'error',
                message: error.message || 'Error accepting influencer application'
            });
        }
    }
};

export const rejectKOLs = async (req, res) => {
    try {
        const { applicationId } = req.params;
        const result = await deleteInfluencer(applicationId);
        res.status(200).json({
            status: 'success',
            message: 'Influencer application rejected successfully',
            data: result
        });
    } catch (error) {
        res.status(500).json({
            status: 'error',
            message: error.message || 'Error rejecting influencer application'
        });
    }
}

export const updateSimilarityScore = async (req, res) => {
    try {
        const { applicationId } = req.params;
        const { similarityScore } = req.body;
        const result = await updateScore(applicationId, similarityScore);
        res.status(200).json({
            status: 'success',
            message: 'Similarity score updated successfully',
            data: result
        });
    } catch (error) {
        res.status(500).json({
            status: 'error',
            message: error.message || 'Error updating similarity score'
        });
    }
}

export const updateExplanation = async (req, res) => {
    try {
        const { applicationId } = req.params;
        const { explanation } = req.body;
        const result = await updateExplanations(applicationId, explanation);
        res.status(200).json({
            status: 'success',
            message: 'Explanation updated successfully',
            data: result
        });
    } catch (error) {
        res.status(500).json({
            status: 'error',
            message: error.message || 'Error updating explanation'
        });
    }
}
