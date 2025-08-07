<template>
	<v-container>
		<v-card class="pa-4 no-border">
			<v-card-title class="text-h4 pl-0">Tạo profile của bạn</v-card-title>
			<v-card-subtitle class="text-h6 pl-0 font-weight-medium">Hãy điền thông tin của bạn ở dưới đây</v-card-subtitle>
			<v-row class="mt-4">
				<v-col cols="6">
					<label for="linkWebsite" class="v-label mb-4">Tải lên ảnh cá nhân</label>
					<div class="d-flex align-center">
						<v-img 
						:width="80" 
						:height="80"
						:src="profileImage" 
						cover
						alt="Profile Picture"
						class="rounded-circle"  
						/>
						<div 
						class="file-input-container ml-4" 
						@dragover.prevent
						@dragenter.prevent
						@drop.prevent="handleFileDrop"
						:error="!!errors.avatar_image"
						:error-messages="errors.avatar_image"
						>
						<label for="avatar_image" class="file-label">
							<template v-if="!fileName">
							<img src="@/assets/file-upload.png" alt="Upload Icon" class="upload-icon">
							<span class="text-container">
								<span class="highlight-text">Ấn để tải lên</span> hoặc kéo vào
							</span>
							</template>
							<template v-else>
							<span class="file-name font-weight-bold">{{ fileName }}</span>
							</template>
						</label>
						<input type="file" id="avatar_image" class="file-input" accept="images/*" @change="handleFileChange">
						</div>
					</div>
					<div class="file-error-container">
						<span v-if="errors.avatar_image" class="error-message">{{ errors.avatar_image }}</span>
					</div>
				</v-col>
				<v-col cols="6">
					<label for="linkWebsite" class="v-label mb-4">Tải lên ảnh bìa</label>
					<div 
					class="file-input-container" 
					@dragover.prevent
					@dragenter.prevent
					@drop.prevent="handleBackgroundFileDrop"
					:error="!!errors.background_image"
                    :error-messages="errors.background_image"
					>
						<label for="background_image" class="file-label">
							<template v-if="!backgroundFileName">
							<img src="@/assets/file-upload.png" alt="Upload Icon" class="upload-icon">
							<span class="text-container">
								<span class="highlight-text">Ấn để tải lên</span> hoặc kéo vào
							</span>
							</template>
							<template v-else>
							<span class="file-name font-weight-bold">{{ backgroundFileName }}</span>
							</template>
						</label>
						<input type="file" id="background_image" class="file-input" accept="image/*" @change="handleBackgroundFileChange">
					</div>
				<div class="file-error-container">
					<span v-if="errors.background_image" class="error-message">{{ errors.background_image }}</span>
				</div>
				</v-col>
			</v-row>
			<v-row justify="center" class="mt-1">
			<v-col cols="6">
				<div class="form-group">
					<label for="work_location" class="v-label mb-3">Phạm vi hoạt động</label>
					<v-select
						v-model="form.work_location"
						:items="locations"
						item-title="name"
						item-value="name"
						multiple
						single-line
						class="custom-select"
						label="Địa điểm"
						variant="outlined"
						bg-color="white"
						:error="!!errors.work_location"
						:error-messages="errors.work_location"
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
						</v-select>
					<span v-if="errors.location" class="error-message">{{ errors.work_location }}</span>
				</div>
			</v-col>
				<v-col cols="6" >
					<div class="form-group">
						<label for="experience_field" class="v-label mb-3">Lĩnh vực</label>
						<v-select
							v-model="form.experience_field"
							:items="experience_field"
							item-title="name"
							item-value="name"
							multiple
							class="custom-select"
							label="Lĩnh vực"
							variant="outlined"
							single-line
							bg-color="white"
							@change="handleMultipleSelection('field', $event)"
							:error="!!errors.experience_field"
							:error-messages="errors.experience_field"
						></v-select>
						<span v-if="errors.industry" class="error-message">{{ errors.experience_field }}</span>
					</div>
				</v-col>
			</v-row>  
			<v-row dense >
				<v-col cols="12">
					<label for="bio" class="v-label mb-3">Giới thiệu</label>
					<v-textarea
					id="bio"
					placeholder="Giới thiệu về bản thân bạn"
					v-model="form.biography"
					variant="outlined"
					density="compact"
					rows="4"
					:error-messages="errors.biography"
					></v-textarea>
				</v-col>
			</v-row>
	
			<v-divider class="my-4"></v-divider>

			<v-card-title class="text-h5 pl-0">Kết nối mạng xã hội</v-card-title>

			<!-- <v-row class="justify-center mt-4">
				<v-col cols="auto">
				<v-btn color="#1877F2" size="x-large" class="social-icon-btn" icon="mdi-facebook" @click="connectWithFacebook"
				>
				</v-btn>
				</v-col>
				<v-col cols="auto">
				<v-btn color="#000000" class="social-icon-btn">
					<img
					src="@/assets/tiktok-icon.png"
					alt="TikTok"
					class="social-icon-img"
					/>
				</v-btn>
				</v-col>
				<v-col cols="auto">
				<v-btn color="#FF0302" size="x-large" class="social-icon-btn" icon="mdi-youtube">
				</v-btn>
				</v-col>
				<v-col cols="auto">
				<v-btn color="#F218D1" size="x-large" class="social-icon-btn" icon="mdi-instagram">
				</v-btn>
				</v-col>
			</v-row> -->
			<v-row justify="center" class="mt-2">
				<v-col cols="6">
					<label for="tiktok_url" class="v-label mb-3">Link Tiktok</label>
					<v-text-field
					id="tiktok_url"
					placeholder="Hay nhập link đến trang cá nhân của bạn"
					v-model="form.tiktok_url"
					variant="outlined"
					density="compact"
					:error="!!errors.tiktok_url"
					:error-messages="errors.tiktok_url"
					></v-text-field>
				</v-col>
				
				</v-row>
			<v-row class="justify-center mt-5">
				<v-btn 
				class="text-none mb-2 mt-6 pa-6" 
				color="#3F63B5" 
				size="large" 
				variant="elevated"
				@click="submit" 
				min-width="200px"
				min-height="70px"
				>
				Hoàn tất
				</v-btn>
			</v-row>
		</v-card>
	</v-container>
