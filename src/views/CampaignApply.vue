<script setup>
import InfluencerHeader from '@/components/InfluencerHeader.vue';
import Footer from '@/components/Footer.vue';
import { ref, computed } from 'vue';
import { useRoute, useRouter } from 'vue-router';
import { useToast } from 'vue-toastification';
import axios from 'axios';

const route = useRoute();
const router = useRouter();
const toast = useToast();
const formData = new FormData();
const campaign_id = ref(route.params.id);
const influencer_id = ref(route.params.iid);
const locations = ref(['Hà Nội', 'Sài Gòn', 'Đà Nẵng', 'Cần Thơ']);
const fileName = ref('');
const fileError = ref('');
const cv = ref(null);
const avatarIcon = '@/assets/avatar-icon.png'; 
const form = ref({
    coverLetter: '',
    work_location: [],
});
const errors = ref({
    coverLetter: '',
    work_location: '',
    cv: '',
});


const validateForm = () => {
    let isValid = true;
    Object.keys(errors.value).forEach(key => errors.value[key] = '');  // Reset errors

    if (!form.value.coverLetter) {
        errors.value.coverLetter = 'Vui lòng nhập lý do bạn muốn ứng tuyển vào chiến dịch';
        isValid = false;
    }
    if (!form.value.work_location) {
        errors.value.work_location = 'Vui lòng chọn phạm vi hoạt động';
        isValid = false;
    }
    if (!cv.value) {
        fileError.value = 'Vui lòng tải lên hồ sơ công việc';
        isValid = false;
    }

    return isValid;  
}
const submit = async () => {
    if (validateForm()) {
        if (form.value.work_location.length === locations.value.length){
            form.value.work_location = ['Toàn quốc'];
        }
        const data = {
            coverLetter: form.value.coverLetter,
            area: form.value.work_location,
            campaign_id: campaign_id.value,
            influencer_id: influencer_id.value,
        };
        console.log(data);
        try {
            const response = await axios.post(`${import.meta.env.VITE_API_URL}/api/applyCampaign`, data);
            await axios.post(`${import.meta.env.VITE_API_URL}/api/postInfluencerCV/${campaign_id.value}`, formData, { 
                headers: { 'Content-Type': 'multipart/form-data' },
                withCredentials: true 
            });
            console.log('Application submitted:', response.data);
            toast.success('Ứng tuyển thành công.');
            router.push('/campaign-search');
        } catch (error) {
            console.error('Error submitting application:', error);
            if (error.response && error.response.data && error.response.data.error === 'AAE_01') {
                toast.error('Ứng viên đã ứng tuyển cho chiến dịch này.');
            } else {
                toast.error('Đã có lỗi xảy ra. Vui lòng thử lại.');
            }
        }
    }
}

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
    if (files.length) updateProfilePDF(files[0]);
};

const handleFileChange = (event) => {
    const files = event.target.files;
    if (files.length) updateProfilePDF(files[0]);
};

const updateProfilePDF = (file) => {
    fileError.value = '';

    if (file.type !== 'application/pdf') {
        fileError.value = 'Vui lòng tải lên một tệp PDF';
        fileName.value = '';
        return;
    }

    const reader = new FileReader();
    reader.onload = (e) => {
        cv.value = file;
        fileName.value = '✅'; 
        formData.append('cv', file);
    };
    reader.readAsDataURL(file);
};
</script>
<template>
    <InfluencerHeader />
    <v-container class="py-10 px-16 d-flex flex-column" fluid>
        <p class="text-h5 font-weight-bold mb-2">Thông tin ứng tuyển</p>
        <div class="d-flex flex-row mt-15">
            <div class="d-flex flex-column w-50 pr-8">
                <p class="text-medium-emphasis font-weight-bold mt-4">Cover Letter (Thư xin việc)</p>
                <v-textarea 
                    class="mt-3" 
                    id="coverLetter" 
                    variant="outlined" 
                    rows="5" 
                    label="Lý do bạn muốn ứng tuyển vào chiến dịch" density="comfortable"
                    v-model="form.coverLetter"
                    :error-messages="errors.coverLetter">
                </v-textarea>
                <p class="text-medium-emphasis font-weight-bold mt-4">Phạm vi hoạt động</p>
                <v-select
                v-model="form.work_location"
                :items="locations"
                item-title="name"
                item-value="name"
                multiple
                single-line
                class="custom-select mt-3"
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
            <div class="d-flex flex-column w-50 pl-8">
                <p class="text-medium-emphasis font-weight-bold mt-4">Hồ sơ công việc</p>
                <div 
                    class="file-input-container mt-3" 
                    @dragover.prevent
                    @dragenter.prevent
                    @drop.prevent="handleFileDrop"
                >
                    <label for="cv" class="file-label">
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
                    <input type="file" id="cv" class="file-input" accept="" @change="handleFileChange">
                </div>
                <div class="file-error-container d-flex mt-3">
                    <span v-if="fileError" class="error-text text-red pl-4 text-body-2">{{ fileError }}</span>
                </div>
            </div>
        </div>
        <div class="d-flex justify-center mt-15 mb-15 ">
            <div class="w-25 px-15">
                <v-btn type="submit" class="text-none mt-10 pa-10" size="x-large" density="comfortable" variant="outlined" href="/campaign-search" block>Hủy</v-btn>
            </div>
            <div class="w-25 px-15">
                <v-btn type="submit" class="text-none mt-10 pa-10" color="#3F63B5" size="x-large" density="comfortable" variant="elevated" @click="submit" block>Ứng tuyển</v-btn>
            </div>
        </div>
    </v-container>
    <Footer />
</template>
<style scoped>
@import url("https://fonts.googleapis.com/css2?family=Inter:ital,opsz,wght@0,14..32,100..900;1,14..32,100..900&family=Oleo+Script:wght@400;700&display=swap");

.v-container {
    font-family: 'Inter';
}

.v-container p {
    color: #414651;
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
</style>