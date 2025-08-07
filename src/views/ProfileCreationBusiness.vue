<template>
	<v-container>
		<v-card class="pa-4 no-border">
			<v-card-title class="text-h4 pl-0">Tạo profile doanh nghiệp của bạn</v-card-title>
			<v-card-subtitle class="text-h6 pl-0 font-weight-medium">Hãy điền thông tin doanh nghiệp của bạn ở dưới đây</v-card-subtitle>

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

			<v-row justify="center" class="mt-2">
				<v-col cols="6">
					<label for="tax_number" class="v-label mb-3">Mã số thuế</label>
					<v-text-field
					id="tax_number"
					placeholder="Mã số thuế"
					v-model="form.tax_number"
					variant="outlined"
					density="comfortable"
					:error="!!errors.tax_number"
					:error-messages="errors.tax_number"
					></v-text-field>
				</v-col>
				<v-col cols="6">
					<label for="link_website" class="v-label mb-3">Link website</label>
					<v-text-field
					id="link_website"
					placeholder="Link website"
					v-model="form.link_website"
					variant="outlined"
								density="comfortable"
					:error="!!errors.link_website"
					:error-messages="errors.link_website"
					></v-text-field>
				</v-col>
			</v-row>

			<v-row justify="center" class="mt-1">
				<v-col cols="6">
					<div class="form-group">
					<label for="area" class="v-label mb-3">Chọn địa điểm</label>
					<v-select
					v-model="form.area"
					:items="locations"
					item-title="name"
					item-value="name"
					multiple
					single-line
					class="custom-select"
					label="Địa điểm"
					variant="outlined"
					bg-color="white"
					:error="!!errors.area"
					:error-messages="errors.area"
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
					<span v-if="errors.location" class="error-message">{{ errors.area }}</span>
				</div>
				</v-col>
				<v-col cols="6" >
					<div class="form-group">
						<label for="field" class="v-label mb-3">Chọn ngành</label>
						<v-select
							v-model="form.field"
							:items="field"
							item-title="name"
							item-value="name"
							multiple
							single-line
							class="custom-select"
							label="Ngành"
							variant="outlined"
							bg-color="white"
							@change="handleMultipleSelection('field', $event)"
							:error="!!errors.field"
							:error-messages="errors.field"
						></v-select>
						<span v-if="errors.industry" class="error-message">{{ errors.field }}</span>
					</div>
				</v-col>
			</v-row>

			<v-row dense >
				<v-col cols="12">
					<label for="bio" class="v-label mb-3">Giới thiệu</label>
					<v-textarea
					id="bio"
					placeholder="Giới thiệu doanh nghiệp"
					v-model="form.introduction"
					variant="outlined"
					density="compact"
					rows="4"
					:error-messages="errors.introduction"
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
import { ref, computed } from 'vue';
import { useRouter } from 'vue-router';
import { useToast } from 'vue-toastification';
import axios from 'axios';
import avatarIcon from '@/assets/avatar-icon.png';

const router = useRouter();
const toast = useToast();
const formData = new FormData();
const form = ref({
  tax_number: '',  
  link_website: '', 
  field: [],
  area: [],
  introduction: '', 
  profile_picture: ''
});

const errors = ref({
  tax_number: '',
  link_website: '',
  field: '',
  area: '',
  introduction: '',
  avatar_image: '',
  background_image: '',
});

const profileImage = ref(avatarIcon);
const fileName = ref('');
const fileError = ref('');
const backgroundFileName = ref('');
const backgroundFileError = ref('');
const field = ref(["Du lịch", "Thể thao", "Ẩm thực", "Công nghệ", "Mỹ phẩm", "Tiêu dùng", "Thời trang"]);
const locations = ref(['Hà Nội', 'Sài Gòn', 'Đà Nẵng', 'Cần Thơ']);

const validateForm = async () => {
  let isValid = true;
  Object.keys(errors.value).forEach(key => errors.value[key] = '');

  if (!form.value.tax_number || !/^\d{10,13}$/.test(form.value.tax_number)) {
    errors.value.tax_number = 'Mã số thuế phải là số và có độ dài từ 10 đến 13 chữ số';
    isValid = false;
  } else {
    // Check if tax number is unique
    try {
      const response = await axios.post(`${import.meta.env.VITE_API_URL}/api/checkTaxNumber`, { tax_number: form.value.tax_number });
      if (response.data.error) {
        errors.value.tax_number = "Mã số thuế đã tồn tại";
        isValid = false;
      }
    } catch (error) {
      errors.value.tax_number = error.response?.data?.error || 'Error checking tax number';
      isValid = false;
    }
  }

  if (!form.value.link_website) {
    errors.value.link_website = 'Vui lòng nhập link website';
    isValid = false;
  }
  if (!form.value.field || form.value.field.length === 0) {
    errors.value.field = 'Vui lòng chọn ít nhất một ngành';
    isValid = false;
  }
  if (!form.value.area || form.value.area.length === 0) {
    errors.value.area = 'Vui lòng chọn ít nhất một địa điểm';
    isValid = false;
  }
  if (!form.value.introduction) {
    errors.value.introduction = 'Vui lòng nhập giới thiệu về doanh nghiệp';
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
  if (type === 'area') {
    form.value.area = event;
    errors.value.area = '';
  } else if (type === 'field') {
    form.value.field = event;
    errors.value.field = '';
  }
};

const submit = async () => {
  const isValid = await validateForm();
  if (isValid) {
	if (form.value.area.length === locations.value.length){
		form.value.area = ['Toàn quốc'];
	}
    const data = {
      tax_number: form.value.tax_number,
      introduction: form.value.introduction,
      link_website: form.value.link_website,
      field: form.value.field.join(','), 
      area: form.value.area.join(','), 
    };

    try {
      const response = await axios.post(`${import.meta.env.VITE_API_URL}/api/saveBusinessProfile`, data, { withCredentials: true });
	  toast.success('Tài khoản của bạn đã được tạo thành công!');
	  await axios.post(`${import.meta.env.VITE_API_URL}/api/postBusinessImages`, formData, { 
		headers: { 'Content-Type': 'multipart/form-data' },
		withCredentials: true 
	  });
      console.log(response.data.message);
      router.push({ name: 'business-dashboard' });
    } catch (error) {
	  toast.error('Đã xảy ra lỗi khi tạo tài khoản của bạn. Vui lòng thử lại sau!');
      console.error('Error saving Business profile:', error.response?.data?.error || error.message);

    }
  }
};

const toggle = () => {
    if (selectAllLocations.value) {
        form.value.area = [];
    } else {
        form.value.area = locations.value.slice();
    }
	console.log('Selected locations:', form.value.area);
};

const selectAllLocations = computed(() => {
    return form.value.area.length === locations.value.length;
});

const selectSomeLocations = computed(() => {
    return form.value.area.length > 0 && form.value.area.length < locations.value.length;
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

.error-message {
	font-size: 12px;
	color: #B00020;
	padding-top: 6px;
}

</style>