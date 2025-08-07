<template>
  <AdminHeader />
  <v-container class="py-8 px-16" fluid>
    <h1 class="text-h5 font-weight-bold ml-4 mb-5">Quản lý chiến dịch</h1>

    <!-- Search Bar -->
    <v-row class="mb-4 ml-4">
      <v-col cols="12" md="12">
        <v-text-field
            v-model="searchQuery"
            label="Tìm kiếm chiến dịch"
            prepend-icon="mdi-magnify"
            clearable
        ></v-text-field>
      </v-col>
    </v-row>

    <!-- Campaigns Data Table -->
    <v-card flat>
      <v-card-title>Danh sách chiến dịch</v-card-title>
      <v-data-table
          :headers="headers"
          :items="filteredCampaigns"
          class="elevation-1 ml-4 campaign-table"
      >
        <template v-slot:header="{ props }">
          <tr>
            <th
                v-for="header in props.headers"
                :key="header.key"
                class="font-weight-bold text-uppercase"
            >
              {{ header.title }}
            </th>
          </tr>
        </template>
        <template v-slot:item.create_date="{ item }">
          {{ formatDate(item.create_date) }}
        </template>
        <template v-slot:item.actions="{ item }">
          <v-icon small @click="previewCampaign(item)" class="mr-3">mdi-eye</v-icon>
          <v-icon small @click="deleteCampaign(item)">mdi-delete</v-icon>
        </template>
      </v-data-table>
    </v-card>
  </v-container>

  <!-- Campaign Preview Dialog -->
  <v-dialog v-model="dialog" max-width="1300px">
    <v-card class="pa-4">
      <v-container class="py-8 px-16 d-flex flex-row" fluid v-if="campaign">
        <div class="ca_detail w-50">
          <div class="d-flex justify-space-between">
            <p class="mr-2 text-grey-darken-1 font-weight-bold text-body-1">{{ campaign.location }}</p>
          </div>
          <h2 class="font-weight-bold mt-5">{{ campaign.campaign_title }}</h2>
          <h1 class="font-weight-bold mt-5">{{ campaign.prize }}</h1>
          <div class="d-flex justify-space-between rounded-pill mt-5">
            <div class="d-flex flex-row">
              <div v-for="icon in platformIcons" :key="icon" class="sns rounded-circle py-1 mr-2" :class="iconClass(icon)">
                <v-icon v-if="icon !== 'tiktok-svg'" class="mx-1 mb-1">{{ icon }}</v-icon>
                <TikTokIcon v-else-if="icon === 'tiktok-svg'" class="mx-2 my-1" />
              </div>
            </div>
            <p class="mr-3 text-blue font-weight-medium">{{ campaign.number_of_application }} • {{ formatDate(campaign.create_date) }}</p>
          </div>
          <h3 class="text-grey-darken-1 font-weight-bold mt-5">Ngành: {{ campaign.industry }}</h3>
          <div class="mt-5">
            <h2>Mốc thời gian</h2>
            <div v-for="milestone in milestones" :key="milestone.id">
              <div class="d-flex justify-space-between border-thin rounded-lg pa-6 my-5">
                <h3 class="pa-2">{{ milestone.milestone_title }}</h3>
                <div class="d-flex flex-row">
                  <p class="pa-2 text-grey-darken-1">{{ formatDate(milestone.milestone_start_date) }}</p>
                  <v-icon class="ma-2">mdi-arrow-right</v-icon>
                  <p class="pa-2 text-grey-darken-1">{{ formatDate(milestone.milestone_end_date) }}</p>
                </div>
              </div>
            </div>
          </div>
          <div class="mt-5">
            <h2>Mô tả chiến dịch</h2>
            <div>
              <div class="d-flex flex-column border-thin rounded-lg pa-6 my-5">
                <p class="pa-2 text-grey-darken-1">{{ campaign.description }}</p>
              </div>
            </div>
          </div>
        </div>
        <div class="w-50 d-flex justify-center align-center ml-12">
          <v-img aspect-ratio="4/3" rounded cover src="https://cdn.vuetifyjs.com/images/parallax/material.jpg"></v-img>
        </div>
      </v-container>
      <v-card-actions>
        <v-spacer></v-spacer>
        <v-btn type="submit" class="text-none text-body-2 font-weight-medium px-5 py-3 mr-2" size="large" color="#b03f51" variant="elevated" @click="dialog = false">Đóng</v-btn>
      </v-card-actions>
    </v-card>
  </v-dialog>

  <Footer />