</template>

<script setup>
// Import necessary modules and components
import { ref, computed } from 'vue';
import { useRouter } from 'vue-router';
import { useToast } from "vue-toastification"; 
import axios from 'axios';
import avatarIcon from '@/assets/avatar-icon.png';

// Define reactive variables
const router = useRouter();
const toast = useToast();
const formData = new FormData();
const form = ref({
  work_location: [],
  experience_field: [],
  biography: '',
  tiktok_url: ''
});

const errors = ref({
  work_location: '',
  experience_field: '',
  biography: '',
  tiktok_url: '',
  avatar_image: '',
  background_image: '',
});

const profileImage = ref(avatarIcon);
const fileName = ref('');
const fileError = ref('');
const backgroundFileName = ref('');
const backgroundFileError = ref('');
const experience_field = ref(["Du lịch", "Thể thao", "Ẩm thực", "Công nghệ", "Mỹ phẩm", "Tiêu dùng", "Thời trang"]);
const locations = ref(['Hà Nội', 'Sài Gòn', 'Đà Nẵng', 'Cần Thơ']);

// Define functions
const validateForm = () => {
  let isValid = true;
  Object.keys(errors.value).forEach(key => errors.value[key] = '');

  if (!form.value.experience_field || form.value.experience_field.length === 0) {
    errors.value.experience_field = 'Vui lòng chọn ít nhất một ngành';
    isValid = false;
  }

  if (!form.value.work_location || form.value.work_location.length === 0) {
    errors.value.work_location = 'Vui lòng chọn ít nhất một địa điểm';
    isValid = false;
  }
  if (!form.value.biography) {
    errors.value.biography = 'Vui lòng nhập giới thiệu';
    isValid = false;
  }
  if (!form.value.tiktok_url || !/^https:\/\/www.tiktok.com\/@[\w.-]+$/.test(form.value.tiktok_url)) {
    errors.value.tiktok_url = 'Vui lòng nhập link Tiktok hợp lệ';
    isValid = false;
  }
  if (profileImage.value === avatarIcon) {
	errors.value.avatar_image = 'Vui lòng tải lên ảnh cá nhân';
	isValid = false;
  }
  if (backgroundFileName.value === '') {
	errors.value.background_image = 'Vui lòng tải lên ảnh bìa';
	isValid = false;
  }

  return isValid;
};

const handleMultipleSelection = (type, event) => {
  if (type === 'work_location') {
    form.value.work_location = event;
    errors.value.work_location = '';
  } else if (type === 'experience_field') {
    form.value.experience_field = event;
    errors.value.experience_field = '';
  }
};

