<script setup>
import BusinessHeader from "@/components/BusinessHeader.vue";
import Footer from "@/components/Footer.vue";
import { ref, onMounted, computed } from "vue";
import { useRoute, useRouter } from 'vue-router';
import axios from 'axios';
import TikTokIcon from '@/components/icons/TikTokIcon.vue';

const route = useRoute();
const router = useRouter();
const campaignId = ref(route.params.id);
const image = ref(null);
const campaign = ref(null);
const milestones = ref([]);

const editCampaign = () => {
  router.push({
    name: 'edit-campaign',
    params: { campaign: campaign.value }
  });
};

async function fetchCampaign() {
	try {
		console.log('Fetching campaign with ID:', campaignId.value);
		const response = await axios.get(`${import.meta.env.VITE_API_URL}/api/campaigns/${campaignId.value}`);
		const imageResponse = await axios.get(`${import.meta.env.VITE_API_URL}/api/getCampaignImages/${campaignId.value}`, {
			withCredentials: true,
		});
		campaign.value = response.data;
		image.value = imageResponse.data.avatarUrl;
	} catch (error) {
		console.error('Error fetching campaign:', error);
	}
}

const platformIcons = computed(() => {
  if (!campaign.value || !campaign.value.platform) return [];
  const platforms = campaign.value.platform.split(', ');
  const icons = {
    Facebook: 'mdi-facebook',
    Instagram: 'mdi-instagram',
    Youtube: 'mdi-youtube',
    TikTok: 'tiktok-svg'
  };
  return platforms.map(platform => icons[platform.trim()]);
});

async function fetchMilestones() {
    try {
        const response = await axios.get(`${import.meta.env.VITE_API_URL}/api/milestones`, {
            params: { campaign_id: campaignId.value },
        });
        milestones.value = response.data;
    } catch (error) {
        console.error('Error fetching milestones:', error);
    }
}

onMounted(() => {
    fetchCampaign();
    fetchMilestones();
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
    <BusinessHeader />
    <v-container class="py-8 px-16 d-flex flex-row" fluid>
        <div class="ca_detail w-50" v-if="campaign">
			<div class="d-flex justify-space-between">
				<div>
					<v-icon color="red-darken-1">mdi-map-marker</v-icon>
					<span class="ml-2 font-weight-bold text-body-1">{{ campaign.location }}</span>
				</div>
				<v-icon class="mr-3" @click="editCampaign">
				mdi-file-edit-outline
				</v-icon>
			</div>
            <p class="text-h4 font-weight-bold mt-8">{{ campaign.campaign_title }}</p>
            <div class="d-flex justify-space-between rounded-pill mt-8">
				<div class="d-flex flex-row">
				<div v-for="icon in platformIcons" :key="icon" class="sns rounded-circle py-1 mr-2" :class="iconClass(icon)">
					<v-icon v-if="icon !== 'tiktok-svg'" class="mx-1 mb-1">{{ icon }}</v-icon>
					<TikTokIcon v-else-if="icon === 'tiktok-svg'" class="mx-2 my-1" />
				</div>
				</div>
				<p class="mr-3 font-weight-medium highlight">Số lượng cần tuyển: {{ campaign.number_of_application }} • Ngày đăng: {{ formatDate(campaign.create_date) }}</p>
			</div>
			<h3 class="font-weight-bold mt-8">Ngành: <span class="text-grey-darken-1 font-weight-medium">{{ campaign.industry }}</span></h3>
			<div class="mt-12">
				<h2>Thưởng / Thù lao</h2>
				<div class="d-flex flex-column border-thin rounded-lg pa-6 my-5">
					<p class="pa-2 text-grey-darken-1">{{ campaign.prize }}</p>
				</div>
			</div>
			<div class="mt-10">
					<h2>Mốc thời gian</h2>
					<div v-for="milestone in milestones" :key="milestone.id" class="d-flex justify-space-between border-thin rounded-lg pa-6 my-5">
						<h3 class="pa-2">{{ milestone.milestone_title }}</h3>
						<div class="d-flex flex-row">   
							<p class="pa-2 text-grey-darken-1">{{ formatDate(milestone.milestone_start_date) }}</p>
							<v-icon class="ma-2">mdi-arrow-right</v-icon>
							<p class="pa-2 text-grey-darken-1">{{ formatDate(milestone.milestone_end_date) }}</p>
						</div>
					</div>
			</div>
			<div class="mt-12">
				<h2>Mô tả chiến dịch</h2>
				<div class="d-flex flex-column border-thin rounded-lg pa-6 my-5">
				<p class="pa-2 text-grey-darken-1">{{ campaign.description }}</p>
				</div>
			</div>
        </div>
        <div class="w-50 pl-16">
            <v-img v-if="image" aspect-ratio="16/9" rounded cover :src="image" ></v-img>
            <router-link v-if="campaign" :to="{ name: 'pending-application', params: { id: campaignId.value }}" class="text-decoration-none">
                <v-btn type="submit" class="text-none mt-10 pa-7 " color="#3F63B5" size="large" variant="elevated" block>Danh sách ứng viên &rarr;</v-btn>
            </router-link>
          <router-link v-if="campaign" :to="{ name: 'campaign-timeline-influencer', params: { id: campaignId.value, bid: campaign.business_id }}"
              class="text-decoration-none"
          >
            <v-btn type="submit" class="text-none mt-10 pa-7" color="#2C928E" size="large" variant="elevated" block>
              Quản lý chiến dịch &rarr;
            </v-btn>
          </router-link>
        </div>   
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

.ca_detail {
  	font-family: 'Inter';
}

.campaign_card p {
 	font-family: 'Inter';
}
.sns {
	width: 32px;
	height: 32px;
}

.v-btn {
  	font-family: 'Inter';
}

.highlight {
  	color: #3F63B5;
}
</style>