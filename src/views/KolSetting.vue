<template>
    <InfluencerHeader />
    <v-container>
		<v-card class="pa-4 no-border">
			<v-card-title class="text-h4 pl-0">Chỉnh sửa</v-card-title>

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
						>
						<label for="avatar_image" class="file-label">
							<template v-if="!fileName">
							<img src="@/assets/file-upload.png" alt="Upload Icon" class="upload-icon">
							<span class="text-container">
								<span class="highlight-text">Ấn để tải lên</span> hoặc kéo vào
							</span>
							</template>
							<template v-else>
							<span class="file-name">{{ fileName }}</span>
							</template>
						</label>
						<input type="file" id="avatar_image" class="file-input" accept="" @change="handleFileChange">
						</div>
					</div>
					<div class="file-error-container">
						<span v-if="fileError" class="error-text">{{ fileError }}</span>
					</div>
				</v-col>
				<v-col cols="6">
					<label for="linkWebsite" class="v-label mb-4">Tải lên ảnh bìa</label>
					<div 
					class="file-input-container" 
					@dragover.prevent
					@dragenter.prevent
					@drop.prevent="handleBackgroundFileDrop"
					>
						<label for="background_image" class="file-label">
							<template v-if="!backgroundFileName">
							<img src="@/assets/file-upload.png" alt="Upload Icon" class="upload-icon">
							<span class="text-container">
								<span class="highlight-text">Ấn để tải lên</span> hoặc kéo vào
							</span>
							</template>
							<template v-else>
							<span class="file-name">{{ backgroundFileName }}</span>
							</template>
						</label>
						<input type="file" id="background_image" class="file-input" accept="" @change="handleBackgroundFileChange">
					</div>
				<div class="file-error-container">
					<span v-if="backgroundFileError" class="error-text">{{ backgroundFileError }}</span>
				</div>
				</v-col>
			</v-row>

			<v-row justify="center" class="mt-3">
				<v-col cols="6">
					<label for="influencerName" class="v-label mb-3">Họ và tên</label>
					<v-text-field
					id="influencerName"
					placeholder="Họ và tên"
					v-model="form.name"
					variant="outlined"
					density="comfortable"
					:error-messages="errors.name"
					></v-text-field>
				</v-col>
				<v-col cols="6">
					<label for="nickname" class="v-label mb-3">Biệt danh</label>
					<v-text-field
					id="nickname"
					placeholder="Biệt danh"
					v-model="form.nick_name"
					variant="outlined"
					density="comfortable"
					:error-messages="errors.nick_name"
					></v-text-field>
				</v-col>
				</v-row>
		
				<v-row justify="center" class="mt-2">
				<v-col cols="6">
					<label for="Email" class="v-label mb-3">Email</label>
					<v-text-field
					id="Email"
					placeholder="Email"
					v-model="form.email"
					variant="outlined"
					density="comfortable"
					:error-messages="errors.email"
					></v-text-field>
				</v-col>
				<v-col cols="6">
					<label for="phone" class="v-label mb-3">Số điện thoại</label>
					<v-text-field
					id="phone"
					v-model="form.phone_number"
					placeholder="Số điện thoại"
					variant="outlined"
					density="comfortable"
					:error-messages="errors.phone_number"
					></v-text-field>
				</v-col>
				<v-col cols="6"></v-col>
			</v-row>

			<v-row justify="center" class="mt-n2 mb-3">
				<v-col cols="6" class="py-0">
					<div class="form-group">
						<label for="area" class="v-label mb-3" >Phạm vi hoạt động</label>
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
				<v-col cols="6" class="py-0">
					<div class="form-group">
						<label for="field" class="v-label mb-3">Lĩnh vực</label>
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
							:error="!!errors.experience_field"
							:error-messages="errors.experience_field"
						></v-select>
						<span v-if="errors.industry" class="error-message">{{ errors.experience_field }}</span>
					</div>
				</v-col>
			</v-row>
        <v-row justify="center" class="mt-n2 mb-3">
          <v-col cols="6" class="py-0">
            <div class="form-group">
            <label for="area" class="v-label mb-3" >Phạm vi hoạt động</label>
              <v-select
                v-model="form.work_location"
                :items="work_location"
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
              ></v-select>
            <span v-if="errors.location" class="error-message">{{ errors.work_location }}</span>
          </div>
          </v-col>
          <v-col cols="6" class="py-0">
            <div class="form-group">
            <label for="field" class="v-label mb-3">Lĩnh vực</label>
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
                :error="!!errors.experience_field"
                :error-messages="errors.experience_field"
              ></v-select>
              <span v-if="errors.industry" class="error-message">{{ errors.experience_field }}</span>
          </div>
          </v-col>

			</v-row>
			<v-row justify="center" class="mt-2">
				<v-col cols="6">
					<label for="tiktok_url" class="v-label mb-3">Link Tiktok</label>
					<v-text-field
					id="tiktok_url"
					placeholder="Hay nhập link đến trang cá nhân của bạn"
					v-model="form.tiktok_url"
					variant="outlined"
					density="comfortable"
					:error-messages="errors.tiktok_url"
					></v-text-field>
				</v-col>
			</v-row>
		
			<v-row dense >
				<v-col cols="12">
					<label for="bio" class="v-label mb-3">Giới thiệu</label>
					<v-textarea
					id="bio"
					placeholder="Giới thiệu doanh nghiệp"
					v-model="form.biography"
					variant="outlined"
					density="compact"
					rows="4"
					:error-messages="errors.biography"
					></v-textarea>
				</v-col>
			</v-row>
		
			<v-row class="justify-center mt-2">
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
import { ref, onMounted, computed } from 'vue';
import { useRoute, useRouter } from 'vue-router';
import { useToast } from "vue-toastification"; 
import axios from 'axios';
import InfluencerHeader from '@/components/InfluencerHeader.vue';
import avatarIcon from '@/assets/avatar-icon.png';

