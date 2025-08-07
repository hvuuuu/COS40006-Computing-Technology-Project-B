<script setup>
import InfluencerHeader from '@/components/InfluencerHeader.vue';
import Footer from '@/components/Footer.vue';
import { ref, computed, onMounted } from 'vue';
import axios from 'axios';
import TikTokIcon from '@/components/icons/TikTokIcon.vue';

const campaigns = ref([]);
const influencer_id = ref('');
const campaignImages = ref({});
const currentPage = ref(1);
const perPage = ref(8); // Number of campaigns per page

// Paginated campaigns
const paginatedCampaigns = computed(() => {
  const start = (currentPage.value - 1) * perPage.value;
  const end = start + perPage.value;
  return campaigns.value.slice(start, end);
});

// Total page count
const pageCount = computed(() => {
  return Math.ceil(campaigns.value.length / perPage.value);
});

// Fetch campaigns from the backend
async function fetchCampaigns() {
  try {
    const response = await axios.get(`${import.meta.env.VITE_API_URL}/api/savedCampaigns`, {
      params: {
        influencer_id: influencer_id.value
      }
    });
    if (!response.data) {
      throw new Error('Failed to fetch campaigns');
    }
    campaigns.value = response.data.map(campaign => ({
      id: campaign.campaign_id,
      title: campaign.campaign_title,
      candidates: `Số lượng cần tuyển: ${campaign.number_of_application}`,
      date: campaign.create_date,
      reward: campaign.prize,
      location: campaign.location,
      platform: campaign.platform
    }));
    for (const campaign of campaigns.value) {
      await fetchCampaignImages(campaign.id);
    }
  } catch (error) {
    console.error('Error fetching campaigns:', error);
  }
}

const fetchCampaignImages = async (campaignId) => {
  try {
    const response = await axios.get(`${import.meta.env.VITE_API_URL}/api/getCampaignImages/${campaignId}`, {
      withCredentials: true,
    });
    campaignImages.value[campaignId] = response.data;
  } catch (error) {
    console.error("Error fetching campaign images:", error);
  }
};

const getPlatformIcons = (platform) => {
  if (!platform) return [];
  const platforms = platform.split(', ');
  const icons = {
    Facebook: 'mdi-facebook',
    Instagram: 'mdi-instagram',
    Youtube: 'mdi-youtube',
    TikTok: 'tiktok-svg'
  };
  return platforms.map(platform => icons[platform.trim()]);
};

onMounted(async () => {
  try {
    const response = await axios.get(`${import.meta.env.VITE_API_URL}/api/user-info`, {
      withCredentials: true,
    });
    const user = response.data.user;
    userName.value = user.name;
    influencer_id.value = user.id;
    fetchCampaigns();
  } catch (error) {
    console.error('Error fetching user info:', error.response?.data?.error);
  }
});

const formatDate = (dateString) => {
  const date = new Date(dateString);
  const year = date.getFullYear();
  const month = String(date.getMonth() + 1).padStart(2, '0');
  const day = String(date.getDate()).padStart(2, '0');
  return `${day}/${month}/${year}`;
};

const userName = ref('');
</script>
<template>
    <InfluencerHeader />
    <v-container class="py-8 px-16" fluid>
        <!-- Page Title -->
        <v-row class="mb-6">
            <v-col cols="12">
                <p class="my_campaign">Danh sách đã lưu</p>
            </v-col>
        </v-row>

        <!-- Campaign Cards -->
        <v-row>
            <v-col v-for="(campaign, index) in paginatedCampaigns" :key="index" cols="3" class="ga-6">
                <router-link :to="{ name: 'influencer-campaign-detail', params: { id: campaign.id } }" class="text-decoration-none">
                    <v-sheet class="border-thin rounded">
                        <v-img
                            v-if="campaignImages[campaign.id]"
                            aspect-ratio="16/9"
                            :height="220"
                            rounded
                            cover
                            :src="campaignImages[campaign.id].avatarUrl"
                        ></v-img>
                        <div class="campaign_card pa-4">
                            <p class="font-weight-bold text-subtitle-2 mb-3 highlight">{{ campaign.candidates }}</p>
                            <p class="text-h6 font-weight-bold mb-3 text-black">{{ campaign.title }}</p>
                            <div class="mb-5">
                                <v-icon color="red-darken-1 mr-1">mdi-map-marker</v-icon>
                                <span class="text-body-1 font-weight-bold text-grey-darken-1">{{ campaign.location }}</span>
                            </div>
                            <div class="d-flex flex-row">
                                <div class="w-50 d-flex flex-row">
                                    <div v-for="icon in getPlatformIcons(campaign.platform)" :key="icon" class="sns rounded-circle py-1 mr-2" :class="iconClass(icon)">
                                        <v-icon v-if="icon !== 'tiktok-svg'" class="mx-1 mb-1">{{ icon }}</v-icon>
                                        <TikTokIcon v-else-if="icon === 'tiktok-svg'" class="mx-2 my-1" />
                                    </div>
                                </div>
                                <div class="w-50">
                                    <span class="font-weight-bold text-subtitle-2 highlight py-1 float-right">Ngày đăng: {{ formatDate(campaign.date) }}</span>
                                </div>
                            </div>
                        </div>
                    </v-sheet>
                </router-link>
            </v-col>
        </v-row>

        <!-- Pagination -->
		<v-row>
			<v-col cols="12" class="d-flex justify-center">
				<v-pagination
					:length="pageCount"
					v-model="currentPage"
					:total-visible="5"
				></v-pagination>
			</v-col>
		</v-row>
    </v-container>
    <Footer />
</template>
<script>
export default {
	methods: {
		iconClass(icon) {
			switch (icon) {
				case 'mdi-facebook':
				return 'bg-blue';
				case 'mdi-instagram':
				return 'bg-pink-accent-2';
				case 'mdi-youtube':
				return 'bg-red-darken-1';
				case 'tiktok-svg':
				return 'bg-black';
				default:
				return '';
			}
		}
	}
};
</script>
<style scoped>
@import url("https://fonts.googleapis.com/css2?family=Inter:ital,opsz,wght@0,14..32,100..900;1,14..32,100..900&family=Oleo+Script:wght@400;700&display=swap");

.greeting {
    font-family: 'Playfair Display', serif;
    font-size: 2.5rem;
}

.my_campaign {
    font-family: 'Inter';
    font-size: 2rem;
    color: #535862;
    font-weight: 600;
}

.campaign_card p,
.campaign_card .text-subtitle-2 {
    font-family: 'Inter';
	white-space: nowrap;
	overflow: hidden;
	text-overflow: ellipsis;
}


.highlight {
	color: #3F63B5;
}

.sns {
	width: 32px;
	height: 32px;
}

</style>