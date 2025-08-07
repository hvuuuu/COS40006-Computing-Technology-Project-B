<script setup>
import BusinessHeader from "@/components/BusinessHeader.vue";
import Footer from "@/components/Footer.vue";
import {computed, onMounted, ref} from "vue";
import axios from "axios";
import {useRouter} from "vue-router";
import TikTokIcon from '@/components/icons/TikTokIcon.vue';

const influencers = ref([]);
const influencerImages = ref({});
const business_id = ref('');

const currentPage = ref(1);
const perPage = ref(12);

const router = useRouter();

const fetchInfluencerImages = async (influencerId) => {
  try {
    const response = await axios.get(`${import.meta.env.VITE_API_URL}/api/getInfluencerImages/${influencerId}`, {
      withCredentials: true,
    });
	  influencerImages.value[influencerId] = response.data;
  } catch (error) {
	  console.error("Error fetching influencer images:", error);
  }
};

async function fetchSavedInfluencers() {
  try {
    const response = await axios.get(`${import.meta.env.VITE_API_URL}/api/savedInfluencers`, {
      params: {
        business_id: business_id.value
      }
    });
    if(!response.data) {
      throw new Error('Failed to fetch saved influencers');
    }
    influencers.value = response.data.map(influencer => ({
      id: influencer.influencer_id,
      name: influencer.name,
      nickname: influencer.nick_name,
      location: influencer.work_location,
      field: influencer.experience_field,
      followers: influencer.followers,
    }));
    for (const influencer of influencers.value) {
      await fetchInfluencerImages(influencer.id);
    }
  } catch (error) {
    console.error('Error fetching saved influencers:', error);
  }
}

const formatFollowers = (followers) => {
    if (followers >= 1000000) {
        return (followers / 1000000).toFixed(1) + 'M';
    } else if (followers >= 1000) {
        return (followers / 1000).toFixed(1) + 'K';
    } else if (followers >= 1000000000) {
        return (followers / 1000000000).toFixed(1) + 'B';
    } else {
        return followers;
    }
};

onMounted(async () => {
  try {
    const response = await axios.get(`${import.meta.env.VITE_API_URL}/api/user-info`, {
      withCredentials: true,
    });
    const user = response.data.user;
    business_id.value = user.id;
    console.log('Business ID:', business_id.value);
    fetchSavedInfluencers();
  } catch (error) {
    console.error('Error fetching user info:', error);
  }
});

const paginatedInfluencers = computed(() => {
  const start = (currentPage.value - 1) * perPage.value;
  const end = start + perPage.value;
  return influencers.value.slice(start, end);
});

const pageCount = computed(() => {
  return Math.ceil(influencers.value.length / perPage.value);
});

function goToDetail(influencer) {
  router.push({ path: `/influencer-profile/${influencer.id}` });
}

</script>

<template>
  <BusinessHeader/>

  <v-container class="px-md-16 px-16" fluid>
    <!-- Heading Text -->
    <v-row>
      <v-col cols="12">
        <h1 class="mb-2 headingtext">Danh sách đã lưu</h1>
      </v-col>
    </v-row>

    <!-- KOL Cards -->
    <v-row>
      <v-col
          v-for="influencer in paginatedInfluencers"
          :key="influencer.nickname"
          cols="12"
          sm="6"
          md="4"
          lg="3"
          class="mb-6 px-6"
      >
        <v-card class="business-card rounded-xl" elevation="6" @click="goToDetail(influencer)">
          <!-- Background Image -->
          <v-img
              v-if="influencerImages[influencer.id]" :src=influencerImages[influencer.id].backgroundUrl
              height="150"
              class="card-banner"
              aspect-ratio="1/1" cover
          ></v-img>

          <!-- Avatar -->
          <v-avatar
              size="120"
              class="avatar-overlay rounded-circle"
              color="white"
              tile
          >
            <v-img
                v-if="influencerImages[influencer.id]" :src=influencerImages[influencer.id].avatarUrl
                max-width="120"
                max-height="120"
                aspect-ratio="1/1" cover
            ></v-img>
          </v-avatar>

          <!-- Content -->
          <v-card-text class="card-content">
            <div class="text-h6 font-weight-bold text-center mb-2">
              {{ influencer.nickname }}
            </div>
            <div class="text-subtitle-1 font-weight-light text-center">
              {{ influencer.field }}
            </div>
            <div class="d-flex align-center text-center mt-3">
              <v-col cols="6">
                <p class="text-h6 font-weight-bold">{{ formatFollowers(influencer.followers)}}</p>
                <p class="text-body-1" style="color: #42A5F5;">Followers</p>
              </v-col>
              <v-col cols="6">
                <p class="text-h6 font-weight-medium">
                  <v-icon>mdi-map-marker</v-icon>
                </p>
                <p class="text-body-1" style="color: #42A5F5;">{{ influencer.location }}</p>
              </v-col>
            </div>
          </v-card-text>

          <!-- Social Icons -->
          <div class="mt-2">
            <v-btn icon color="blue" class="mx-3 sns">
							<v-icon large>mdi-facebook</v-icon>
						</v-btn>
						<v-btn icon color="red-darken-1" class="mx-3 sns">
							<v-icon large>mdi-youtube</v-icon>
						</v-btn>
						<v-btn icon color="pink-accent-2" class="mx-3 sns">
							<v-icon large>mdi-instagram</v-icon>
						</v-btn>
						<v-btn icon color="black" class="mx-3 sns">
							<TikTokIcon />
						</v-btn>
          </div>
        </v-card>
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

  <Footer/>
</template>

<style scoped>
.headingtext {
  color: #757575;
}

.business-card {
  position: relative;
  overflow: hidden;
  text-align: center;
  height: 450px;
}

.card-banner {
  background-image: url("https://cdn.vuetifyjs.com/images/parallax/material2.jpg");
}

.avatar-overlay {
  position: absolute;
  top: 20%;
  left: 50%;
  transform: translateX(-50%);
  z-index: 1;
  border: 5px solid white;
}

.card-content {
  padding-top: 20%;
  overflow: hidden;
  height: 230px;
  display: -webkit-box;
  -webkit-line-clamp: 3;
  -webkit-box-orient: vertical;
}

.custom_label {
  font-size: 15px;
}

.sns {
	width: 36px;
	height: 36px;
}

@media (max-width: 600px) {
  .avatar-overlay {
    top: 70px;
  }
  .card-content {
    padding-top: 40px;
  }
}
</style>