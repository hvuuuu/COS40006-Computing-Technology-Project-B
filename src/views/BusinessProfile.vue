<script setup>
import BusinessHeader from "@/components/BusinessHeader.vue";
import Footer from "@/components/Footer.vue";
import axios from "axios";
import { ref, onMounted, computed } from "vue";

import testBg from "@/assets/test-bg.png";
import editIcon from "@/assets/edit-icon.png";

// Create a reactive object to store business data
const businessData = ref({
  business_id: "",
  business_name: "",
  email: "",
  phone_number: "",
  introduction: "",
  field: "",
  area: "",
  link_website:""
});

const businessImages = ref(null);
const business_id = ref(null);

// Function to fetch business data based on business_id fetched from session
const fetchBusinessData = async () => {
  try {
    const response = await axios.get(`${import.meta.env.VITE_API_URL}/api/business-profiles`, {
      withCredentials: true,
    });
    businessData.value = response.data;
  } catch (error) {
    console.error("Error fetching business data:", error);
  }
};

const fetchBusinessImages = async () => {
  try {
	const response = await axios.get(`${import.meta.env.VITE_API_URL}/api/getBusinessImages/${business_id.value}`, {
	  withCredentials: true,
	});
	businessImages.value = response.data;
  } catch (error) {
	console.error("Error fetching business images:", error);
  }
};

const formattedLink = computed(() => {
  let link = businessData.value.link_website;

  // Ensure the link is well-formed for external links
  if (!link.startsWith("http")) {
    link = "http://" + link;
  }

  return link;
});
const fetchData = async () => {
  await fetchBusinessData();
  await fetchBusinessImages();
};

// Fetch data when the component is mounted
onMounted(fetchData);
</script>

<template>
	<BusinessHeader/>
	<v-container class="py-8 px-16 d-flex flex-row" fluid>
		<main class="main-content">
			<div v-if="businessData.business_name && businessData.link_website && formattedLink">
				<!-- Business Cover Image -->
				<div class="cover-container">
					<v-img v-if="businessImages" :src=businessImages.backgroundUrl :height="270" aspect-ratio="16/9" alt="Influencer cover image" cover class="rounded-lg" />

					<!-- Avatar Overlay -->
					<div class="avatar-container d-flex justify-space-between pl-16 mt-n14">
						<div class="d-flex">
							<div class="mt-n7 ml-16 mr-6">
								<v-img v-if="businessImages" :src=businessImages.avatarUrl :width="180" :height="180" aspect-ratio="1/1" cover alt="Avatar" class="rounded-circle mt-n4" />
							</div>
							<div class="mt-16 ml-5">
								<h1 class="company-name">{{ businessData.business_name }}</h1>
								<a :href="formattedLink" class="website-link">Đi đến website</a>
							</div>
						</div>
						<!-- Edit Icon -->
						<a href="/business/setting" class="edit-icon mt-13 text-black">
							<v-btn icon="mdi-square-edit-outline" variant="plain" size="x-large"/>
						</a>
					</div>
				</div>
			</div>


			<!-- Content Wrapper -->
			<div v-if="businessData.business_name && businessData.field && businessData.phone_number && businessData.introduction && businessData.email && businessData.area">
				<div class="content-wrapper d-flex justify-space-between my-16"> 
					<!-- Gisới thiệu Section -->
					<section class="intro-section">
						<h3 class="section-title">Giới thiệu</h3>
						<p class="company-description">
							{{ businessData.introduction }}
						</p>
					</section>

					<!-- Contact Info Section -->
					<aside class="contact-info mr-n10">
						<div class="info-group">
							<p class="info-title">Email</p>
							<div class="info-item">
								<img src="https://cdn.builder.io/api/v1/image/assets/TEMP/1a45b531c1e733bf3e608fcb232eda12a50eaa94f5a92528e91d26686fba5747?placeholderIfAbsent=true&apiKey=b7e960f5f9744c49b7c64d088f16e7bf" alt="Email icon" class="info-icon" />
								<a href="mailto:viettien@gmail.com" class="info-text">{{ businessData.email }}</a>
							</div>
						</div>

						<div class="info-group">
							<p class="info-title">Số điện thoại</p>
							<div class="info-item">
								<img src="https://cdn.builder.io/api/v1/image/assets/TEMP/4a0e207ddec843ace56d8c7ef50ca5e9e40272f8eb2777c992b78b7f4626ba04?placeholderIfAbsent=true&apiKey=b7e960f5f9744c49b7c64d088f16e7bf" alt="Phone icon" class="info-icon" />
								<span class="info-text">{{ businessData.phone_number }}</span>
							</div>
						</div>

						<div class="info-group">
							<p class="info-title">Website</p>
							<div class="info-item">
								<img src="https://cdn.builder.io/api/v1/image/assets/TEMP/58fe747e7833280d1b588b6b0cbfc5c18033d9b19da2f1d7692b10cbf19212e1?placeholderIfAbsent=true&apiKey=b7e960f5f9744c49b7c64d088f16e7bf" alt="Website icon" class="info-icon" />
								<span class="info-text">{{ businessData.link_website }}</span>
							</div>
						</div>

						<div class="info-group">
							<p class="info-title">Thành Phố</p>
							<div class="info-item">
								<img src="https://cdn.builder.io/api/v1/image/assets/TEMP/e5da663bade6980706fbc8001afca803468905d9e310c3e42754781f245011d4?placeholderIfAbsent=true&apiKey=b7e960f5f9744c49b7c64d088f16e7bf" alt="Location icon" class="info-icon" />
								<span class="info-text">{{ businessData.area }}</span>
							</div>
						</div>

						<div class="info-group">
							<p class="info-title">Lĩnh vực</p>
							<div class="info-item">
								<img src="https://cdn.builder.io/api/v1/image/assets/TEMP/705b2d911fe6a3bfc506ec88077d88a6dcccdb8f05c25468db5932c4880b4929?placeholderIfAbsent=true&apiKey=b7e960f5f9744c49b7c64d088f16e7bf" alt="Industry icon" class="info-icon" />
								<span class="info-text">{{ businessData.field }}</span>
							</div>
						</div>
					</aside>
				</div>
			</div>
		</main>
	</v-container>
	

  <Footer />
