<script setup>
import BusinessHeader from "@/components/BusinessHeader.vue";
import Footer from "@/components/Footer.vue";
import {computed, onMounted, ref} from "vue";
import { useToast } from "vue-toastification";
import {useRoute} from "vue-router";
import axios from "axios";
import TikTokIcon from '@/components/icons/TikTokIcon.vue';

const rating = ref(0);
const toast = useToast();
const influencer = ref(null);
const route = useRoute();

const business_id = ref(null);
const influencer_id = ref(route.params.id);
const influencerImages = ref(null);
console.log('Influencer ID:', influencer_id.value);
const isInfluencerSaved = ref(false);


async function fetchInfluencerDetail() {
    try {
		const response = await fetch(`${import.meta.env.VITE_API_URL}/api/influencers_profile/${route.params.id}`);
		if (!response.ok) {
			throw new Error('Failed to fetch influencer details');
		}
		influencer.value = await response.json();
		console.log('get data:',influencer.value);
    } catch (error) {
      	console.error('Error fetching influencers:', error);
    }
}

const fetchInfluencerImages = async () => {
  try {
	const response = await axios.get(`${import.meta.env.VITE_API_URL}/api/getInfluencerImages/${route.params.id}`, {
	  withCredentials: true,
	});
	influencerImages.value = response.data;
  } catch (error) {
	console.error("Error fetching influencer images:", error);
  }
};

async function saveBtnStatus() {
    try {
		const response = await axios.get(`${import.meta.env.VITE_API_URL}/api/savedInfluencer`, {
			params: { business_id: business_id.value, influencer_id: influencer_id.value },
			withCredentials: true,
		});
		if (response.data) {
			isInfluencerSaved.value = true;
		} else {
			isInfluencerSaved.value = false;
		}
    } catch (error) {
		if(error.response && error.response.status === 404){
			isInfluencerSaved.value = false;
			console.log('Influencer not found in the saved list');
		} else {
			console.error('Error fetching save status:', error);
		}
    }
}

onMounted(async () => {
	try {
		const response = await axios.get(`${import.meta.env.VITE_API_URL}/api/user-info`, {
		withCredentials: true,
		});
		const user = response.data.user;
		business_id.value = user.id;
		console.log('Business ID:', business_id.value);
		fetchInfluencerDetail();
		fetchInfluencerImages();
		saveBtnStatus();
	} catch (error) {
		console.error('Error fetching user info:', error);
	}
});

function maskEmail(email) {
	const atIndex = email.indexOf('@');
	if (atIndex > 0) {
		return '*'.repeat(atIndex) + email.slice(atIndex);
	}
	return email;
}

function maskPhoneNumber(phoneNumber) {
	if (phoneNumber.startsWith('0')) {
		phoneNumber = '+84' + phoneNumber.slice(1);
	}
	if (phoneNumber.startsWith('+84')) {
		const maskedPart = '*'.repeat(phoneNumber.length - 7);
		return phoneNumber.slice(0, 3) + maskedPart + phoneNumber.slice(-3);
	}
	if (phoneNumber.length > 3) {
		return '*'.repeat(phoneNumber.length - 3) + phoneNumber.slice(-3);
	}
	return phoneNumber;
}

const saveInfluencer = async () => {
	try {
		if(!isInfluencerSaved.value){
		await axios.post(`${import.meta.env.VITE_API_URL}/api/savedInfluencer`, {
			business_id: business_id.value,
			influencer_id: influencer_id.value,
		}, {
			withCredentials: true,
		});
		isInfluencerSaved.value = true;
		toast.success('Lưu ứng viên thành công.');
		console.log('Influencer saved successful');
		} else {
		await axios.delete(`${import.meta.env.VITE_API_URL}/api/savedInfluencer`, {
			params: { business_id: business_id.value, influencer_id: influencer_id.value },
			withCredentials: true,
		});
		isInfluencerSaved.value = false;
		toast.info("Xóa khỏi danh sách đã lưu.");
		console.log('Influencer removed from save list');
		}
	} catch (error) {
		console.error('Error saving influencer', error);
	}
};

</script>

