<script setup>
import { ref } from 'vue';
import { useRouter } from 'vue-router';
import axios from 'axios';
import { useToast } from 'vue-toastification';

const router = useRouter(); // Initialize the router
const toast = useToast();
const visible = ref(false); // Toggle visibility for password field

// Form model
const form = ref({
  email: '',
  password: '',
});

// Error state for validation
const errors = ref({
  email: '',
  password: '',
  general: ''
});

function validateForm() {
  let isValid = true;

  // Clear previous errors
  errors.value.email = '';
  errors.value.password = '';
  errors.value.general = '';

  if (!form.value.email || !/^[\w-.]+@([\w-]+\.)+[\w-]{2,4}$/.test(form.value.email)) {
    errors.value.email = 'Vui lòng nhập email hợp lệ.';
    isValid = false;
  }

  if (!form.value.password || form.value.password.length < 6) {
    errors.value.password = 'Mật khẩu phải có ít nhất 6 ký tự.';
    isValid = false;
  }

  return isValid;
}

// Handle form submission
async function handleSubmit() {
  if (!validateForm()) {
    return;
  }

  try {
    const response = await axios.post(`${import.meta.env.VITE_API_URL}/api/login`, form.value, {
      withCredentials: true,
    });
    console.log('Login successful:', response.data);
    toast.success('Đăng nhập thành công.');
    // Redirect based on account type
    const user = response.data;
    if (user.accountType === 'business') {
      router.push('/business-dashboard');
    } else if (user.accountType === 'influencer') {
      router.push('/influencer-dashboard');
    }
  } catch (error) {
    toast.error('Đăng nhập thất bại. Vui lòng thử lại.');
    console.error('Error logging in:', error.response.data);
    errors.value.general = error.response.data.message || 'Đăng nhập thất bại. Vui lòng thử lại.';
  }
}
</script>

<template>
  <div class="login-container d-flex align-center justify-center h-screen">
    <v-sheet class="d-flex flex-column text-align-start w-33 h-50 mr-10 mb-15" color="#DADEDF">
      <p class="logo text-h2 mb-6">Kollab</p>
      <p class="text-h4">Kết nối doanh nghiệp với nhà sáng tạo nội dung trong nháy mắt</p>
    </v-sheet>
    <v-card class="card-container px-10 py-8" elevation="8" width="100%" max-width="540" rounded="lg" color="white">
      <h2 class="mt-4 text-center">Đăng nhập</h2>
      <form @submit.prevent="handleSubmit">
        <div class="txt-input mt-6">
          <p class="text-medium-emphasis mt-4" color="#414651">Tài khoản Email</p>
          <v-text-field
            v-model="form.email"
            class="mt-2 text-subtitle-1"
            density="comfortable"
            placeholder="Điền tài khoản Email"
            variant="outlined"
            :error-messages="errors.email"
          ></v-text-field>
        </div>

        <div class="txt-input mt-3">
          <p class="text-medium-emphasis">Mật khẩu</p>
          <v-text-field
            v-model="form.password"
            class="mt-2 text-subtitle-1"
            :type="visible ? 'text' : 'password'"
            density="comfortable"
            placeholder="Điền mật khẩu"
            variant="outlined"
            @click:append-inner="visible = !visible"
            :error-messages="errors.password"
          ></v-text-field>
        </div>

        <!-- General error message -->
        <div v-if="errors.general" class="error-message mt-2 text-red">
          {{ errors.general }}
        </div>

        <!-- Forgot Password Link -->
        <div class="forgot-password mt-2 text-right">
          <a class="text-subtitle-2 text-decoration-none font-weight-medium" href="#"
             rel="noopener noreferrer" target="_blank">
            Quên mật khẩu?
          </a>
        </div>

        <!-- Login Button -->
        <v-btn type="submit" class="text-none mb-2 mt-6 pa-7" color="#3F63B5" size="large" variant="elevated" block>Đăng
          nhập
        </v-btn>
      </form>

      <!-- Register Link -->
      <v-card-text class="text-center">
        <span>Chưa có tài khoản?</span>
        <router-link class="text-decoration-none font-weight-medium" to="/register">
          Đăng kí ngay<v-icon icon="mdi-chevron-right"></v-icon>
        </router-link>
      </v-card-text>
    </v-card>
  </div>
</template>

<style scoped>
@import url("https://fonts.googleapis.com/css2?family=Inter:ital,opsz,wght@0,14..32,100..900;1,14..32,100..900&family=Oleo+Script:wght@400;700&display=swap");

/* Center the card on the page */
.login-container {
  background-color: #DADEDF;
  font-family: 'Inter';
}

h2 {
  font-weight: 600;
}

.tc {
  color: #535862;
}

.txt-input p {
  font-family: 'Inter';
  color: #414651;
  font-weight: 500;
  font-size: 14px;
}

/* Logo styling */
.logo {
  font-family: 'Oleo Script', cursive;
}

.forgot-password a {
  font-family: 'Inter';
}

.text-center span {
  color: #535862;
}

.v-card-text a,
.forgot-password a {
  color: #3F63B5;
}

.error-message {
  color: red;
  font-size: 14px;
}
</style>