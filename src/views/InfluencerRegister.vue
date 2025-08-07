<script setup>
import { ref } from 'vue';
import { useRouter } from 'vue-router';
import axios from 'axios';

const router = useRouter();

const form = ref({
  influencerName: '',
  nickName: '',
  email: '',
  phone: '',
  password: '',
  confirmPassword: '',
  termsAccepted: false,
});

const errors = ref({
  influencerName: '',
  nickName: '',
  email: '',
  phone: '',
  password: '',
  confirmPassword: '',
  termsAccepted: '',
});



const validateForm = async () => {
  let isValid = true;
  Object.keys(errors.value).forEach(key => errors.value[key] = '');

  if (!form.value.influencerName) {
    errors.value.influencerName = 'Vui lòng điền tên influencer.';
    isValid = false;
  }

  if (!form.value.nickName) {
    errors.value.nickName = 'Vui lòng điền nickname.';
    isValid = false;
  }

  if (!form.value.email || !/^[\w-.]+@([\w-]+\.)+[\w-]{2,4}$/.test(form.value.email)) {
    errors.value.email = 'Vui lòng nhập email hợp lệ';
    isValid = false;
  } else {
    // Check if email is unique
    try {
      const response = await axios.post(`${import.meta.env.VITE_API_URL}/api/checkEmail`, { email: form.value.email });
      if (response.data.error) {
        errors.value.email = response.data.error;
        isValid = false;
      }
    } catch (error) {
      errors.value.email = error.response?.data?.error || 'Error checking email';
      isValid = false;
    }
  }

  if (!form.value.phone || !/^\d{10,11}$/.test(form.value.phone)) {
    errors.value.phone = 'Số điện thoại phải gồm 10-11 chữ số';
    isValid = false;
  } else {
    // Check if phone number is unique
    try {
      const response = await axios.post(`${import.meta.env.VITE_API_URL}/api/checkPhone`, { phone: form.value.phone });
      if (response.data.error) {
        errors.value.phone = response.data.error;
        isValid = false;
      }
    } catch (error) {
      errors.value.phone = error.response?.data?.error || 'Error checking phone number';
      isValid = false;
    }
  }

  if (!form.value.password || form.value.password.length < 6) {
    errors.value.password = 'Mật khẩu phải có ít nhất 6 ký tự.';
    isValid = false;
  }

  if (form.value.password !== form.value.confirmPassword) {
    errors.value.confirmPassword = 'Mật khẩu nhập lại không khớp.';
    isValid = false;
  }

  if (!form.value.termsAccepted) {
    errors.value.termsAccepted = '* Bạn phải đồng ý với các điều khoản.';
    isValid = false;
  }

  return isValid;
};


const handleSubmit = async () => {
  if (await validateForm()) {
    try {
      const response = await axios.post(`${import.meta.env.VITE_API_URL}/api/register/influencer`, form.value, {
        withCredentials: true,
      });
      console.log(response.data); 
      router.push({ name: 'profile-creation-kol' });  // Redirect to next step
    } catch (error) {
      console.error('Error registering influencer:', error);
      if (error.response && error.response.data && error.response.data.error) {
        errors.value.general = error.response.data.error;
      }
    }
  }
};
</script>

