<script setup>
import { ref, onMounted } from 'vue';
import { useRouter, useRoute } from 'vue-router';
import axios from 'axios';
import { useToast } from 'vue-toastification';

const router = useRouter(); // Initialize the router
const route = useRoute(); // Get the current route
const toast = useToast();
const userName = ref('');
const email = ref('');
const influencerImages = ref(null);

// Function to check if the current route matches the button's path
function isActive(path) {
  return route.path === path ? 'active-link' : '';
}

// Logout function
async function logout() {
  try {
    const response = await axios.post(`${import.meta.env.VITE_API_URL}/api/logout`, {}, {
      withCredentials: true,
    });
    console.log('Logout successful:', response.data);
    toast.info('Đăng xuất thành công.');
    router.push('/login'); // Redirect to the login page after logout
  } catch (error) {
    console.error('Error logging out:', error.response?.data);
    toast.error('Đăng xuất thất bại. Vui lòng thử lại.');
  }
}

onMounted(async () => {
  try {
    const response = await axios.get(`${import.meta.env.VITE_API_URL}/api/user-info`, {
      withCredentials: true,
    });
    const user = response.data.user;
    userName.value = user.name;
    email.value = user.email;
    const imageResponse = await axios.get(`${import.meta.env.VITE_API_URL}/api/getInfluencerImages/${user.id}`, {
      withCredentials: true,
    });
    influencerImages.value = imageResponse.data;
    console.log(influencerImages.value);
  } catch (error) {
    console.error('Error fetching user info:', error.response?.data?.error);
  }
});
</script>

<template>
  <v-toolbar class="px-16 d-flex py-3" :elevation="0" color="white">
    <v-toolbar-title class="pa-0 ma-0 d-flex align-center cursor-pointer" @click="router.push('/influencer-dashboard')">Kollab</v-toolbar-title>
    <v-toolbar-items class="w-33 d-flex align-center justify-space-between mr-16 pr-16">
      <v-btn class="text-grey-darken-1 text-none text-subtitle-1 pa-0 w-33" prepend-icon="mdi-home-variant-outline" href="/influencer-dashboard">
        <span :class="isActive('/influencer-dashboard')">Trang chủ</span>
      </v-btn>
      <v-btn class="text-grey-darken-1 text-none text-subtitle-1 pa-0 w-66" prepend-icon="mdi-playlist-plus" href="/influencer-savelist">
        <span :class="isActive('/influencer-savelist')">Danh sách đã lưu</span>
      </v-btn>
    </v-toolbar-items>
    <v-toolbar-items class="d-flex justify-end w-50">
      <div class="d-flex align-center justify-space-between">
        <v-btn :class="isActive('/campaign-search')" class="text-grey-darken-1 mx-2" icon="mdi-magnify" @click="toggleSearchBar" href="/campaign-search"></v-btn>
        <v-avatar class="ml-4 cursor-pointer" id="menu-activator" size="26">
          <v-img v-if="influencerImages" :src="influencerImages.avatarUrl" alt="Avatar" class="rounded-circle"></v-img>
        </v-avatar>
        <v-menu class="ms-6" activator="#menu-activator">
          <v-list class="mt-3 w-100">
            <v-list-item>
              <div class="info d-flex flex-row">
                <v-avatar id="menu-activator">
                  <v-img v-if="influencerImages" :src="influencerImages.avatarUrl" alt="Avatar" class="rounded-circle"></v-img>
                </v-avatar>
                <div class="d-flex flex-column ms-4">
                  <h4 class="text-grey-darken-1">{{ userName }}</h4>
                  <p class="text-caption text-grey-darken-1">{{ email }}</p>
                </div>
              </div>
            </v-list-item>
            <v-list-item>
              <a class="text-decoration-none text-body-2 text-grey-darken-1 py-2 d-flex flex-row" href='/my-profile'>Trang cá nhân</a>
			</v-list-item>
			<v-list-item>
				<a class="text-decoration-none text-body-2 text-grey-darken-1 py-2 d-flex flex-row" href="/influencer-dashboard">Trang chủ</a>
			</v-list-item>
			<v-list-item>
				<a class="text-decoration-none text-body-2 text-grey-darken-1 py-2 d-flex flex-row" href="/influencer-savelist">Danh sách đã lưu</a>
			</v-list-item>
			<v-list-item>
				<a class="text-decoration-none text-body-2 text-grey-darken-1 py-2 d-flex flex-row cursor-pointer" @click.prevent="logout">Đăng xuất</a>
			</v-list-item>
          </v-list>
        </v-menu>
      </div>
    </v-toolbar-items>
  </v-toolbar>
</template>

<style scoped>
@import url("https://fonts.googleapis.com/css2?family=Inter:ital,opsz,wght@0,14..32,100..900;1,14..32,100..900&family=Oleo+Script:wght@400;700&display=swap");

.v-toolbar-title {
  font-family: 'Oleo Script';
  font-size: 30px;
}

.v-toolbar-items .v-btn,
.v-menu a {
  font-family: 'Inter';
  font-weight: 600;
}

.v-list-item p {
  font-family: 'Inter';
}

/* Base styles for links */
.v-btn span {
  position: relative;
  text-decoration: none;
  color: inherit; 
}

/* Active link underline (stays static) */
.active-link::after {
  content: '';
  position: absolute;
  bottom: -6px; 
  left: 0;
  width: 100%;
  height: 3px; /* Underline thickness */
  background-color: currentColor; 
  transform: scaleX(1); /* Static underline for active link */
  transform-origin: left;
}

/* Hover effect for non-active links */
.v-btn span::after {
  content: '';
  position: absolute;
  bottom: -6px;
  left: 0;
  width: 100%;
  height: 3px;
  background-color: currentColor;
  transform: scaleX(0); 
  transform-origin: right; 
  transition: transform 0.3s ease; 
}

/* Show underline on hover (non-active links only) */
.v-btn:hover span::after {
  transform: scaleX(1); /* Animate to full width on hover */
  transform-origin: left; 
}

/* Ensure active link does not animate on hover */
.v-btn span.active-link::after {
  transform: scaleX(1); /* Always visible for active links */
  transition: none; 
}

/* Ensure underline appears for search icon when active or hovered */
.v-btn.active-link::before {
  content: '';
  position: absolute;
  bottom: -5px; /* Adjust for larger margin */
  left: 0;
  width: 100%;
  height: 3px;
  background-color: currentColor;
  transform: scaleX(1);
  transition: none;
}

</style>