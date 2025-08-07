<template>
  <AdminHeader />
  <v-container class="py-8 px-16" fluid>
    <h1 class="text-h5 font-weight-bold ml-4 mb-5">Quản lý người dùng</h1>

    <!-- Search Bar and Add User Section -->
    <v-row class="mb-4 ml-4">
      <v-col cols="12" md="10">
        <v-text-field
            v-model="searchQuery"
            label="Tìm kiếm người dùng"
            prepend-icon="mdi-magnify"
            clearable
        ></v-text-field>
      </v-col>
      <v-col cols="12" md="2">
        <v-btn color="primary" @click="dialog = true" large>
          <v-icon left>mdi-plus</v-icon>
          Thêm người dùng
        </v-btn>
      </v-col>
    </v-row>

    <!-- Tabs for Influencer and Business Accounts -->
    <v-tabs v-model="activeTab" background-color="primary" dark class="mb-3">
      <v-tab>Người sáng tạo nội dung</v-tab>
      <v-tab>Doanh Nghiệp</v-tab>
    </v-tabs>

    <v-tabs-items v-model="activeTab">
      <!-- Influencer Accounts Tab -->
      <v-tab-item>
        <v-card flat v-if="activeTab === 0">
          <v-card-title class="mb-5 mt-5">Danh sách tài khoản</v-card-title>
          <v-data-table
              :headers="influencerHeaders"
              :items="filteredInfluencers"
              class="elevation-1 ml-4 user-table"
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
            <template v-slot:item.actions="{ item }">
              <v-icon small @click="editUser(item)" class="mr-3">mdi-pencil</v-icon>
              <v-icon small @click="deleteUser(item, 'influencer')">mdi-delete</v-icon>
            </template>
          </v-data-table>
        </v-card>
      </v-tab-item>

      <!-- Business Accounts Tab -->
      <v-tab-item>
        <v-card flat v-if="activeTab === 1">
          <v-card-title class="mb-5 mt-5">Danh sách tài khoản</v-card-title>
          <v-data-table
              :headers="businessHeaders"
              :items="filteredBusinesses"
              class="elevation-1 ml-4 user-table"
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
            <template v-slot:item.actions="{ item }">
              <v-icon small @click="editUser(item)" class="mr-3">mdi-pencil</v-icon>
              <v-icon small @click="deleteUser(item, 'business')">mdi-delete</v-icon>
            </template>
          </v-data-table>
        </v-card>
      </v-tab-item>
    </v-tabs-items>
  </v-container>

  <!-- Add User Dialog -->
  <v-dialog v-model="dialog" max-width="800px">
    <v-card class="popup-card pa-6">
      <v-card-title class="d-flex justify-center pa-0">
        <span class="headline text-h5 pa-0 text-center">Thêm người dùng</span>
      </v-card-title>
      <v-card-text class="px-4 pt-4 py-0">
        <v-container class="task-creation-container pa-0">
          <v-form>
            <v-tabs v-model="dialogTab" background-color="primary" dark class="mb-5">
              <v-tab>Influencer Account</v-tab>
              <v-tab>Business Account</v-tab>
            </v-tabs>
            <v-tabs-items v-model="dialogTab">
              <v-tab-item>
                <div v-if="dialogTab === 0">
                  <p>Tên</p>
                  <v-text-field class="mt-2 mb-4" single-line hide-details="true" variant="outlined" v-model="newUser.name" label="" required></v-text-field>
                  <p>Nick Name</p>
                  <v-text-field class="mt-2 mb-4" single-line hide-details="true" variant="outlined" v-model="newUser.nick_name" label="" required></v-text-field>
                  <p>Email</p>
                  <v-text-field class="mt-2 mb-4" single-line hide-details="true" variant="outlined" v-model="newUser.email" label="" required></v-text-field>
                  <p>Mật Khẩu</p>
                  <v-text-field class="mt-2 mb-4" single-line hide-details="true" variant="outlined" v-model="newUser.password" label="" type="password" required></v-text-field>
                  <p>Số điện thoại</p>
                  <v-text-field class="mt-2 mb-4" single-line hide-details="true" variant="outlined" v-model="newUser.phone_number" label="" required></v-text-field>
                </div>
              </v-tab-item>
              <v-tab-item>
                <div v-if="dialogTab === 1">
                  <p>Tên doanh nghiệp</p>
                  <v-text-field class="mt-2 mb-4" single-line hide-details="true" variant="outlined" v-model="newUser.business_name" label="" required></v-text-field>
                  <p>Email</p>
                  <v-text-field class="mt-2 mb-4" single-line hide-details="true" variant="outlined" v-model="newUser.email" label="" required></v-text-field>
                  <p>Mật Khẩu</p>
                  <v-text-field class="mt-2 mb-4" single-line hide-details="true" variant="outlined" v-model="newUser.password" label="" type="password" required></v-text-field>
                  <p>Số điện thoại</p>
                  <v-text-field class="mt-2 mb-4" single-line hide-details="true" variant="outlined" v-model="newUser.phone_number" label="" required></v-text-field>
                </div>
              </v-tab-item>
            </v-tabs-items>
          </v-form>
        </v-container>
      </v-card-text>
      <v-card-actions class="py-0 px-4">
        <v-spacer></v-spacer>
        <v-btn type="submit" class="text-none text-body-2 font-weight-medium px-5 py-3 mr-2" size="large" color="#b03f51" variant="elevated" @click="dialog = false">Huỷ</v-btn>
        <v-btn type="submit" class="text-none text-body-2 font-weight-medium px-5 py-3" size="large" color="#3F63B5" variant="elevated" @click="handleSubmit">Thêm người dùng</v-btn>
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

