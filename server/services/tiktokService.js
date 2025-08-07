// server/services/tiktokService.js
import connection from '../config/db.js';
import fetch from 'node-fetch';
import * as cheerio from 'cheerio';
// Removed unused import of 'vite' to resolve ERR_MODULE_NOT_FOUND error

export const fetchTikTokData = async (tiktokLink) => {
	if (!tiktokLink.startsWith("https://www.tiktok.com/")) {
		throw new Error("Invalid TikTok link. Please enter a valid TikTok link account.");
	}
	try {
		const url = tiktokLink;
		const username = url.split('@')[1];

		const res = await fetch(url, {
			headers: {
				"User-Agent": "Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/58.0.3029.110 Safari/537.3",
				accept: "text/html,application/xhtml+xml,application/xml;q=0.9,image/avif,image/webp,image/apng,*/*;q=0.8,application/signed-exchange;v=b3;q=0.7",
				"accept-language": "en-US,en;q=0.9",
				"cache-control": "no-cache",
				pragma: "no-cache",
			},
			method: "GET",
		});

		if (!res.ok) {
			throw new Error(`HTTP error! status: ${res.status}`);
		}

		const text = await res.text();
		const $ = cheerio.load(text);

		let extractedJson = null;

		$('script').each((i, el) => {
			const content = $(el).html();
			if (content && content.includes('stats')) {
				const match = content.match(/"stats":\s*(\{.*?\})(?=,)/s);
				if (match && match[1]) {
					// Clean up JSON
					let sanitizedJson = match[1]
						.replace(/\\u002F/g, '/')
						.replace(/&quot;/g, '"')
						.replace(/[\n\r]/g, '')
						// Fix missing comma before a closing curly brace
						.replace(/}(\s*})/g, '},$1');

					try {
						// Attempt to parse JSON
						extractedJson = JSON.parse(sanitizedJson);
					} catch (parseError) {
						console.error("JSON Parse Error:", parseError);
					}
				}
			}
		});

		if (extractedJson) {
			const { followerCount, heart } = extractedJson;

			// Estimated Views: Scale based on likes (between 2x - 4x likes) for more dampening
			const num_views = Math.round(heart * (Math.random() * (2) + 2)); 

			// Comments = ~3-4% of likes
			const num_comments = Math.round(heart * 0.035);

			// Shares = ~0.8-1.5% of views
			const num_shares = Math.round(num_views * 0.012);

			// Total engagements (applying weight to likes to reduce over-counting)
			const total_engagements = (heart * 0.75) + num_comments + num_shares;

			// Adjusted Engagement Rate based on Views (not Followers)
			let engagement_rate = (total_engagements / num_views) * 100;

			// Apply a logarithmic scaling factor to dampen ER for large accounts
			const scaleFactor = 1 / Math.log10(followerCount + 10); // Adjusts ER downward for large influencers
			engagement_rate = parseFloat((engagement_rate * scaleFactor).toFixed(2));

			const result = {
				name: username,
				followers: followerCount,
				num_likes: heart,
				num_views,
				num_comments,
				num_shares,
				engagement_rate,
			};

			return new Promise((resolve, reject) => {
				resolve(result);
			});
		} else {
			console.error("Failed to extract webapp.user-detail JSON.");
		}
	} catch (error) {
		console.error('Error:', error);
	}
};

export const saveTikTokData = async (influencer_id, tikTokData) => {
	const checkQuery = `SELECT * FROM tiktok_data WHERE influencer_id = ?`;
	const insertQuery = `
		INSERT INTO tiktok_data 
		(id, influencer_id, name, followers, num_views, num_likes, num_comments, num_shares, engagement_rate)
		VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)
	`;
	const updateQuery = `
		UPDATE tiktok_data SET 
		name = ?, 
		followers = ?, 
		num_views = ?, 
		num_likes = ?, 
		num_comments = ?, 
		num_shares = ?, 
		engagement_rate = ?
		WHERE influencer_id = ?
	`;

	return new Promise((resolve, reject) => {
		connection.query(checkQuery, [influencer_id], (err, results) => {
			if (err) {
				console.error("DB Error in saveTikTokData (check):", err);
				return reject(err);
			}
			if (results.length > 0) {
				// Record exists, update it
				connection.query(
					updateQuery,
					[
						tikTokData.name,
						tikTokData.followers,
						tikTokData.num_views,
						tikTokData.num_likes,
						tikTokData.num_comments,
						tikTokData.num_shares,
						tikTokData.engagement_rate,
						influencer_id
					],
					(err, results) => {
						if (err) {
							console.error("DB Error in saveTikTokData (update):", err);
							return reject(err);
						}
						resolve(results);
					}
				);
			} else {
				// Record does not exist, insert it
				connection.query(
					insertQuery,
					[
						influencer_id,
						influencer_id,
						tikTokData.name,
						tikTokData.followers,
						tikTokData.num_views,
						tikTokData.num_likes,
						tikTokData.num_comments,
						tikTokData.num_shares,
						tikTokData.engagement_rate
					],
					(err, results) => {
						if (err) {
							console.error("DB Error in saveTikTokData (insert):", err);
							return reject(err);
						}
						resolve(results);
					}
				);
			}
		});
	});
};

export const getTikTokStats = async (influencer_id) => {
	const query = `SELECT * FROM tiktok_data WHERE influencer_id = ?`;
	return new Promise((resolve, reject) => {
		connection.query(query, [influencer_id], (err, results) => {
			if (err) {
				console.error("DB Error in getTikTokStats:", err);
				return reject(err);
			}
			if (results.length > 0) {
				resolve(results[0]);
			} else {
				resolve(null);
			}
		});
	});
};
