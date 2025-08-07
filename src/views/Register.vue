<script setup>
import { useRouter } from 'vue-router';

const router = useRouter();

function handleBusinessClick() {
  router.push({ name: 'business-register' });
}

function handleCreatorClick() {
  router.push({ name: 'influencer-register' });
}
</script>

<template>
    <div class="register-container d-flex align-center justify-center h-screen">
        <v-sheet class="d-flex flex-column text-align-start w-33 h-50 mr-10 mb-4" color="#DADEDF">
            <p class="logo text-h2 mt-4 mb-6">Kollab</p>
            <p class="text-h4">Kết nối doanh nghiệp với nhà sáng tạo nội dung trong nháy mắt</p>
        </v-sheet>
        <v-card class="card-container px-10 py-10 mb-12" elevation="8" width="100%" height="100%" max-height="400" max-width="540" rounded="lg" color="white">
            <h2 class="text-center">Đăng kí</h2>

            <h4 class="mt-6 text-center font-weight-medium">Bạn là ai ?</h4>

            <v-btn type="submit" class="text-none mb-8 mt-12 pa-8" size="large" color="#3F63B5" variant="elevated" block @click="handleBusinessClick">
                Tôi là doanh nghiệp
            </v-btn>

            <v-btn type="submit" class="text-none pa-8" size="large" color="#2C928E" block @click="handleCreatorClick">
                Tôi là nhà sáng tạo nội dung
            </v-btn>
        </v-card>
    </div>
</template>

<style scoped>
@import url('https://fonts.googleapis.com/css2?family=Oleo+Script&display=swap');

.register-container {
    background-color: #DADEDF;
    font-family: 'Inter';
}

.logo {
    font-family: 'Oleo Script', cursive;
}

.v-card h4 {
    color: #414651;
    font-size: 20px;
}
</style>