<script setup>
import { ref } from 'vue';
import { useRouter } from 'vue-router';
import axios from 'axios';

const router = useRouter(); // Initialize the router

const visible = ref(false); // Toggle visibility for password field

// Logout function
async function logout() {
  try {
    const response = await axios.post('http://localhost:3000/api/logout', {}, {
      withCredentials: true,
    });
    console.log('Logout successful:', response.data);
    router.push('/login'); // Redirect to the login page after logout
  } catch (error) {
    console.error('Error logging out:', error.response.data);
  }
}
</script>

<template>
  <v-toolbar class="px-16 d-flex py-3" :elevation="0" color="white">
    <v-toolbar-title class="pa-0 ma-4 d-flex align-center">Kollab</v-toolbar-title>
    <v-toolbar-items class="w-33 d-flex align-center justify-space-between mr-14">
      <v-btn class="text-grey-darken-1 text-none text-subtitle-1 pa-0 " prepend-icon="mdi-home-variant-outline" href="/admin-user">Quản Lý Người Dùng</v-btn>
      <v-btn class="text-grey-darken-1 text-none text-subtitle-1 pa-0 " prepend-icon="mdi-playlist-plus" href="/admin-content">Quản Lý Nội Dung</v-btn>
    </v-toolbar-items>
    <v-toolbar-items class="d-flex justify-end w-50">
      <div class="d-flex align-center justify-space-between">
        <v-avatar class="ml-4 cursor-pointer" color="#3F63B5" id="menu-activator" size="26"></v-avatar>
        <v-menu class="ms-6" activator="#menu-activator">
          <v-list class="mt-3 w-100">
            <v-list-item>
              <div class="info d-flex flex-row">
                <v-avatar color="#3F63B5" id="menu-activator"></v-avatar>
                <div class="d-flex flex-column ms-4">
                  <h4 class="text-grey-darken-1">Admin</h4>
                </div>
              </div>
            </v-list-item>
            <v-list-item>
              <a class="text-decoration-none text-body-2 text-grey-darken-1 py-2 d-flex flex-row" href="/admin-user">Quản Lý Người Dùng</a>
            </v-list-item>
            <v-list-item>
              <a class="text-decoration-none text-body-2 text-grey-darken-1 py-2 d-flex flex-row" href="/admin-content">Quản Lý Nội Dung</a>
            </v-list-item>
            <v-list-item>
              <a class="text-decoration-none text-body-2 text-grey-darken-1 py-2 d-flex flex-row" @click.prevent="logout">Đăng xuất</a>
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
</style>