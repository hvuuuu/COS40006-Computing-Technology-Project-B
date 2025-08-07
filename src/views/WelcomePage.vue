<template>
  <v-container class="pa-4">
    <!-- Header -->
    <v-row justify="end" align="center" class="mb-16 mt-1">
      <a class="mr-2">BẠN ĐÃ CÓ TÀI KHOẢN?</a>
      <v-btn variant="text" to="/login" class="text-body-2">
        ĐĂNG NHẬP NGAY →
      </v-btn>
    </v-row>

    <!-- Main Content -->
    <v-row class="mb-16">
      <v-col cols="12" md="6" class="d-flex flex-column align-start">
        <h1 class="logo mt-10">Kollab</h1>
        <p class="text-h4 mt-3">Bắt đầu ngay hôm nay và kết nối với những nhà sáng tạo hàng đầu!</p>
        <v-list dense class="mt-4">
          <v-list-item>
            <v-list-item-content>
              <v-list-item-title class="d-flex align-center">
                <v-icon color="primary" class="mr-2">mdi-account-multiple</v-icon>
                Kết nối doanh nghiệp với KOLs nhanh chóng
              </v-list-item-title>
            </v-list-item-content>
          </v-list-item>
          <v-list-item>
            <v-list-item-content> 
              <v-list-item-title class="d-flex align-center">
                <v-icon color="primary" class="mr-2">mdi-lightbulb-on</v-icon>
                Gợi ý hợp tác phù hợp bằng AI
              </v-list-item-title>
            </v-list-item-content>
          </v-list-item>
          <v-list-item>
            <v-list-item-content>
              <v-list-item-title class="d-flex align-center">
                <v-icon color="primary" class="mr-2">mdi-chart-line</v-icon>
                Theo dõi chiến dịch dễ dàng
              </v-list-item-title>
            </v-list-item-content>
          </v-list-item>
        </v-list>
        <v-btn
          color="primary"
          to="/register"
          class="mt-4"
          size="large"
        >
          ĐĂNG KÝ NGAY →
        </v-btn>
      </v-col>

      <v-col cols="12" md="6">
        <v-card flat class="bg-grey-lighten-4 position-relative" height="500">
          <v-img src="./src/assets/welcome1.jpg" height="100%" cover></v-img>
            <div class="text-body-2 font-weight-medium position-absolute logo" style="top: 0; left: 0;">
            @Kollab
            </div>
        </v-card>
      </v-col>
    </v-row>

    <!-- About Section -->
    <v-row class="mt-16">
      <v-col cols="12" md="8">
        <v-row>
          <v-col cols="6">
            <v-card flat class="bg-grey-lighten-4 mb-4" height="200">
              <v-img src="./src/assets/welcome2.jpg" height="100%" cover></v-img>
            </v-card>
          </v-col>
          <v-col cols="6">
            <v-card flat class="bg-grey-lighten-4 mb-4" height="200">
              <v-img src="./src/assets/welcome3.jpg" height="100%" cover></v-img>
            </v-card>
          </v-col>
          <v-col cols="12">
            <v-card flat class="bg-grey-lighten-4 mb-4" height="200">
              <v-img src="./src/assets/welcome4.jpg" height="100%" cover></v-img>
            </v-card>
          </v-col>
        </v-row>
      </v-col>

      <v-col cols="12" md="4" class="d-flex flex-column justify-center align-center">
        <h2 class="text-h3 text-grey-darken-1 mb-4">Về chúng tôi</h2>
        <p class="text-body-1 mb-8">Kollab là nền tảng ứng dụng trí tuệ nhân tạo giúp các thương hiệu tìm kiếm và hợp tác với những KOLs phù hợp nhất cho chiến dịch của họ. Với hệ thống phân tích dữ liệu tiên tiến, chúng tôi giúp bạn tối ưu hóa việc lựa chọn KOLs dựa trên mức độ tương tác, đặc điểm khán giả và nội dung phù hợp, đảm bảo chiến dịch đạt hiệu quả cao nhất.
        </p>
      </v-col>
    </v-row>

    <!-- Goals Section -->
    <v-row class="mt-16">
      <v-col cols="12">
        <h2 class="text-h3 text-grey-darken-1 mb-10">
          Mục tiêu chính của chúng tôi
        </h2>
      </v-col>

      <v-col cols="4" class="d-flex">
        <h1 class="goal-number">1</h1>
        <p class="goal-description ml-4">Kết nối thương hiệu với KOLs một cách thông minh</p>
      </v-col>

      <v-col cols="4" class="d-flex">
        <h1 class="goal-number">2</h1>
        <p class="goal-description ml-4">Tối ưu hóa hiệu suất chiến dịch</p>
      </v-col>

      <v-col cols="4" class="d-flex">
        <h1 class="goal-number">3</h1>
        <p class="goal-description ml-4">Đơn giản hóa quy trình hợp tác</p>
      </v-col>
    </v-row>

    <!-- Campaign Section -->
    <v-row class="mt-16 mb-16">
      <v-col cols="12">
        <h2 class="text-h3 text-grey-darken-1 mb-10">Các Chiến Dịch</h2>
      </v-col>

      <v-col cols="12" md="6">
        <v-card class="mb-4" height="300">
          <v-img src="./src/assets/campaign.jpg" height="100%" cover>
            <v-card-title class="text-h5 white--text">Sample Project</v-card-title>
            <v-btn
                variant="text"
                to="/register"
                class="text-body-2 font-weight-medium position-absolute">
                ĐĂNG KÝ NGAY →
            </v-btn>
          </v-img>
        </v-card>
      </v-col>

      <v-col cols="12" class="d-flex justify-space-around">
        <v-img src="./src/assets/campaign1.jpg" width="150" class="mx-2"></v-img>
        <v-img src="./src/assets/campaign2.jpg" width="150" class="mx-2"></v-img>
        <v-img src="./src/assets/campaign3.jpg" width="150" class="mx-2"></v-img>
        <v-img src="./src/assets/campaign4.jpg" width="150" class="mx-2"></v-img>
      </v-col>
    </v-row>

    <!-- Contact Form Section -->
    <v-row class="mt-16">
      <v-col cols="12">
        <h2 class="text-h3 text-grey-darken-1 mb-10">Liên Lạc Với Chúng Tôi</h2>
      </v-col>

      <v-col cols="12" md="6">
        <v-form ref="form" v-model="valid" @submit.prevent="submitForm">
          <v-text-field
              v-model="form.name"
              label="Name"
              :rules="[rules.required]"
              required
              class="mt-2"
          ></v-text-field>

          <v-text-field
              v-model="form.phone"
              label="Phone Number"
              :rules="[rules.required, rules.phone]"
              required
              class="mt-2"
          ></v-text-field>

          <v-text-field
              v-model="form.email"
              label="E-mail"
              :rules="[rules.required, rules.email]"
              required
              class="mt-2"
          ></v-text-field>

          <v-textarea
              v-model="form.message"
              label="Message"
              :rules="[rules.required]"
              required
              class="mt-2"
          ></v-textarea>

          <v-btn type="submit" height="50" min-width="100" color="black" class="mt-2">
            GỬI EMAIL →
          </v-btn>
        </v-form>
      </v-col>

      <v-col cols="6">
        <v-card flat class="bg-grey-lighten-4 mb-4" height="415">
          <v-img src="./src/assets/welcome5.jpg" height="100%" cover></v-img>
        </v-card>
      </v-col>
    </v-row>
  </v-container>
