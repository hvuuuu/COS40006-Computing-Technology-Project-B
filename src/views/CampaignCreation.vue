<script setup>
import { ref, onMounted, computed } from "vue";
import { useRouter } from 'vue-router';
import { useToast } from 'vue-toastification';
import axios from 'axios';
import BusinessHeader from '@/components/BusinessHeader.vue';
import Footer from '@/components/Footer.vue';
import avatarIcon from '@/assets/image-icon.png';

const router = useRouter();
const toast = useToast();
const campaignImage = ref(avatarIcon);
const formData = new FormData();
const fileName = ref('');
const fileError = ref('');
const business_id = ref(null);
const new_campaign_id = ref(null);
const userName = ref('');
const email = ref('');

const form = ref({
    campaignName: '',
    industry: [],
    platform: [],
    location: [],
    candidateCount: null,
    followerCount: [],
    payment: '',
    description: '',
    milestones: [
        { name: '', startDate: '', endDate: '' }
    ]
});

const errors = ref({
    fileError: '',
    campaignName: '',
    industry: '',
    platform: '',
    location: '',
    candidateCount: '',
    followerCount: '',
    payment: '',
	avatar_image: '',
    description: '',
    milestones: [{}]
});

const industries = ref([
	{ id: 1, name: "Du lịch" },
	{ id: 2, name: "Thể thao" },
	{ id: 3, name: "Ẩm thực" },
	{ id: 4, name: "Công nghệ" },
	{ id: 5, name: "Mỹ phẩm" },
	{ id: 6, name: "Tiêu dùng" },
	{ id: 7, name: "Thời trang" }

]);

const platforms = ref([
    { id: 1, name: 'TikTok' },
    { id: 2, name: 'Facebook' },
    { id: 3, name: 'Instagram' },
    { id: 4, name: 'Youtube' }
]);

const locations = ref(['Hà Nội', 'Sài Gòn', 'Đà Nẵng', 'Cần Thơ']);

const followerCounts = ref([
    { id: 1, name: '5K+' },
    { id: 2, name: '50K+' },
    { id: 3, name: '100K+' },
    { id: 4, name: '500K+' },
    { id: 5, name: '1M+' }
]);

const removeQuotes = (value) => {
    if (Array.isArray(value)) {
        return value.join(', ');
    }
    return value;
};