const route = useRoute();
const router = useRouter();
const toast = useToast();
const formData = new FormData();

const form = ref({
  name: '',
  nick_name: '',
  email: '',
  phone_number: '',
  work_location: '',
  experience_field: '',
  biography: '',
  avatar_image: '',
  background_image: '',
  tiktok_url: ''
});

const errors = ref({
  name: '',
  nick_name: '',
  email: '',
  phone_number: '',
  work_location: '',
  experience_field: '',
  biography: '',
  tiktok_url: ''
});

const profileImage = ref(avatarIcon);
const fileName = ref('');
const backgroundFileName = ref('');
const fileError = ref('');
const backgroundFileError = ref('');
const influencer_id = ref(null)
const experience_field = ref(["Du lịch", "Thể thao", "Ẩm thực", "Công nghệ", "Mỹ phẩm", "Tiêu dùng", "Thời trang"]);
const locations = ref(['Hà Nội', 'Sài Gòn', 'Đà Nẵng', 'Cần Thơ']);

// Fetch influencer information when component mounts
onMounted(async () => {
  try {
    const response = await axios.get(`${import.meta.env.VITE_API_URL}/api/influencer/setting`, {
      withCredentials: true
    });
	influencer_id.value = response.data.influencer_id;
	const imageResponse = await axios.get(`${import.meta.env.VITE_API_URL}/api/getInfluencerImages/${influencer_id.value}`, {
	  withCredentials: true,
	});
    const data = response.data;
	const images = imageResponse.data;
    console.log('Fetched data:', data); // Debug log
    
    // Update form with fetched data
    form.value = {
      name: data.name || '',
      nick_name: data.nick_name || '',
      email: data.email || '',
      phone_number: data.phone_number || '',
      work_location: data.work_location ? data.work_location.split(',') : [],
      experience_field: data.experience_field ? data.experience_field.split(',') : [],
      tiktok_url: data.tiktok_url || '',
      biography: data.biography || '',
      avatar_image: images.avatarUrl || '',
      background_image: data.background_image || ''
    };
	if (form.value.work_location.includes('Toàn quốc')) {
		form.value.work_location = locations.value.slice();
	}

    // Update profile and background images if they exist
    profileImage.value = images.avatarUrl || avatarIcon;
  } catch (error) {
    console.error('Error fetching influencer profile:', error);
  }
});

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