<template>
	<BusinessHeader />

	<v-container class="py-8 px-16" fluid>
		<div v-for="i in influencer">
			<!-- Cover Image Section -->
			<div class="cover-image-section">
				<div>
					<v-img v-if="influencerImages" :src=influencerImages.backgroundUrl :height="280" aspect-ratio="16/9" alt="Influencer cover image" cover class="rounded-lg" />
				</div>
			</div>

			<!-- Profile Section -->
			<div class="profile-section d-flex flex-row justify-space-between ml-16">
				<div class="ml-16 mt-n15 d-flex flex-row">
					<!-- Profile Image -->
					<div class="mt-n7 mr-6">
						<v-img v-if="influencerImages" :src=influencerImages.avatarUrl :width="180" :height="180" aspect-ratio="1/1" cover alt="Avatar" class="rounded-circle mt-n3" />
					</div>
					<!-- Profile Name and Info -->
					<div class="mt-13 ml-10 pt-5">
						<h2 class="profile-name font-weight-bold mb-2">{{ i.name }}</h2>
						<p class="text-muted">@{{ i.nick_name }}</p>
					</div>
				</div>

				<!-- Profile Buttons -->
				<div class="mt-6">
					<v-btn color="primary" class="mr-5" small @click="saveInfluencer">
						<v-icon start>{{ isInfluencerSaved ? 'mdi-minus-circle' : 'mdi-plus-circle' }}</v-icon>
						{{ isInfluencerSaved ? 'Bỏ lưu' : 'Lưu' }}
					</v-btn>
					<v-btn outlined small>
						<v-icon icon="mdi-bell" start></v-icon>
						Thông báo
					</v-btn>
				</div>
			</div>

			<!-- Detail Information -->
			<div class="d-flex flex-row justify-space-between mt-8">
				<!-- Left Section -->
				<div class="my-5">
					<div class="mb-10">
						<h2 class="mb-7">Giới thiệu</h2>
						<p>{{ i.biography }}</p>
					</div>

					<div class="">
						<h2 class="mb-5">Đánh giá</h2>
						<v-rating
							:model-value="i.ratings_star"
							background-color="grey lighten-1"
							color="amber"
							half-increments
							dense
						></v-rating>
					</div>

					<div class="mt-7 font-weight-bold text-h6">
						<span class="">Số chiến dịch đã tham gia: </span>
						<span v-if="i.num_of_joined_campaign !== null">{{ i.num_of_joined_campaign }}</span>
						<span v-else>0</span>
					</div>
				</div>
				<!-- Right Section -->
				<div class="mr-5 d-flex flex-column right_section ga-2">
					<v-list dense class="pa-0 ma-0 d-flex flex-column ga-2">
						<h4 class="font-weight-bold ">Email</h4>
						<v-list-item class="px-0">
							<v-icon class="mr-2">mdi-email-outline</v-icon>
							{{ maskEmail(i.email) }}
						</v-list-item>

						<h4 class="font-weight-bold">Số điện thoại</h4>
						<v-list-item class="px-0">
							<v-icon class="mr-2">mdi-phone</v-icon>
							{{ maskPhoneNumber(i.phone_number) }}
						</v-list-item>

						<h4 class="font-weight-bold">Thành phố</h4>
						<v-list-item class="px-0">
							<v-icon class="mr-2">mdi-map-marker-outline</v-icon>
							{{ i.work_location }}
						</v-list-item>
					</v-list>

					<!-- Social Media Links -->
					<div>
						<h4 class="font-weight-bold mb-4">Mạng xã hội</h4>
						<v-btn icon color="blue" class="mx-1 sns">
							<v-icon large>mdi-facebook</v-icon>
						</v-btn>
						<v-btn icon color="red-darken-1" class="mx-1 sns">
							<v-icon large>mdi-youtube</v-icon>
						</v-btn>
						<v-btn icon color="pink-accent-2" class="mx-1 sns">
							<v-icon large>mdi-instagram</v-icon>
						</v-btn>
						<v-btn icon color="black" class="mx-1 sns">
							<TikTokIcon />
						</v-btn>
					</div>
				</div>
			</div>
		</div>
	</v-container>

	<Footer />
</template>

<style scoped>
@import url("https://fonts.googleapis.com/css2?family=Inter:ital,opsz,wght@0,14..32,100..900;1,14..32,100..900&family=Oleo+Script:wght@400;700&display=swap");
.v-container {
	font-family: "Inter", sans-serif;
}
.cover-image {
  border-radius: 10px;
}

.profile-avatar {
  width: 120px;
  height: 120px;
}
.profile-name {
  margin: 0;
  font-size: 2rem;
}
p {
  line-height: 1.6;
}
.sns {
	width: 40px;
	height: 40px;
}

@media (max-width: 600px) {
  .cover-image {
    height: 180px;
  }
  .profile-avatar {
    width: 100px;
    height: 100px;
  }
  .profile-name {
    font-size: 1.2rem;
  }
}

@media (max-width: 1024px) {
  .right_section{
    margin-top: 0;
    padding-top: 0;
  }
}
</style>