<template>
    <div class="register-page d-flex align-center justify-center h-screen">
        <v-card class="card-container px-12 py-10" elevation="8" max-width="800" width="100%" rounded="lg" color="white">
        <!-- Header -->
            <div class="header">
                <p class="logo text-h4 mb-6 font-weight-medium">Kollab</p>
                <p class="sub text-h5 mt-1 mb-8 font-weight-medium">Đăng kí tài khoản</p>
            </div>

        <!-- Form -->
            <form class="form-content" @submit.prevent="handleSubmit">
                <div class="input-container">
                    <p class="text-medium-emphasis" color="#414651">Họ và tên</p>
                    <v-text-field
                        class="mt-2 text-subtitle-1"
                        density="comfortable"
                        v-model="form.influencerName"
                        variant="outlined"
                        placeholder="Điền họ và tên"
                        :error-messages="errors.influencerName"
                    ></v-text-field>
                </div>

                <div class="input-container">
                    <p class="text-medium-emphasis" color="#414651">Nickname</p>
                    <v-text-field
                        class="mt-2 text-subtitle-1"
                        density="comfortable"
                        v-model="form.nickName"
                        variant="outlined"
                        placeholder="Điền nickname "
                        :error-messages="errors.nickName"
                    ></v-text-field>
                </div>

                <div class="input-container">
                    <p class="text-medium-emphasis" color="#414651">Mật khẩu</p>
                    <v-text-field
                        class="mt-2 text-subtitle-1"
                        density="comfortable"
                        type="password"
                        v-model="form.password"
                        variant="outlined"
                        placeholder="Điền mật khẩu "
                        :error-messages="errors.password"
                        @click:append-inner="visible = !visible"
                    ></v-text-field>
                </div>

                <div class="input-container">
                    <p class="text-medium-emphasis" color="#414651">Nhập lại mật khẩu</p>
                    <v-text-field
                        class="mt-2 text-subtitle-1"
                        density="comfortable"
                        type="password"
                        v-model="form.confirmPassword"
                        variant="outlined"
                        placeholder="Điền lại mật khẩu "
                        :error-messages="errors.confirmPassword"
                        @click:append-inner="visible = !visible"
                    ></v-text-field>
                </div>

                <div class="input-container">
                    <p class="text-medium-emphasis" color="#414651">Địa chỉ email</p>
                    <v-text-field
                        class="mt-2 text-subtitle-1"
                        density="comfortable"
                        type="email"
                        v-model="form.email"
                        variant="outlined"
                        placeholder="Điền email "
                        :error="!!errors.email"
                        :error-messages="errors.email"
                    ></v-text-field>
                </div>

                <div class="input-container">
                    <p class="text-medium-emphasis" color="#414651">Số điện thoại</p>
                    <v-text-field
                        class="mt-2 text-subtitle-1"
                        density="comfortable"
                        type="tel"
                        v-model="form.phone"
                        variant="outlined"
                        placeholder="Điền số điện thoại "
                        :error="!!errors.phone"
                        :error-messages="errors.phone"
                    ></v-text-field>
                </div>

                <!-- Centered Terms and Conditions -->
                <div class="d-flex flex-column align-center full-width">
                    <label>
                        <input type="checkbox" v-model="form.termsAccepted" />
                        Tôi đồng ý với các <a href="#">điều khoản</a>&nbsp;
                        <span class="error">{{ errors.termsAccepted }}</span>
                    </label>
                    
                    <v-btn type="submit" class="text-none mb-2 mt-6 pa-7 px-10" width="20%" color="#3F63B5" size="large" variant="elevated" block>Xác nhận</v-btn>

                </div>
            </form>
        </v-card>
    </div>
</template>

<style scoped>
@import url('https://fonts.googleapis.com/css2?family=Oleo+Script&display=swap');

/* Page container to center content */
.register-page {
  font-family: 'Inter';
  background-color: #DADEDF;
}
.logo {
    font-family: 'Oleo Script', cursive;
}
.sub {
    color: #535862;
    font-family: 'Inter';
}

/* Form content in two-column grid layout */
.form-content {
  display: grid;
  grid-template-columns: 1fr 1fr;
  gap: 16px;
}

/* Input field styling */
.input-container {
  display: flex;
  flex-direction: column;
}

.input-container p {
    font-size: 14px;
    font-weight: 500;
}
/* Error message styling */
.error {
    color: #B00020;
    font-size: 14px;
    margin-top: 4px;
}

/* Full-width elements */
.full-width {
  grid-column: span 2;
}

</style>