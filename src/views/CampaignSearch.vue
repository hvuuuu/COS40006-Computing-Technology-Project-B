<script setup>
import Footer from "@/components/Footer.vue";
import { computed, ref, onMounted, watch } from "vue";
import InfluencerHeader from "@/components/InfluencerHeader.vue";
import { useRouter } from "vue-router";
import axios from 'axios';
import TikTokIcon from '@/components/icons/TikTokIcon.vue';

// Campaigns data
const campaigns = ref([]);
const router = useRouter();
const currentPage = ref(1);
const perPage = ref(12);
const campaignImages = ref({});
const searchQuery = ref('');
const selectedArea = ref([]);
const selectedNumber = ref([]);
const selectedPlatform = ref([]);
const selectedLocation = ref([]);
const selectedTime = ref([]);

const area = ref(['Thể thao', 'Ẩm thực', 'Công nghệ', 'Mỹ phẩm', 'Tiêu dùng', 'Thời trang']);
const number = ref(['1-10', '10-100', '100-1000', '1000+']);
const platform = ref(['TikTok', 'Facebook', 'Instagram', 'Youtube']);
const location = ref(['Hà Nội', 'Sài Gòn', 'Đà Nẵng', 'Cần Thơ']);
const time = ref(["Hôm nay", "Tuần này", "Tháng này", "Năm nay"]);

// Watch for changes in searchQuery and selected filters and update the URL
watch([searchQuery, selectedArea, selectedNumber, selectedPlatform, selectedLocation, selectedTime], ([newQuery, newArea, newNumber, newPlatform, newLocation, newTime]) => {
	router.push({
		path: '/campaign-search',
		query: {
		sq: newQuery,
		area: newArea.join(','),
		num: newNumber.join(','),
		pla: newPlatform.join(','),
		loc: newLocation.join(','),
		time: newTime.join(',')
		}
	});
	fetchCampaigns();

});

// Fetch campaigns from the backend
async function fetchCampaigns() {
  try {
    const response = await axios.get(`${import.meta.env.VITE_API_URL}/api/searchCampaigns`, {
		params: {
			sq: searchQuery.value,
			area: selectedArea.value.join(','),
			num: selectedNumber.value.join(','),
			pla: selectedPlatform.value.join(','),
			loc: selectedLocation.value.join(','),
			time: selectedTime.value.join(',')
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

const pageCount = computed(() => {
  return Math.ceil(campaigns.value.length / perPage.value);
});

const paginatedCampaigns = computed(() => {
  const start = (currentPage.value - 1) * perPage.value;
  const end = start + perPage.value;
  return campaigns.value.slice(start, end);
});

// Fetch user information on mount
onMounted(() => {
  fetchCampaigns();
});

const formatDate = (dateString) => {
  const date = new Date(dateString);
  const year = date.getFullYear();
  const month = String(date.getMonth() + 1).padStart(2, '0');
  const day = String(date.getDate()).padStart(2, '0');
  return `${day}/${month}/${year}`;
};
</script>

<template>
  <InfluencerHeader />
  <v-container class="py-8 px-16" fluid>
    <!-- Search Bar -->
    <v-text-field 
      density="comfortable"
      prepend-inner-icon="mdi-magnify"
      placeholder="Tìm kiếm chiến dịch" 
      class="mb-0"
      hide-details="true"
      variant="outlined"
      v-model="searchQuery"
    >
    </v-text-field>
    <!-- Filtering -->
    <div class="d-flex flex-row my-16 w-100">
      <div class="d-flex flex-column w-25">
        <p class="text-h5 mb-4">Kết quả tìm kiếm cho</p>
        <p class="text-h4 font-weight-bold">{{searchQuery}}</p>
      </div>
      <div class="d-flex flex-row w-75">
        <v-select
          id="area"
          class="mx-3"
          label="Lĩnh vực"
          prepend-inner-icon="mdi-list-box"
          variant="outlined"
          :items=area
          return-object
          chips
          multiple
          v-model="selectedArea"
        >
        </v-select>
        <v-select 
          id="number"
          class="mx-3"
          label="Số lượng tuyển"
          prepend-inner-icon="mdi-account-multiple"
          variant="outlined"
          :items=number
          chips
          multiple
          v-model="selectedNumber"
        ></v-select>
        <v-select
          id="platform"
          class="mx-3"
          label="Nền tảng"
          prepend-inner-icon="mdi-layers"
          variant="outlined"
          :items=platform
          chips
          multiple
          v-model="selectedPlatform"
        ></v-select>
        <v-select
          id="location"
          class="mx-3"
          label="Địa điểm"
          prepend-inner-icon="mdi-map-marker"
          variant="outlined"
          :items=location
          chips
          multiple
          v-model="selectedLocation"
        ></v-select>
        <v-select
          id="time"
          class="ml-3"
          label="Thời gian"
          prepend-inner-icon="mdi-clock"
          variant="outlined"
          :items=time
          chips
          multiple
          v-model="selectedTime"
        ></v-select>
      </div>
    </div>

    <!-- Campaign Cards -->
    <v-row>
      <v-col v-for="(campaign, index) in paginatedCampaigns" :key="index" cols="3" class="ga-6">
        <router-link :to="{ name: 'influencer-campaign-detail', params: { id: campaign.id } }" class="text-decoration-none">
          <v-sheet class="border-thin rounded" >
            <v-img 
              v-if="campaignImages[campaign.id]"
              aspect-ratio="16/9"
              :height="220" 
              rounded 
              cover 
              :src=campaignImages[campaign.id].avatarUrl>
            </v-img>
            <div class="campaign_card pa-4">
              <p class="font-weight-bold text-subtitle-2 mb-2 highlight">{{ campaign.candidates }}</p>
              <p class="text-h6 font-weight-bold mb-2 text-black">{{ campaign.title }}</p>
              <p class="text-body-1 font-weight-bold mb-4 text-grey-darken-1">{{ campaign.location }}</p>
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
    <v-row>
      <!-- Paginate -->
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