</template>

<script>
export default {
  data() {
    return {
      valid: false,
      form: {
        name: '',
        phone: '',
        email: '',
        message: '',
      },
      rules: {
        required: (value) => !!value || 'This field is required.',
        email: (value) =>
            /.+@.+\..+/.test(value) || 'E-mail must be valid.',
        phone: (value) =>
            /^\d{10,11}$/.test(value) || 'Phone number must be 10-11 digits.',
      },
    };
  },
  methods: {
    submitForm() {
      if (this.$refs.form.validate()) {
        alert('Form submitted successfully!');
      }
    },
  },
};
</script>

<style scoped>
/* Custom Fonts and Styles */
.custom-font {
  font-family: 'Playfair Display', serif;
}

.pa-4 {
  font-family: 'Inter';
}

.logo {
  font-family: 'Oleo Script', cursive;
  font-size: 50px;
  color: #000;
  text-decoration: none;
}

.position-relative {
  position: relative;
}

.position-absolute {
  position: absolute;
}

.goal-number {
  font-size: 100px;
  font-weight: bold;
  color: rgba(0, 0, 0, 0.1);
  margin-bottom: 8px;
}

.goal-description {
  font-size: 16px;
  margin-top: 35px;
  font-weight: 500;
}

.v-btn {
  transition: transform 0.2s;
}

.v-btn:hover {
  transform: translateX(4px);
}
</style>