const validateForm = () => {
  let isValid = true;
  Object.keys(errors.value).forEach(key => errors.value[key] = '');

  if (!form.value.name) {
    errors.value.name = 'Vui lòng điền tên của bạn';
    isValid = false;
  }
  if (!form.value.nick_name) {
    errors.value.nick_name = 'Vui lòng điền biệt danh';
    isValid = false;
  }
  if (!form.value.email || !/^[\w-.]+@([\w-]+\.)+[\w-]{2,4}$/.test(form.value.email)) {
    errors.value.email = 'Vui lòng nhập email hợp lệ';
    isValid = false;
  }
  if (!form.value.phone_number || !/^\d{10,11}$/.test(form.value.phone_number)) {
    errors.value.phone_number = 'Số điện thoại phải gồm 10-11 chữ số';
    isValid = false;
  }
  if (!form.value.experience_field || form.value.experience_field.length === 0) {
    errors.value.experience_field = 'Vui lòng chọn lĩnh vực';
    isValid = false;
    }
  if (!form.value.work_location || form.value.work_location.length === 0) {
    errors.value.work_location = 'Vui lòng chọn phạm vi hoạt động';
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

  return isValid;
};

const submit = async () => {
	const isValid = validateForm();
	if (formData.has('avatar_image') || formData.has('background_image')) {
		await axios.post(`${import.meta.env.VITE_API_URL}/api/postInfluencerImages`, formData, { 
			headers: { 'Content-Type': 'multipart/form-data' },
			withCredentials: true 
		});
	}
	if (isValid) {
		if (form.value.work_location.length === locations.value.length){
			form.value.work_location = ['Toàn quốc'];
		}
		const data = {
			name: form.value.name,
			nick_name: form.value.nick_name,
			email: form.value.email,
			phone_number: form.value.phone_number,
			biography: form.value.biography,
			work_location: form.value.work_location.join(','),
			experience_field: form.value.experience_field.join(','),
			tiktok_url: form.value.tiktok_url
		};

		console.log('Submitting data:', data); 

		try {
			const response = await axios.put(`${import.meta.env.VITE_API_URL}/api/influencer/profile/update`, data, {
				withCredentials: true
			});
			console.log(response.data.message);
			toast.success('Cập nhật thông tin thành công');

			// Connect TikTok URL
			if (data.tiktok_url && data.tiktok_url.trim() !== '') {
				await axios.post(`${import.meta.env.VITE_API_URL}/api/connectTikTok`, {} , {
				withCredentials: true
				});
				toast.success('Kết nối tài khoản TikTok thành công');
			}

			router.push('/my-profile');
			} catch (error) {
			console.error('Error updating profile:', error);
			toast.error('Cập nhật thông tin thất bại. Vui lòng thử lại');
		}
		
	}
};

const handleFileDrop = (event) => {
  const files = event.dataTransfer.files;
  if (files.length) updateProfileImage(files[0]);
};

const handleFileChange = (event) => {
  const files = event.target.files;
  console.log(files);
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
  
  .v-label {
    font-weight: bold;
    margin-bottom: 0.1rem; 
    display: block; 
    color: #000000;
    font-size: 0.9rem;
  }
  
  .upload-icon {
    max-width: 24px; 
    max-height: 24px; 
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
  
  .highlight-text {
    color: #3F63B5; 
    font-weight: bold;
  }
  
  .file-input {
    display: none; 
  }
  
  .file-name {
    font-size: 0.9rem;
    font-weight: bold; 
  }
  
  .v-input__details {
    min-height: 0;
    padding: 0;
  }
  
  .v-input__details:empty {
    display: none;
  }
  
  .v-input {
    margin-bottom: 0.25rem; 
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
  
  </style>