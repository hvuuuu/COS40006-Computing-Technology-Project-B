import { fetchTikTokData, saveTikTokData, getTikTokStats } from '../services/tiktokService.js';
import { fetchCurrentLoginInfluencer } from '../services/influencersService.js';

export const connectTikTok = async (req, res) => {
  const user = req.session.user;
  if (!user || user.accountType !== 'influencer') {
    return res.status(401).json({ error: "Unauthorized" });
  }

  try {
    // Get the TikTok URL from the influencer's profile
    const profile = await fetchCurrentLoginInfluencer(user.id);
    console.log(profile.tiktok_url);
    if (!profile.tiktok_url) {
      return res.status(400).json({ error: "TikTok URL not found in your profile" });
    }

    // Use the profile's tiktok_url to fetch data
    const tikTokData = await fetchTikTokData(profile.tiktok_url);

    // Save the fetched data into the tiktok_data table (without storing the URL again)
    await saveTikTokData(user.id, tikTokData);
    res.json({ message: "TikTok data linked successfully", data: tikTokData });
  } catch (error) {
    console.error("Error in connectTikTok:", error);
    res.status(500).json({ error: error.message });
  }
};

export const getTikTok = async (req, res) => {
  const user = req.session.user;
  if (!user || user.accountType !== 'influencer') {
    return res.status(401).json({ error: "Unauthorized" });
  }
  try {
    // Get the TikTok URL from the influencer's profile
    await fetchCurrentLoginInfluencer(user.id);

    const tikTokStats = await getTikTokStats(user.id);
    res.json(tikTokStats);
  } catch (error) {
    console.error("Error in getTikTok:", error);
    res.status(500).json({ error: error.message });
  }
}