const removeQuotationMarks = (value) => {
	return value.replace(/['"]+/g, '');
};

onMounted(async () => {
  try {
    const response = await axios.get(`${import.meta.env.VITE_API_URL}/api/user-info`, {
      withCredentials: true,
    });
    const user = response.data.user;
    business_id.value = user.id;
    userName.value = user.businessName || 'Business';
    email.value = user.email;
	await getLastCampaignId(); 
  } catch (error) {
    console.error('Error fetching user info:', error);
    router.push('/login');
  }
});

const validateForm = () => {
	let isValid = true;
	Object.keys(errors.value).forEach(key => errors.value[key] = '');  // Reset errors

	if (!form.value.campaignName) {
		errors.value.campaignName = 'Vui lòng nhập tên chiến dịch';
		isValid = false;
	}
	if (!form.value.industry.length) {
		errors.value.industry = 'Vui lòng chọn ngành';
		isValid = false;
	}
	if (!form.value.platform.length) {
		errors.value.platform = 'Vui lòng chọn nền tảng';
		isValid = false;
	}
	if (!form.value.location.length) {
		errors.value.location = 'Vui lòng chọn địa điểm';
		isValid = false;
	}
	if (!form.value.followerCount.length) {
		errors.value.followerCount = 'Vui lòng chọn lượng người theo dõi';
		isValid = false;
	}
	if (!form.value.candidateCount) {
		errors.value.candidateCount = 'Vui lòng nhập số lượng ứng viên';
		isValid = false;
	}
	if (campaignImage.value === avatarIcon) {
		errors.value.avatar_image = 'Vui lòng tải lên hình ảnh';
		isValid = false;
	}
	if (!form.value.payment) {
		errors.value.payment = 'Vui lòng nhập phương thức thanh toán';
		isValid = false;
	}
	if (!form.value.description) {
		errors.value.description = 'Vui lòng nhập mô tả';
		isValid = false;
	}
	form.value.milestones.forEach((milestone, index) => {
		if (!milestone.name.trim()) {
		errors.value.milestones[index] = errors.value.milestones[index] || {};
		errors.value.milestones[index].name = 'Vui lòng nhập tên mốc';
		isValid = false;
		}
		if (!milestone.startDate) {
		errors.value.milestones[index] = errors.value.milestones[index] || {};
		errors.value.milestones[index].startDate = 'Vui lòng chọn ngày bắt đầu';
		isValid = false;
		}
		if (!milestone.endDate) {
		errors.value.milestones[index] = errors.value.milestones[index] || {};
		errors.value.milestones[index].endDate = 'Vui lòng chọn ngày kết thúc';
		isValid = false;
		}
		if (milestone.startDate && milestone.endDate && milestone.startDate > milestone.endDate) {
		errors.value.milestones[index] = errors.value.milestones[index] || {};
		errors.value.milestones[index].endDate = 'Ngày kết thúc phải sau ngày bắt đầu';
		isValid = false;
		}
	});

	return isValid;
};

const submitForm = async () => {
	if (validateForm()) {
	form.value.industry = removeQuotes(form.value.industry);
	form.value.platform = removeQuotes(form.value.platform);
	if (form.value.location.length === locations.value.length) {
		form.value.location = ["Toàn quốc"];
	}
	form.value.location = removeQuotes(form.value.location);
	form.value.followerCount = removeQuotes(form.value.followerCount);
	form.value.description = removeQuotationMarks(form.value.description);
	console.log('Industry data:', form.value.industry);
	console.log('Platform data:', form.value.platform);
	console.log('Location data:', form.value.location);
	console.log('Follower count data:', form.value.followerCount);
		try {
			const response = await axios.post(`${import.meta.env.VITE_API_URL}/api/campaigns`, {
				business_id: business_id.value,
				campaignName: form.value.campaignName,
				industry: form.value.industry,
				platform: form.value.platform,
				location: form.value.location,
				candidateCount: form.value.candidateCount,
				followerCount: form.value.followerCount,
				payment: form.value.payment,
				description: form.value.description,
				milestones: form.value.milestones
			}, {
				withCredentials: true,
			});
			console.log('Campaign created:', response.data);
			await getLastCampaignId(); // Fetch the latest campaign ID after creating the campaign
			await axios.post(`${import.meta.env.VITE_API_URL}/api/postCampaignImages/${new_campaign_id.value}`, formData, { 
		headers: { 'Content-Type': 'multipart/form-data' },
		withCredentials: true 
	});
			toast.success('Tạo chiến dịch thành công.');
			router.push('/business-dashboard');
		} catch (error) {
			console.error('Error creating campaign:', error.response.data);
			toast.error('Tạo chiến dịch thất bại. Vui lòng thử lại.');
		}
	}
};

const toggle = () => {
    if (selectAllLocations.value) {
        form.value.location = [];
    } else {
        form.value.location = locations.value.slice();
    }
	console.log('Selected locations:', form.value.location);
};

const selectAllLocations = computed(() => {
    return form.value.location.length === locations.value.length;
});

const selectSomeLocations = computed(() => {
    return form.value.location.length > 0 && form.value.location.length < locations.value.length;
});

const addMilestone = () => {
    form.value.milestones.push({ name: '', startDate: '', endDate: '' });
    errors.value.milestones.push({});
};

const deleteMilestone = (index) => {
    form.value.milestones.splice(index, 1);
    errors.value.milestones.splice(index, 1);
};

const handleFileDrop = (event) => {
    const files = event.dataTransfer.files;
    if (files.length) updateCampaignImage(files[0]);
};

const handleFileChange = (event) => {
    const files = event.target.files;
    if (files.length) updateCampaignImage(files[0]);
};

const updateCampaignImage = (file) => {
    fileError.value = '';
    if (!file.type.startsWith('image/')) {
        fileError.value = 'Vui lòng tải lên một tệp hình ảnh';
        fileName.value = '';
        campaignImage.value = avatarIcon;
        return;
    }
    const reader = new FileReader();
    reader.onload = (e) => {
        campaignImage.value = e.target.result;
        fileName.value = '✅';
		formData.append('avatar_image', file);
		errors.value.avatar_image = ''; // Clear error message
    };
    reader.readAsDataURL(file);
};

const getLastCampaignId = async () => {
	try {
		const response = await axios.get(`${import.meta.env.VITE_API_URL}/api/allCampaigns`, {
			withCredentials: true,
		});
		const campaigns = response.data;
		if (campaigns.length > 0) {
			const lastCampaign = campaigns.reduce((prev, current) => (prev.campaign_id > current.campaign_id) ? prev : current);
			new_campaign_id.value = lastCampaign.campaign_id;
		} else {
			new_campaign_id.value = 1; // If no campaigns exist, start with ID 1
		}
		console.log('New campaign ID:', new_campaign_id.value);
	} catch (error) {
		console.error('Error fetching last campaign ID:', error);
		new_campaign_id.value = null;
	}
};

</script>
<template>
	<BusinessHeader :business_id="business_id" :business_name="userName" :email="email"/>
	<div class="campaign-creation">
		<h2 class="page-title">Tạo chiến dịch mới</h2>
		<form class="campaign-form" @submit.prevent="submitForm">
			<v-row class="my-4 pl-4 w-100" style="height: 150px;">
				<v-col cols="4" class="px-0" style="height: 150px;">
					<img 
						:src="campaignImage" 
						:width="240" :height="150"
						cover
						alt="Campaign Picture"
						class="campaign-icon"  
					/>
				</v-col>
				<v-col cols="8" class="px-0" style="height: 150px;">
					<div 
						class="file-input-container ma-0" 
						@dragover.prevent
						@dragenter.prevent
						@drop.prevent="handleFileDrop"
						:error="!!errors.avatar_image"
						:error-messages="errors.avatar_image"
						style="height: 150px;"
					>
						<label for="avatar_image" class="file-label">
							<template v-if="!fileName">
								<img src="@/assets/file-upload.png" alt="Upload Icon" class="upload-icon">
								<span class="text-container">
									<span class="highlight-text">Ấn để tải ảnh lên</span> hoặc kéo vào
								</span>
							</template>
							<template v-else>
								<span class="file-name font-weight-bold">{{ fileName }}</span>
							</template>
						</label>
						<input type="file" id="avatar_image" class="file-input" accept="image/*" @change="handleFileChange">
					</div>
					<div class="file-error-container text-center">
						<span v-if="errors.avatar_image" class="error-message">{{ errors.avatar_image }}</span>
					</div>
				</v-col>
			</v-row>
			<div class="form-grid mt-15">
				<div class="form-column">
					<div class="form-group">
						<label for="campaignName" class="form-label">Tên chiến dịch</label>
						<input
						type="text"
						id="campaignName"
						v-model="form.campaignName"
						class="form-input"
						placeholder="Nhập tên chiến dịch"
						/>
						<span v-if="errors.campaignName" class="error-message">{{ errors.campaignName }}</span>
					</div>
					<div class="form-group">
						<label for="industry" class="form-label">Chọn ngành</label>
						<v-select
							v-model="form.industry"
							:items="industries"
							item-title="name"
							item-value="name"
							multiple
							class="custom-select"
							label="Lĩnh vực"
							variant="outlined"
							single-line
							bg-color="white"
						></v-select>
						<span v-if="errors.industry" class="error-message">{{ errors.industry }}</span>
					</div>
					<div class="form-group">
						<label for="platform" class="form-label">Chọn nền tảng</label>
						<v-select
							v-model="form.platform"
							:items="platforms"
							item-title="name"
							item-value="name"
							multiple
							single-line
							class="custom-select"
							label="Nền tảng"
							variant="outlined"
							bg-color="white"
						></v-select>
						<span v-if="errors.platform" class="error-message">{{ errors.platform }}</span>
					</div>
				</div>
				<div class="form-column">
					<div class="form-group">
						<label for="candidateCount" class="form-label">Số lượng ứng viên</label>
						<input
						type="number"
						id="candidateCount"
						v-model.number="form.candidateCount"
						class="form-input"
						placeholder="Nhập số ứng viên"
						min="1"
						/>
						<span v-if="errors.candidateCount" class="error-message">{{ errors.candidateCount }}</span>
					</div>
					<div class="form-group">
						<label for="location" class="form-label">Chọn địa điểm</label>
						<v-select
							v-model="form.location"
							:items="locations"
							item-title="name"
							item-value="name"
							multiple
							single-line
							class="custom-select"
							label="Địa điểm"
							variant="outlined"
							bg-color="white"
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
						<span v-if="errors.location" class="error-message">{{ errors.location }}</span>
					</div>
					<div class="form-group">
						<label for="followerCount" class="form-label">Yêu cầu ứng viên</label>
						<v-select
							v-model="form.followerCount"
							:items="followerCounts"
							item-title="name"
							item-value="name"
							class="custom-select"
							multiple
							single-line
							label="Lượng người theo dõi"
							variant="outlined"
							bg-color="white"
							@change="handleMultipleSelection('followerCount', $event)"
							></v-select>
						<span v-if="errors.followerCount" class="error-message">{{ errors.followerCount }}</span>
					</div>
				</div>
			</div>
			<section class="description-section">
				<h3 class="section-title">Thưởng / Thù lao</h3>
				<div class="description-form">
				<div class="form-group">
					<textarea
					id="payment"
					v-model="form.payment"
					class="form-textarea"
					placeholder="Tiền mặt, voucher, hiện vật,..."
					></textarea>
					<span v-if="errors.payment" class="error-message">{{ errors.payment }}</span>
				</div>
				</div>
			</section>
			<section class="timeline-section">
				<h3 class="section-title">Mốc thời gian</h3>
				<div v-for="(milestone, index) in form.milestones" :key="index" class="timeline-form">
				<div class="form-group">
					<label :for="'milestoneName' + index" class="form-label">Mốc {{ index + 1 }}</label>
					<input
					type="text"
					:id="'milestoneName' + index"
					v-model="milestone.name"
					class="form-input"
					placeholder="Nhập tên mốc"
					/>
					<span v-if="errors.milestones[index]?.name" class="error-message">{{ errors.milestones[index].name }}</span>
				</div>
				<div class="form-group">
					<label :for="'startDate' + index" class="form-label">Ngày bắt đầu</label>
					<input
					type="date"
					:id="'startDate' + index"
					v-model="milestone.startDate"
					class="form-input"
					/>
					<span v-if="errors.milestones[index]?.startDate" class="error-message">{{ errors.milestones[index].startDate }}</span>
				</div>
				<div class="form-group">
					<label :for="'endDate' + index" class="form-label">Ngày kết thúc</label>
					<input
					type="date"
					:id="'endDate' + index"
					v-model="milestone.endDate"
					class="form-input"
					/>
					<span v-if="errors.milestones[index]?.endDate" class="error-message">{{ errors.milestones[index].endDate }}</span>
				</div>
				<button v-if="index > 0" type="button" class="btn1 btn-danger" @click="deleteMilestone(index)">-</button>
				</div>
			</section>
			<div class="divider">
				<hr class="divider-line" />
				<button type="button" class="add-milestone-btn" @click="addMilestone" aria-label="Add milestone">
				<img src="https://d29fhpw069ctt2.cloudfront.net/icon/image/37950/preview.svg" alt="" class="add-icon" />
				</button>
				<hr class="divider-line" />
			</div>
			<section class="description-section">
				<h3 class="section-title">Mô tả chiến dịch</h3>
				<div class="description-form">
				<div class="form-group">
					<textarea
					id="description"
					v-model="form.description"
					class="form-textarea"
					placeholder="Mô tả chi tiết..."
					></textarea>
					<span v-if="errors.description" class="error-message">{{ errors.description }}</span>
				</div>
				</div>
			</section>
			<div class="form-actions">
				<button type="reset" class="btn btn-secondary" @click="cancelForm">Hủy</button>
				<button type="submit" class="btn btn-primary">Tạo chiến dịch</button>
			</div>
		</form>
	</div>
	<Footer />
</template>
<style scoped>
.campaign-creation {
  background-color: #fff;
  display: flex;
  flex-direction: column;
  align-items: center;
  font-family: Inter, sans-serif;
  padding: 50px 20px;
}

.page-title {
  color: #535862;
  font-size: 32px;
  font-weight: 600;
  margin-bottom: 44px;
}

.campaign-form {
  width: 100%;
  max-width: 1200px;
}

.form-grid {
  display: flex;
  gap: 20px;
  margin-bottom: 25px;
}

.form-column {
  flex: 1;
}

.form-group {
  margin-bottom: 18px;
}

.form-label {
  display: block;
  color: #414651;
  font-weight: 600;
  margin-bottom: 9px;
}

.form-input,
.form-select,
.form-textarea {
  width: 100%;
  padding: 14px 14px;
  border: 1px solid #d5d7da;
  border-radius: 8px;
  font-size: 16px;
  color: #181d27;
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
  min-height: 80%;
  width: 100%;
  margin-bottom: 25px;
}

.file-label {
  display: flex;
  align-items: center;
  gap: 8px;
}

.file-input {
  display: none;
}

.campaign-icon {
  width: 80%;
  min-height: 80%; 
  border-radius: 5px;
  object-fit: cover; 
}

.upload-icon {
  max-width: 24px;
  max-height: 24px;
}

.highlight-text {
  color: #3F63B5;
  font-weight: bold;
}

:deep(.custom-select) {
  .v-input__control {
    min-height: unset;
  }

  .v-field {
    border-radius: 8px;
    border: 1px solid #d5d7da;
    background-color: white;
    margin-bottom: -20px;
  }

  .v-field__input {
    padding: 10px 14px;
    font-size: 16px;
    color: #181d27;
  }

  .v-field__outline {
    --v-field-border-opacity: 0;
  }

  .v-field__overlay {
    background-color: transparent;
  }

  .v-field.v-field--variant-outlined .v-field__outline {
    border-color: transparent;
  }

  .v-text-field__placeholder {
    color: rgba(0, 0, 0, 1);
  }
}

.timeline-section,
.description-section {
  margin-bottom: 16px;
}

.section-title {
  color: #000;
  font-size: 16px;
  font-weight: 600;
  margin-bottom: 19px;
}

.timeline-form {
  display: flex;
  align-items: center;
  gap: 12rem;
}

.divider {
  display: flex;
  align-items: center;
  margin: 16px 0;
}

.divider-line {
  flex-grow: 1;
  border: none;
  border-top: 1px solid #000;
}

.add-milestone-btn {
  background: none;
  border: none;
  cursor: pointer;
  padding: 0;
  margin: 0 10px;
}

.add-icon {
  width: 25px;
  height: 25px;
}

.error-message {
  color: red;
  font-size: 12px;
  margin-top: 5px;
}

.btn1 {
  display: inline-flex;
  align-items: center;
  justify-content: center;
  width: 30px;
  height: 30px;
  border-radius: 50%;
  background: none;
  color: #535862;
  font-size: 28px;
  border: solid 2px #535862;
  cursor: pointer;
}

.form-textarea {
  min-height: 128px;
  resize: vertical;
}

.form-actions {
  display: flex;
  justify-content: center;
  gap: 60px;
  margin-top: 42px;
}

.btn {
  font-size: 18px;
  font-weight: 600;
  padding: 1.5rem;
  border-radius: 8px;
  border: 1px solid #c6e6ff;
  cursor: pointer;
  min-width: 200px;
  text-align: center;
}

.btn-secondary {
  background-color: #fff;
  color: #000;
}

.btn-primary {
  background-color: #3F63B5;
  color: #fff;
}

@media (max-width: 991px) {
  .form-grid,
  .timeline-form {
    flex-direction: column;
  }

  .form-actions {
    flex-direction: column;
    align-items: stretch;
  }

  .btn {
    width: 100%;
  }
}
</style>