export default {
  name: "UserManagement",
  components: {
    AdminHeader,
    Footer,
  },
  setup() {
    const searchQuery = ref("");
    const activeTab = ref(0);
    const dialogTab = ref(0);
    const influencers = ref([]);
    const businesses = ref([]);
    const dialog = ref(false);
    const newUser = ref({
      name: '',
      nick_name: '',
      email: '',
      password: '',
      phone_number: '',
      business_name: ''
    });

    const influencerHeaders = ref([
      { title: "Tên người dùng", key: "name", align: 'start', sortable: true },
      { title: "Nick Name", key: "nick_name", align: 'start', sortable: true },
      { title: "Email", key: "email", align: 'start', sortable: true },
      { title: "Hành động", key: "actions", align: 'center', sortable: false },
    ]);

    const businessHeaders = ref([
      { title: "Tên doanh nghiệp", key: "business_name", align: 'start', sortable: true },
      { title: "Email", key: "email", align: 'start', sortable: true },
      { title: "Hành động", key: "actions", align: 'center', sortable: false },
    ]);

    // Rest of the setup function remains the same
    const validateForm = () => {
      let isValid = true;
      if (dialogTab.value === 0) {
        if (!newUser.value.name) {
          isValid = false;
        }
        if (!newUser.value.nick_name) {
          isValid = false;
        }
      } else {
        if (!newUser.value.business_name) {
          isValid = false;
        }
      }
      if (!newUser.value.email || !/^[\w-.]+@([\w-]+\.)+[\w-]{2,4}$/.test(newUser.value.email)) {
        isValid = false;
      }
      if (!newUser.value.phone_number || !/^\d{10,11}$/.test(newUser.value.phone_number)) {
        isValid = false;
      }
      if (!newUser.value.password || newUser.value.password.length < 6) {
        isValid = false;
      }
      return isValid;
    };

    const handleSubmit = async () => {
      if (validateForm()) {
        try {
          if (dialogTab.value === 0) {
            // Add influencer
            await axios.post(`${import.meta.env.VITE_API_URL}/api/register/influencer`, {
              influencerName: newUser.value.name,
              nickName: newUser.value.nick_name,
              email: newUser.value.email,
              phone: newUser.value.phone_number,
              password: newUser.value.password,
            });
            fetchInfluencers();
          } else {
            // Add business
            await axios.post(`${import.meta.env.VITE_API_URL}/api/register/business`, {
              businessName: newUser.value.business_name,
              email: newUser.value.email,
              phone: newUser.value.phone_number,
              password: newUser.value.password,
            });
            fetchBusinesses();
          }
          dialog.value = false;
        } catch (error) {
          console.error("Error adding user:", error);
        }
      }
    };

    const editUser = (user) => {
      console.log("Editing user:", user);
    };

    const deleteUser = async (user, userType) => {
      try {
        const endpoint = userType === 'influencer' ? 'influencers' : 'businesses';
        await axios.delete(`${import.meta.env.VITE_API_URL}/api/${endpoint}/${user.id}`);
        if (userType === 'influencer') {
          influencers.value = influencers.value.filter(influencer => influencer.influencer_id !== user.id);
        } else {
          businesses.value = businesses.value.filter(business => business.business_id !== user.id);
        }
        console.log("User deleted:", user);
      } catch (error) {
        console.error("Error deleting user:", error);
      }
    };

    const fetchInfluencers = async () => {
      try {
        const response = await axios.get(`${import.meta.env.VITE_API_URL}/api/influencers`);
        influencers.value = response.data;
      } catch (error) {
        console.error("Error fetching influencers:", error);
      }
    };

    const fetchBusinesses = async () => {
      try {
        const response = await axios.get("http://localhost:3000/api/businesses");
        businesses.value = response.data;
      } catch (error) {
        console.error("Error fetching businesses:", error);
      }
    };

    const filteredInfluencers = computed(() => {
      return influencers.value.filter(influencer => {
        return (
            influencer.name.toLowerCase().includes(searchQuery.value.toLowerCase()) ||
            influencer.nick_name.toLowerCase().includes(searchQuery.value.toLowerCase()) ||
            influencer.email.toLowerCase().includes(searchQuery.value.toLowerCase())
        );
      });
    });

    const filteredBusinesses = computed(() => {
      return businesses.value.filter(business => {
        return (
            business.business_name.toLowerCase().includes(searchQuery.value.toLowerCase()) ||
            business.email.toLowerCase().includes(searchQuery.value.toLowerCase())
        );
      });
    });

    onMounted(() => {
      fetchInfluencers();
      fetchBusinesses();
    });

    return {
      searchQuery,
      activeTab,
      dialogTab,
      influencers,
      businesses,
      influencerHeaders,
      businessHeaders,
      dialog,
      newUser,
      handleSubmit,
      editUser,
      deleteUser,
      fetchInfluencers,
      fetchBusinesses,
      filteredInfluencers,
      filteredBusinesses,
    };
  },
};
</script>

<style scoped>
.user-table :deep(th) {
  font-weight: bold !important;
}
</style>