</template>

<script>
import AdminHeader from "@/components/icons/AdminHeader.vue";
import Footer from "@/components/Footer.vue";
import axios from "axios";
import { ref, onMounted, computed } from "vue";
import TikTokIcon from "@/components/icons/TikTokIcon.vue";

export default {
  name: "CampaignManagement",
  components: {
    TikTokIcon,
    AdminHeader,
    Footer,
  },
  setup() {
    const searchQuery = ref("");
    const campaigns = ref([]);
    const headers = ref([
      { title: 'ID Chiến dịch', key: 'campaign_id', align: 'start', sortable: true },
      { title: 'Tiêu đề', key: 'campaign_title', align: 'start', sortable: true },
      { title: 'Ngày tạo', key: 'create_date', align: 'start', sortable: true },
      { title: 'Địa đỉểm', key: 'location', align: 'start', sortable: true },
      { title: 'Hành động', key: 'actions', align: 'center', sortable: false },
    ]);
    const dialog = ref(false);
    const selectedCampaignId = ref(null);
    const campaign = ref(null);
    const milestones = ref([]);

    const fetchCampaigns = async () => {
      try {
        const response = await axios.get("http://localhost:3000/api/campaigns");
        campaigns.value = response.data;
      } catch (error) {
        console.error("Error fetching campaigns:", error);
      }
    };

    const fetchCampaignDetails = async (campaignId) => {
      try {
        const response = await axios.get(`${import.meta.env.VITE_API_URL}/api/campaigns/${campaignId}`);
        campaign.value = response.data;
      } catch (error) {
        console.error("Error fetching campaign details:", error);
      }
    };

    const fetchMilestones = async (campaignId) => {
      try {
        const response = await axios.get(`${import.meta.env.VITE_API_URL}/api/milestones`, {
          params: { campaign_id: campaignId },
        });
        milestones.value = response.data;
      } catch (error) {
        console.error("Error fetching milestones:", error);
      }
    };

    const formatDate = (dateString) => {
      const date = new Date(dateString);
      const day = String(date.getDate()).padStart(2, '0');
      const month = String(date.getMonth() + 1).padStart(2, '0');
      const year = date.getFullYear();
      return `${day}/${month}/${year}`;
    };

    const previewCampaign = (campaign) => {
      selectedCampaignId.value = campaign.campaign_id;
      fetchCampaignDetails(campaign.campaign_id);
      fetchMilestones(campaign.campaign_id);
      dialog.value = true;
    };

    const deleteCampaign = async (campaign) => {
      try {
        await axios.delete(`${import.meta.env.VITE_API_URL}/api/delete_campaigns/${campaign.campaign_id}`);
        campaigns.value = campaigns.value.filter(c => c.campaign_id !== campaign.campaign_id);
        console.log("Campaign deleted:", campaign);
      } catch (error) {
        console.error("Error deleting campaign:", error);
      }
    };

    const filteredCampaigns = computed(() => {
      return campaigns.value.filter(campaign => {
        return (
            campaign.campaign_title.toLowerCase().includes(searchQuery.value.toLowerCase()) ||
            campaign.location.toLowerCase().includes(searchQuery.value.toLowerCase())
        );
      });
    });

    onMounted(() => {
      fetchCampaigns();
    });

    return {
      searchQuery,
      campaigns,
      headers,
      fetchCampaigns,
      formatDate,
      previewCampaign,
      deleteCampaign,
      filteredCampaigns,
      dialog,
      selectedCampaignId,
      campaign,
      milestones,
    };
  },
};
</script>

<style scoped>
.d-flex {
  display: flex;
}
.justify-center {
  justify-content: center;
}
.align-center {
  align-items: center;
}
.campaign-table :deep(th) {
  font-weight: bold !important;
}
</style>