</template>

<style scoped>
@import url("https://fonts.googleapis.com/css2?family=Inter:ital,opsz,wght@0,14..32,100..900;1,14..32,100..900&family=Oleo+Script:wght@400;700&display=swap");
.v-container {
	font-family: "Inter", sans-serif;
}
/* General Layout */
.main-content {
  display: flex;
  flex-direction: column;
  width: 100%;
}

/* Cover Image */
.cover-container {
  position: relative;
  width: 100%;
}

.cover-image {
  width: 100%;
  object-fit: contain;
}

/* Avatar Overlay */
.avatar-image {
	border-radius: 50%;
	background: whitesmoke;
	box-shadow: 0px 12px 16px rgba(0, 0, 0, 0.2);
}

.edit-icon {
	width: 40px;
	height: 40px;
	background-color: white;
	transition: all 0.3s ease-in-out;
	cursor: pointer;
}


.company-name {
  font-size: 32px;
  font-weight: 700;
  margin: 0;
}

.website-link {
  color: #2563eb;
  font-weight: 600;
  text-decoration: none;
  margin-top: 5px;
}

.website-link {
  display: inline-block;
  padding: 10px 30px;
  font-size: 16px;
  font-weight: 600;
  color: #2563eb;
  background-color: white;
  border: 2px solid #2563eb;
  text-decoration: none;
  border-radius: 5px;
  text-align: center;
  transition: all 0.3s ease-in-out;
  margin-top: 10px;
}

.website-link:hover {
  background-color: #2563eb;
  color: white;
}

/* Content Wrapper */
.content-wrapper {
  max-width: 100%;
  gap: 40%;
}

.intro-section {
  flex: 2.15;
  padding-right: 40px;
}

.section-title {
  font-size: 24px;
  font-weight: 700;
  margin-bottom: 20px;
}

.company-description {
  font-size: 18px;
  line-height: 1.6;
  color: #555;
  text-align: justify;
}

/* Contact Info */
.contact-info {
  flex: 1;
  width: 300px;
  font-size: 16px;
}

.info-group {
  display: flex;
  flex-direction: column;
  gap: 8px;
}

.info-title {
  font-size: 16px;
  font-weight: 700;
  margin-bottom: 10px;
}

.info-item {
  display: flex;
  align-items: center;
  gap: 10px;
  margin-bottom: 20px;
}

.info-icon {
  width: 24px;
  height: 24px;
}

.info-text {
  font-size: 16px;
  color: #333;
  text-decoration: none;
}

/* Responsive */
@media (max-width: 768px) {
  .content-wrapper {
    flex-direction: column;
    align-items: center;
  }

  .intro-section,
  .contact-info {
    width: 100%;
    padding-right: 0;
  }

  .cover-container .avatar-container {
    bottom: -60px;
    left: 10px;
  }
}
</style>
