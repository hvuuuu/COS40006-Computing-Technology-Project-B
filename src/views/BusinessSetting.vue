<template>
    <BusinessHeader />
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

			<v-row justify="center">
				<v-col cols="6" class="py-0 mt-3">
					<label for="businessName" class="v-label mb-3">Tên doanh nghiệp</label>
					<v-text-field
					id="businessName"
					placeholder="Điền tên doanh nghiệp"
					v-model="form.business_name"
					variant="outlined"
					density="comfortable"
					:error="!!errors.business_name"
					:error-messages="errors.business_name"
					></v-text-field>
				</v-col>
				<v-col cols="6" class="py-0 mt-3">
					<label for="Email" class="v-label mb-3">Email</label>
					<v-text-field
					id="Email"
					placeholder="Email"
					v-model="form.email"
					variant="outlined"
					density="comfortable"
					:error="!!errors.email"
					:error-messages="errors.email"
					></v-text-field>
				</v-col>
			</v-row>
	
			<v-row justify="center">
				<v-col cols="6" class="py-0 mt-2">
					<label for="tax_number" class="v-label mb-3">Mã số thuế</label>
					<v-text-field
						id="tax_number"
						placeholder="Mã số thuế"
						v-model="form.tax_number"
						variant="outlined"
						density="comfortable"
						:error="!!errors.tax_number"
						:error-messages="errors.tax_number"
						readonly
					></v-text-field>
				</v-col>
				<v-col cols="6" class="py-0 mt-2">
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

			<v-row justify="center">
				<v-col cols="6" class="py-0 mt-2">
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
				<v-col cols="6" class="py-0 mt-2">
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


			<v-row justify="center">
				<v-col cols="6" class="py-0 mt-2">
					<label for="phone" class="v-label mb-3">Số điện thoại</label>
					<v-text-field
					id="phone"
					v-model="form.phone_number"
					placeholder="Số điện thoại"
					variant="outlined"
					density="comfortable"
					:error="!!errors.phone_number"
					:error-messages="errors.phone_number"
					></v-text-field>
				</v-col><v-col cols="6">
				</v-col>
			</v-row>
	
			<v-row dense >
				<v-col cols="12" class="py-0 mt-3">
					<label for="bio" class="v-label mb-3">Giới thiệu</label>
					<v-textarea
					id="bio"
					placeholder="Giới thiệu doanh nghiệp"
					v-model="form.introduction"
					variant="outlined"
					density="comfortable"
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
import { ref, onMounted, computed } from 'vue';
import { useRouter, useRoute } from 'vue-router';
import { useToast } from "vue-toastification"; 
import axios from 'axios';
import BusinessHeader from '@/components/BusinessHeader.vue';
import avatarIcon from '@/assets/avatar-icon.png';

const route = useRoute();
const router = useRouter();
const toast = useToast();
const formData = new FormData();

const form = ref({
	business_name: '',
	email: '',
	phone_number: '',
	tax_number: '',  
	link_website: '', 
	field: [],
	area: [],
	avatar_image: '',
	background_image: '',
});

const errors = ref({
	business_name: '', 
	email: '',
	phone_number: '',
	tax_number: '',
	link_website: '',
	field: '',
	area: '',
	introduction: ''
});

const profileImage = ref(avatarIcon);
const fileName = ref('');
const fileError = ref('');
const backgroundFileName = ref('');
const backgroundFileError = ref('');
const business_id = ref(null)
const field = ref(["Du lịch", "Thể thao", "Ẩm thực", "Công nghệ", "Mỹ phẩm", "Tiêu dùng", "Thời trang"]);
const locations = ref(['Hà Nội', 'Sài Gòn', 'Đà Nẵng', 'Cần Thơ']);

onMounted(async () => {
	try {
		const response = await axios.get(
			`${import.meta.env.VITE_API_URL}/api/business/setting`, { withCredentials: true }
		);
		business_id.value = response.data.business_id;
		const imageResponse = await axios.get(`${import.meta.env.VITE_API_URL}/api/getBusinessImages/${business_id.value}`, {
			withCredentials: true,
		});
		const data = response.data;
		const images = imageResponse.data;

		form.value = {
			business_name: data.business_name || '',
			email: data.email || '',
			phone_number: data.phone_number || '',
			tax_number: data.tax_number || '',
			link_website: data.link_website || '',
			field: data.field ? data.field.split(',') : [],
			area: data.area ? data.area.split(',') : [],
			avatar_image: images.avatarUrl || '',
			introduction: data.introduction || '',
		};
		if (form.value.area.includes('Toàn quốc')) {
			form.value.area = locations.value.slice();
		}

		// Update profile and background images if they exist
		profileImage.value = images.avatarUrl || avatarIcon;
	} catch (error) {
		console.error('Error fetching business profile:', error);
	}
});

const validateForm = async () => {
	let isValid = true;
	Object.keys(errors.value).forEach(key => errors.value[key] = '');

	if (!form.value.business_name || form.value.business_name.trim() === '') {
	errors.value.business_name = 'Vui lòng điền tên doanh nghiệp'; 
	isValid = false;
	}
	if (!form.value.email || !/^[\w-.]+@([\w-]+\.)+[\w-]{2,4}$/.test(form.value.email)) {
		errors.value.email = 'Vui lòng nhập email hợp lệ';
		isValid = false;
	}

	if (!form.value.phone_number || !/^\d{10,11}$/.test(form.value.phone_number)) {
		errors.value.phone_number = 'Số điện thoại phải gồm 10-11 chữ số.';
		isValid = false;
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

	return isValid;
};

const submit = async () => {
	const isValid = await validateForm();
	if (formData.has('avatar_image') || formData.has('background_image')) {
		await axios.post(`${import.meta.env.VITE_API_URL}/api/postBusinessImages`, formData, { 
			headers: { 'Content-Type': 'multipart/form-data' },
			withCredentials: true 
		});
	}
	if (isValid) {
		if (form.value.area.length === locations.value.length){
			form.value.area = ['Toàn quốc'];
		}
		const data = {
			business_name: form.value.business_name,
			email: form.value.email,
			phone_number: form.value.phone_number,
			tax_number: form.value.tax_number,
			introduction: form.value.introduction,
			profile_picture: form.value.profile_picture,
			field: form.value.field.join(','), 
			area: form.value.area.join(','), 
			link_website: form.value.link_website
		};

		console.log('Submitting data:', data); 

		try {
			const response = await axios.put(`${import.meta.env.VITE_API_URL}/api/business/profile/update`, data, {
			withCredentials: true
			});
			console.log(response.data.message);
			toast.success('Cập nhật thông tin thành công.');
			router.push('/business-profile');
		} catch (error) {
			console.error('Error updating profile:', error.response?.data?.error || error.message);
			toast.error('Cập nhật thông tin thất bại. Vui lòng thử lại.');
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

const handleMultipleSelection = (type, event) => {
	if (type === 'area') {
		form.value.area = event;
		errors.value.area = '';
	} else if (type === 'field') {
		form.value.field = event;
		errors.value.field = '';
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

</style>