const submit = async () => {
  const isValid = await validateForm();
  if (isValid) {
	if (form.value.work_location.length === locations.value.length){
		form.value.work_location = ['Toàn quốc'];
	}
    const data = {
      biography: form.value.biography,
      experience_field: form.value.experience_field.join(','),
      work_location: form.value.work_location.join(','),
      tiktok_url: form.value.tiktok_url
    };

    try {
      // Save influencer profile (and update tiktok_url in influencerprofile table)
      const profileResponse = await axios.post(`${import.meta.env.VITE_API_URL}/api/saveInfluencerProfile`, data, { withCredentials: true });
      console.log(profileResponse.data.message);

      // If a TikTok URL exists, trigger the TikTok data fetching process
      if (data.tiktok_url && data.tiktok_url.trim() !== '') {
        const tiktokResponse = await axios.post(`${import.meta.env.VITE_API_URL}/api/connectTikTok`, {}, { withCredentials: true });
        console.log(tiktokResponse.data.message);
      }
	  await axios.post(`${import.meta.env.VITE_API_URL}/api/postInfluencerImages`, formData, { 
		headers: { 'Content-Type': 'multipart/form-data' },
		withCredentials: true 
	  });
	  toast.success('Tài khoản của bạn đã được tạo thành công!');
      router.push({ name: 'influencer-dashboard' });
    } catch (error) {
	  toast.error('Đã xảy ra lỗi khi tạo tài khoản của bạn. Vui lòng thử lại sau!');
      console.error('Error saving influencer profile:', error.response?.data?.error || error.message);
    }
  }
};

const toggle = () => {
    if (selectAllLocations.value) {
        form.value.work_location = [];
    } else {
        form.value.work_location = locations.value.slice();
    }
	console.log('Selected locations:', form.value.work_location);
};

const selectAllLocations = computed(() => {
    return form.value.work_location.length === locations.value.length;
});

const selectSomeLocations = computed(() => {
    return form.value.work_location.length > 0 && form.value.work_location.length < locations.value.length;
});

const handleFileDrop = (event) => {
  const files = event.dataTransfer.files;
  if (files.length) updateProfileImage(files[0]);
};

const handleFileChange = (event) => {
  const files = event.target.files;
  if (files.length) updateProfileImage(files[0]);
};

const handleBackgroundFileChange = (event) => {
  const files = event.target.files;
  if (files.length) updateBackgroundImage(files[0]);
};

const handleBackgroundFileDrop = (event) => {
  const files = event.dataTransfer.files;
  if (files.length) updateBackgroundImage(files[0]);
};

const updateProfileImage = (file) => {
	fileError.value = '';

	if (!file.type.startsWith('image/')) {
		fileError.value = 'Vui lòng tải lên một tệp hình ảnh';
		fileName.value = '';
		profileImage.value = avatarIcon;
		return;
	}

	const reader = new FileReader();
	reader.onload = (e) => {
		profileImage.value = e.target.result;
		fileName.value = '✅';
		formData.append('avatar_image', file);
		errors.value.avatar_image = ''; // Clear error message
	};
	reader.readAsDataURL(file);
};

const updateBackgroundImage = (file) => {
	backgroundFileError.value = '';

	if (!file.type.startsWith('image/')) {
		backgroundFileError.value = 'Vui lòng tải lên một tệp hình ảnh';
		backgroundFileName.value = '';
		return;
	}
	const reader = new FileReader();
	reader.onload = (e) => {
		backgroundFileName.value = '✅'; 
		formData.append('background_image', file);
		errors.value.background_image = ''; // Clear error message
		console.log(formData);
	};
	reader.readAsDataURL(file);
};

</script>

<style scoped>
@import url("https://fonts.googleapis.com/css2?family=Inter:ital,opsz,wght@0,14..32,100..900;1,14..32,100..900&family=Oleo+Script:wght@400;700&display=swap");
.no-border {
  border: none; 
  box-shadow: none; 
}

.v-card,
.v-card-title,
.v-card-subtitle {
  font-family: 'Inter';
}

.v-card-title {
  font-weight: 600; 
}
.profile-icon {
  width: 80px;
  height: 80px; 
  border-radius: 50%; 
  object-fit: cover; 
}

.v-label {
  font-weight: bold;
  margin-bottom: 0.1rem; 
  display: block; 
  color: #000000;
  font-size: 0.9rem;
}
.social-icon-img {
  max-width: 50px; 
  max-height: 50px; 
  display: block;
}

.social-icon-btn {
  border-radius: 10px;
  min-width: 170px;
  display: flex;
  height: 50px;
  justify-content: center;
  align-items: center; 
  margin: 0 20px;
}

.file-input-container {
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  border: 1px dashed #3F63B5; 
  border-radius: 10px; 
  padding: 10px; 
  cursor: pointer; 
  text-align: center; 
  min-height: 80px; 
  width: 100%; 
}

.file-label {
  display: flex;
  align-items: center;
  gap: 8px; 
}

.text-container {
  font-size: 0.9rem;
}

.file-input {
  display: none; 
}

.highlight-text {
  color: #3F63B5;
  font-weight: bold; 
}

.text-container {
  white-space: nowrap; 
}

.upload-icon {
  max-width: 24px; 
  max-height: 24px; 
}

.file-error-container {
  display: flex;
  justify-content: center;
  width: 100%;
}

.error-text {
  color: red; 
  font-size: 0.8rem; 
  margin-top: 0.25rem; 
  text-align: center;
}

.error-message {
	font-size: 12px;
	color: #B00020;
	padding-top: 6px;
}
</style>