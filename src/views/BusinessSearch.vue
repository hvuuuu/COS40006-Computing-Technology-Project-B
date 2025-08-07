<script setup>
import BusinessHeader from "../components/BusinessHeader.vue";
import Footer from "@/components/Footer.vue";
import { computed, onMounted, ref, watch } from "vue";
import {useRouter} from "vue-router";
import axios from "axios";
import TikTokIcon from '@/components/icons/TikTokIcon.vue';

const currentPage = ref(1);
const perPage = ref(12);

const influencers = ref([]);
const influencerImages = ref({});
const fields = ref(['Mỹ phẩm', 'Thể thao', 'Thời trang', 'Công nghệ', 'Ẩm thực', 'Du lịch', 'Khác']);
const locations = ref(['Hà Nội', 'Sài Gòn', 'Đà Nẵng', 'Cần Thơ']);
const platform = ref(['TikTok', 'Facebook', 'Instagram', 'Youtube']);
const engagement = ref(['Thấp', 'Trung bình', 'Cao']);
const number = ref(['< 10K', '10K - 50K', '50K - 100K', '100K - 500K', '> 500K']);

const searchQuery = ref('');
const selectedField = ref([]);
const selectedLocation = ref([]);
const selectedNumber = ref([]);
const selectedPlatform = ref([]);
const selectedEngagement = ref([]);

const router = useRouter();

const paginatedInfluencers = computed(() => {
  const start = (currentPage.value - 1) * perPage.value;
  const end = start + perPage.value;
  return influencers.value.slice(start, end);
});

const pageCount = computed(() => {
  return Math.ceil(influencers.value.length / perPage.value);
});

// Watch for changes in searchQuery and selected filters and update the URL
watch([searchQuery, selectedField, selectedNumber, selectedPlatform, selectedLocation, selectedEngagement], ([newQuery, newField, newNumber, newPlatform, newLocation, newEngagement]) => {
  router.push({
    path: '/business-search',
    query: {
      sq: newQuery,
      field: newField.join(','),
      num: newNumber.join(','),
      pla: newPlatform.join(','),
      loc: newLocation.join(','),
      er: newEngagement.join(','),
    }
  });
  fetchInfluencers();
});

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

const toggle = () => {
    if (selectAllLocations.value) {
        selectedLocation.value = [];
    } else {
        selectedLocation.value = locations.value.slice();
    }
	console.log('Selected locations:', selectedLocation);
};

const selectAllLocations = computed(() => {
    return selectedLocation.value.length === locations.value.length;
});

const selectSomeLocations = computed(() => {
    return selectedLocation.value.length > 0 && selectedLocation.value.length < locations.value.length;
});

async function fetchInfluencers() {
  try {
    const response = await axios.get(`${import.meta.env.VITE_API_URL}/api/searchInfluencers`, {
      params: {
        sq: searchQuery.value,
        field: selectedField.value.join(','),
        loc: selectedLocation.value.join(','),
        num: selectedNumber.value.join(','),
        pla: selectedPlatform.value.join(','),
        er: selectedEngagement.value.join(','),
      }
    });
    if (!response.data) {
      throw new Error('Failed to fetch influencers');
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
    console.error('Error fetching influencers:', error);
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

const fetchData = async () => {
  await fetchInfluencers();
};
onMounted(fetchData);

function goToDetail(influencer) {
  router.push({ path: `/influencer-profile/${influencer.id}` });
}

</script>

<template>
  <BusinessHeader />
  <v-container class="px-md-16 px-16" fluid>
    <!-- Search Bar -->
    <v-row class="my-1">
      <v-col cols="12" class="mx-auto">
        <v-text-field
            density="comfortable"
            v-model="searchQuery"
            label="Tìm kiếm"
            prepend-inner-icon="mdi-magnify"
            class="mb-0"
            hide-details="true"
            variant="outlined"
        ></v-text-field>
      </v-col>
    </v-row>

    <!-- Filtering -->
    <v-row class="mb-6">
      <v-col cols="12" md="4" class="d-flex align-center">
        <div v-if="searchQuery === ''">
          <div class="text-h4 font-weight-bold">Tìm kiếm KOL phù hợp cho chiến dịch của bạn</div>
        </div>
        <div v-else>
          <div class="text-h5 mb-2">Kết quả tìm kiếm cho</div>
          <div class="text-h4 font-weight-bold">{{ searchQuery }}</div>
        </div>
      </v-col>
      <v-col cols="12" md="8">
        <v-row>
          <v-col cols="12" sm="4">
            <v-select
                variant="outlined"
                prepend-inner-icon="mdi-list-box"
                :items="fields"
                v-model="selectedField"
                multiple
                chips
            >
              <template v-slot:label>
                <span class="custom_label">Lĩnh vực</span>
              </template>
            </v-select>
          </v-col>
          <v-col cols="12" sm="4">
            <v-select
                variant="outlined"
                prepend-inner-icon="mdi-account-multiple"
                :items="number"
                v-model="selectedNumber"
                multiple
                chips
            >
              <template v-slot:label>
                <span class="custom_label">Số lượng</span>
              </template>
            </v-select>
          </v-col>
          <v-col cols="12" sm="4">
            <v-select
                variant="outlined"
                prepend-inner-icon="mdi-layers-outline"
                :items="platform"
                v-model="selectedPlatform"
                multiple
                chips
            >
              <template v-slot:label>
                <span class="custom_label">Nền tảng</span>
              </template>
            </v-select>
          </v-col>
          <v-col cols="12" sm="4">
            <v-select
                variant="outlined"
                prepend-inner-icon="mdi-heart"
                :items="engagement"
                v-model="selectedEngagement"
                multiple
                chips
            >
              <template v-slot:label>
                <span class="custom_label">Độ tương tác</span>
              </template>
            </v-select>
          </v-col>
          <v-col cols="12" sm="4">
            <v-select
                variant="outlined"
                prepend-inner-icon="mdi-map-marker"
                :items="locations"
                v-model="selectedLocation"
                item-title="name"
                item-value="name"
                multiple
                chips
                single-line
                class="custom-select"
                label="Địa điểm"
                bg-color="white"
						>
							<template v-slot:prepend-item>
								<v-list-item
									title="Toàn quốc"
									@click="toggle"
								>
									<template v-slot:prepend>
										<v-checkbox-btn
                      :indeterminate="selectSomeLocations && !selectAllLocations"
                      :model-value="selectAllLocations"
                    ></v-checkbox-btn>
									</template>

								</v-list-item>

								<v-divider class="mt-2"></v-divider>
							</template>
              <template v-slot:label>
                <span class="custom_label">Địa điểm</span>
              </template>
            </v-select>
          </v-col>
        </v-row>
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
            <div class="text-subtitle-1 font-weight-regular text-center">
              {{ influencer.field }}
            </div>
            <div class="d-flex align-center text-center mt-3">
              <v-col cols="6">
                <p class="text-h6 font-weight-bold">{{ formatFollowers(influencer.followers) }}</p>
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

  <Footer />
</template>

<style scoped>
.display-1 {
  font-family: 'Inter';
  margin-bottom: 32px;
}

.business-card {
  position: relative;
  overflow: hidden;
  text-align: center;
  height: 450px;
}

.avatar-overlay {
  position: absolute;
  top: 20%;
  left: 50%;
  transform: translateX(-50%);
  z-index: 1;
  border: 5px solid white;
}

.v-card-text {
  padding: 0 1rem;
}

.card-content {
  padding-top: 20%;
  overflow: hidden;
	white-space: nowrap;
	text-overflow: ellipsis;
  height: 230px;
  display: -webkit-box;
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