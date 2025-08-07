<script setup>
import { ref, onMounted, computed } from "vue";
import { useRoute, useRouter } from 'vue-router';
import axios from 'axios';
import Footer from "@/components/Footer.vue";
import { useToast } from 'vue-toastification';
import { useDate } from 'vuetify';
import BusinessHeader from "@/components/BusinessHeader.vue";
import InfluencerHeader from "@/components/InfluencerHeader.vue";

const route = useRoute();
const router = useRouter();
const toast = useToast();
const campaignId = ref(route.params.id ?? null);
const reportUrl = ref(null);
const business_id = ref(route.params.bid ?? null);
const formData = new FormData();
const report = ref(null);
const tasks = ref([]);
const milestones = ref([]);
const colors = ['#3f63b5', '#ac66b9', '#f36ea1', '#ff8f7e', '#ffc264'];
const dialog = ref(false);
const taskDialog = ref(false);
const selectedTask = ref({
  title: '',
  description: '',
  date_deadline: '',
  time_deadline: '',
  campaign_id: campaignId.value,
  business_id: business_id.value,
  color: '#f28b82',
  link: '',
  media: null,
});
const newTask = ref({
  title: '',
  description: '',
  date_deadline: '',
  time_deadline: '',
  campaign_id: campaignId.value,
  business_id: business_id.value,
  color: '#f28b82',
});
const type = ref('month');
const types = ref(['month', 'week', 'day']);
const value = ref([new Date()]);
const events = ref([]);
const kols = ref([]);
const showEndCampaignDialog = ref(false);
const user = ref(null);
const acceptedApplications = ref([]);
const loading = ref(false);
const error = ref(null);

const currentMonthYear = computed(() => {
  const date = value.value[0] || new Date();
  return date.toLocaleString('default', { month: 'long', year: 'numeric' });
});

onMounted(async () => {
  if (!campaignId.value || !business_id.value) {
    console.error('Missing required parameters');
    router.push('/error');
    return;
  }

  try {
    await getUser();
    await getTasks();
    await fetchAcceptedApplications();
    await fetchMilestones();
    updateEvents();
  } catch (error) {
    console.error('Error in initialization:', error);
    router.push('/error');
  }
});

const endCampaign = async () => {
  try {
    await axios.delete(`${import.meta.env.VITE_API_URL}/api/campaigns/${campaignId.value}`);
    router.push('/business-dashboard');
    toast.success('Xoá chiến dịch thành công.');
  } catch (error) {
    console.error('Error ending campaign:', error);
  }
};


const getUser = async () => {
  try {
    const response = await axios.get(`${import.meta.env.VITE_API_URL}/api/check-session`, {
      withCredentials: true,
    });
    user.value = response.data.user;
  } catch (error) {
    console.error('Error fetching user:', error);
  }
};

const fetchAcceptedApplications = async () => {
  try {
    loading.value = true;
    const response = await axios.get(`${import.meta.env.VITE_API_URL}/api/active/${campaignId.value}`);
    acceptedApplications.value = response.data.data;
    console.log('API Response:', response.data);
    kols.value = acceptedApplications.value.map(application => ({
      id: application.application_id,
      nickname: application.nick_name,
      color: '#3399ff',
    }));
  } catch (err) {
    console.error('Error:', err);
    error.value = 'Failed to load applications';
  } finally {
    loading.value = false;
  }
};

const formatDate = (dateTime) => {
  if (!dateTime) return '';
  const date = new Date(dateTime);
  const options = { year: 'numeric', month: 'long', day: 'numeric' };
  return date.toLocaleDateString(undefined, options);
};

const formatTime = (dateTime) => {
  if (!dateTime) return '';
  const date = new Date(dateTime);
  const options = { hour: '2-digit', minute: '2-digit' };
  return date.toLocaleTimeString(undefined, options);
};

const getTasks = async () => {
  try {
    const response = await axios.get(`${import.meta.env.VITE_API_URL}/api/tasks/${campaignId.value}`, {
      withCredentials: true,
    });
    tasks.value = response.data.map((task, index) => ({
      ...task,
      color: colors[index % colors.length],
    }));
    updateKOLColors();
    updateEvents();
    console.log('tasks:', tasks.value);
  } catch (error) {
    console.error('Error fetching tasks:', error);
  }
};

const updateKOLColors = () => {
  tasks.value.forEach(task => {
    const kol = kols.value.find(k => k.id === task.influencer_id);
    if (kol) {
      kol.color = task.color;
    }
  });
};

const fetchMilestones = async () => {
  try {
    const response = await axios.get(`${import.meta.env.VITE_API_URL}/api/milestones`, {
      params: { campaign_id: campaignId.value },
      withCredentials: true,
    });
    milestones.value = response.data;
    updateEvents();
  } catch (error) {
    console.error('Error fetching milestones:', error);
  }
};

const updateEvents = () => {
  events.value = [
    // Milestones first
    ...milestones.value.map(milestone => ([
      {
        title: milestone.milestone_title,
        start: new Date(milestone.milestone_start_date),
        end: new Date(milestone.milestone_start_date),
        color: '#2C928E',
        allDay: true,
        type: 'milestone',
        date: milestone.milestone_start_date
      },
      {
        title: milestone.milestone_title,
        start: new Date(milestone.milestone_end_date),
        end: new Date(milestone.milestone_end_date),
        color: '#2C928E',
        allDay: true,
        type: 'milestone',
        date: milestone.milestone_end_date
      }
    ])).flat(),
    // Tasks second
    ...tasks.value.map(task => ({
      id: task.id,
      title: task.title,
      description: task.description,
      time_deadline: task.time_deadline,
      date_deadline: task.date_deadline,
      start: new Date(task.time_deadline),
      end: new Date(task.time_deadline),
      color: task.color,
      allDay: true,
      taskId: task.id,
      type: 'task',
      influencer_id: task.influencer_id,
      business_id: task.business_id,
      campaign_id: task.campaign_id,
    }))
  ];
};

const milestoneDialog = ref(false);
const selectedMilestone = ref({
  title: '',
  date: '',
});

const showMilestoneDetails = (milestone) => {
  selectedMilestone.value = {
    title: milestone.title,
    date: formatDate(milestone.start),
    isStartDate: milestone.date === milestone.start
  };
  milestoneDialog.value = true;
};

const handleFileChange = (event) => {
  const files = event.target.files;
  if (files.length) updateProfilePDF(files[0]);
};

const updateProfilePDF = (file) => {
  const reader = new FileReader();
  reader.onload = (e) => {
    formData.append('report-file', file);
  };
  reader.readAsDataURL(file);
};

const saveReport = async (id, task_name) => {
  try {
    const response = await axios.post(`${import.meta.env.VITE_API_URL}/api/postInfluencerReport/${id}-${task_name}`, formData, {
      headers: { 'Content-Type': 'multipart/form-data' },
      withCredentials: true
    });
    console.log('Report submitted:', response.data);
    toast.success('Báo cáo đã được nộp.');
    setTimeout(() => {
      location.reload();
    }, 1000);
  } catch (error) {
    console.error('Error submitting report:', error);
  }
};

const getEventColor = (event) => {
  return event.color;
};

const handleEventClick = ({ event }) => {
  if (event.type === 'task') {
    const task = tasks.value.find(t => t.id === event.taskId);
    if (task) {
      selectedTask.value = { ...task };
      taskDialog.value = true;
    }
  } else if (event.type === 'milestone') {
    showMilestoneDetails(event);
  }
};

const isBusiness = computed(() => {
  return user.value && user.value.accountType === 'business';
});
const isInfluencer = computed(() => user.value && user.value.accountType === 'influencer');


const showTaskDetails = async (task) => {
  selectedTask.value = {...task};
  taskDialog.value = true;

  try {
    // Clear the previous URL first
    reportUrl.value = null;

    const response = await axios.get(
        `${import.meta.env.VITE_API_URL}/api/getInfluencerReport/${task.campaign_id}/${task.title}`,
        { withCredentials: true }
    );

    // Only set reportUrl if the response contains a valid URL
    if (response.data && response.data.reportUrl && response.data.reportUrl.startsWith('http')) {
      reportUrl.value = response.data.reportUrl;
      console.log('Report URL:', reportUrl.value);
    } else {
      console.log('No valid report URL found');
      reportUrl.value = null;
    }
  } catch (error) {
    // If there's a 404 error, that likely means the file doesn't exist in S3
    if (error.response && error.response.status === 404) {
      console.log('Report not found in S3');
      reportUrl.value = null;
    } else {
      console.error('Error fetching report:', error);
      reportUrl.value = null;
    }
  }
};

const saveTask = async () => {
  try {
    // Validate required fields
    if (!campaignId.value || !business_id.value) {
      toast.error('Campaign ID or Business ID is missing');
      return;
    }

    if (!newTask.value.title || !newTask.value.description) {
      toast.error('Please fill in all required fields');
      return;
    }

    if (!newTask.value.date_deadline || !newTask.value.time_deadline) {
      toast.error('Please select both date and time');
      return;
    }

    const combinedDeadline = `${newTask.value.date_deadline}T${newTask.value.time_deadline}`;
    const taskToSave = {
      ...newTask.value,
      time_deadline: combinedDeadline,
      campaign_id: campaignId.value,
      business_id: business_id.value,
    };

    console.log('Task to save:', taskToSave);

    const response = await axios.post(`${import.meta.env.VITE_API_URL}/api/tasks`, taskToSave);
    const savedTask = {
      ...response.data,
      color: colors[tasks.value.length % colors.length],
    };
    tasks.value.push(savedTask);
    updateEvents();
    dialog.value = false;

    // Reset the form
    newTask.value = {
      title: '',
      description: '',
      date_deadline: '',
      time_deadline: '',
      campaign_id: '',
      business_id: '',
      color: '#f28b82'
    };

    toast.success('Task created successfully');
  } catch (error) {
    console.error('Error saving task:', error);
    toast.error('Failed to save task');
  }
};

</script>

<template>
  <BusinessHeader v-if="isBusiness" />
  <InfluencerHeader v-else-if="isInfluencer" />
  <v-container class="py-8 px-16" fluid>
    <v-row>
      <!-- Sidebar for Tasks and Active KOL -->
      <v-col cols="3" class="d-flex flex-column">
        <v-card class="mb-4 pa-3" outlined>
          <v-card-title class="grey lighten-3 d-flex justify-space-between">
            Tasks
            <v-icon v-if="!isInfluencer" @click="dialog = true">mdi-plus</v-icon>
          </v-card-title>
          <v-list class="px-4">
            <v-list-item
                v-for="task in tasks"
                :key="task.id"
                @click="showTaskDetails(task)"
                class="task-item mb-2"
                :style="{ backgroundColor: task.color }"
            >
              <v-list-item-content>
                <v-list-item-title>{{ task.title }}</v-list-item-title>
                <v-list-item-subtitle>{{ formatDate(task.date_deadline) }}</v-list-item-subtitle>
              </v-list-item-content>
            </v-list-item>
          </v-list>
        </v-card>
        <v-card outlined>
          <v-card-title class="grey lighten-3">Active KOL</v-card-title>
          <v-list class="px-7">
            <v-list-item
                v-for="kol in kols"
                :key="kol.id"
                :style="{ backgroundColor: kol.color }"
                class="kol-item mb-2 rounded"
            >
              <v-list-item-content>{{ kol.nickname }}</v-list-item-content>
            </v-list-item>
          </v-list>
        </v-card>
        <v-spacer></v-spacer>
        <v-list v-if="!isInfluencer" class="d-flex">
          <v-btn type="submit"
            block
            class="text-none text-body-1 font-weight-medium px-5 py-3 mr-2 justify-center"
            size="large"
            variant="outlined"
            color="blue-darken-1" @click="showEndCampaignDialog = true">Kết thúc chiến dịch</v-btn>
        </v-list>
      </v-col>

      <!-- Main Calendar -->
      <v-col cols="9">
        <v-sheet>
          <v-calendar
              ref="calendar"
              v-model="value"
              :type="type"
              :events="events"
              color="getEventColor"
              @event-click="handleEventClick"
          >
            <template v-slot:event="{ event }">
              <div
                  class="custom-event py-2 px-3 mt-1 rounded"
                  :style="{
                  backgroundColor: event.color,
                  borderLeft: event.type === 'milestone' ? '4px solid #1B5E20' : 'none',
                  cursor: event.type === 'task' ? 'pointer' : 'default'
                }"
                  @click.stop="event.type === 'task' ? showTaskDetails(event) : handleEventClick({ event })"
              >
                <v-icon
                    v-if="event.type === 'milestone'"
                    icon="mdi-flag"
                    size="small"
                    class="mr-2"
                    color="white"
                ></v-icon>
                {{ event.title }}
              </div>
            </template>
          </v-calendar>
        </v-sheet>
      </v-col>
    </v-row>
  </v-container>

  <!-- Milestone Details Dialog -->
  <v-dialog v-model="milestoneDialog" max-width="400px">
    <v-card class="popup-card">
      <div class="milestone-header pa-6" :style="{ backgroundColor: '#2C928E' }">
        <v-card-title class="d-flex justify-space-between pa-0">
          <div class="d-flex align-center">
            <v-icon icon="mdi-flag" color="white" size="24" class="mr-3"></v-icon>
            <span class="text-h6 white--text">Cột mốc</span>
          </div>
          <v-btn
              icon="mdi-close"
              variant="text"
              density="comfortable"
              color="white"
              @click="milestoneDialog = false">
          </v-btn>
        </v-card-title>
      </div>
      <v-card-text class="pa-6">
        <div class="mb-4">
          <div class="text-subtitle-2 text-medium-emphasis mb-1">Tên cột mốc:</div>
          <div class="text-h6 font-weight-bold">{{ selectedMilestone.title }}</div>
        </div>
        <div>
          <div class="text-subtitle-2 text-medium-emphasis mb-1">{{ selectedMilestone.isStartDate ? 'Ngày bắt đầu:' : 'Ngày kết thúc:' }}</div>
          <div class="d-flex align-center">
            <v-icon icon="mdi-calendar" color="#2C928E" size="20" class="mr-3"></v-icon>
            <span class="text-subtitle-1 font-weight-medium">{{ selectedMilestone.date }}</span>
          </div>
        </div>
      </v-card-text>
    </v-card>
  </v-dialog>

  <!-- Task Dialog -->
  <v-dialog v-model="dialog" max-width="500px">
    <v-card class="popup-card pa-6">
      <v-card-title class="d-flex justify-center pa-0">
        <span class="headline text-h5 pa-0 text-center">Tạo công việc</span>
      </v-card-title>
      <v-card-text class="px-4 pt-4 py-0">
        <v-container class="task-creation-container pa-0">
          <v-form>
            <p>Tiêu đề</p>
            <v-text-field class="mt-2 mb-4" single-line hide-details="true" variant="outlined" v-model="newTask.title" label="Tiêu đề" required></v-text-field>
            <p>Mô tả</p>
            <v-textarea class="mt-2 mb-4" single-line hide-details="true" variant="outlined" v-model="newTask.description" label="Mô tả công việc" required></v-textarea>
            <p>Thời hạn</p>
            <v-text-field class="mt-2 mb-4" single-line hide-details="true" variant="outlined" v-model="newTask.date_deadline" label="" type="date" required></v-text-field>
            <p>Thời gian</p>
            <v-text-field class="mt-2 mb-4" single-line hide-details="true" variant="outlined" v-model="newTask.time_deadline" label="" type="time" required></v-text-field>
          </v-form>
        </v-container>
      </v-card-text>
      <v-card-actions class="py-0 px-4">
        <v-spacer></v-spacer>
        <v-btn
            type="submit"
            class="text-none text-body-2 font-weight-medium px-5 py-3 mr-2"
            size="large"
            variant="outlined"
            color="blue-darken-1"
            @click="dialog = false"
        >Hủy</v-btn>
        <v-btn
            type="submit"
            class="text-none text-body-2 font-weight-medium px-5 py-3 mr-2"
            size="large"
            color="#3F63B5"
            variant="elevated"
            @click="saveTask"
        >Thêm công việc</v-btn>
      </v-card-actions>
    </v-card>
  </v-dialog>

  <!-- Task Details Dialog -->
  <v-dialog v-model="taskDialog" max-width="700px">
    <v-card class="popup-card pa-10">
      <v-card-title class="d-flex justify-space-between pa-0 pb-6">
        <span class="headline text-h5 pa-0 text-center">Mô tả công việc</span>
        <div class="d-flex justify-end">
          <v-btn icon="mdi-close" density="comfortable" class="pa-0 ma-1" @click="taskDialog = false"></v-btn>
        </div>
      </v-card-title>

      <v-divider class="my-4"></v-divider>

      <v-card-text>
        <v-row dense>
          <v-col cols="12">
            <v-text-field label="Tiêu đề" variant="outlined" readonly :model-value="selectedTask.title"></v-text-field>
          </v-col>

          <v-col cols="12">
            <v-textarea label="Mô tả" variant="outlined" readonly :model-value="selectedTask.description"></v-textarea>
          </v-col>

          <v-col cols="6">
            <v-text-field label="Thời hạn" variant="outlined" readonly :model-value="formatDate(selectedTask.time_deadline)"></v-text-field>
          </v-col>

          <v-col cols="6">
            <v-text-field label="Thời gian" variant="outlined" readonly :model-value="formatTime(selectedTask.time_deadline)"></v-text-field>
          </v-col>
        </v-row>

        <v-divider class="my-4"></v-divider>

        <v-card v-if="!isBusiness" class="pa-4 mt-4" outlined>
          <div class="d-flex align-center mb-2">
            <v-icon color="primary" class="mr-2">mdi-file-document-outline</v-icon>
            <div class="text-subtitle-1 font-weight-medium">File báo cáo</div>
          </div>

          <v-divider class="mb-4"></v-divider>

          <v-file-input
              label="Tải lên file báo cáo (PDF)"
              variant="outlined"
              v-model="selectedTask.media"
              accept="application/pdf"
              show-size
              @change="handleFileChange"
              prepend-icon="mdi-upload"
              color="primary"
              density="comfortable"
              :rules="[
              v => !!v || 'Vui lòng tải lên file báo cáo',
            ]"
          >
            <template v-slot:selection="{ fileNames }">
              <v-chip
                  color="primary"
                  label
                  size="small"
                  class="mr-2"
              >
                <v-icon start size="small">mdi-pdf-box</v-icon>
                {{ fileNames[0] }}
              </v-chip>
            </template>
          </v-file-input>

          <div class="text-caption text-medium-emphasis mt-1">
            <v-icon size="x-small" class="mr-1">mdi-information-outline</v-icon>
            Chỉ chấp nhận file PDF,
          </div>
        </v-card>

        <v-card class="pa-4 mt-4" outlined>
          <div class="d-flex align-center justify-space-between">
            <div class="text-subtitle-1 font-weight-medium">Trạng thái báo cáo:</div>
            <v-btn
                v-if="reportUrl"
                color="primary"
                variant="text"
                :href="reportUrl"
                target="_blank"
                @click="handleDownload"
            >
              Xem chi tiết
            </v-btn>
          </div>
          <div v-if="!reportUrl" class="text-subtitle-2 text-medium-emphasis mt-2">
            Chưa có báo cáo
          </div>
          <div v-else class="text-subtitle-2 mt-2">
            <v-icon class="mr-1" color="success" size="small">mdi-check-circle</v-icon>
            Đã nộp bởi: {{ kols.find(kol => kol.id === user.value?.id)?.nickname || user.value?.name || 'user' }}
          </div>
        </v-card>
      </v-card-text>

      <v-card-actions v-if="!isBusiness" class="justify-center">
        <v-btn
            color="primary"
            variant="elevated"
            class="text-none font-weight-bold px-6 py-3"
            @click="saveReport(selectedTask.campaign_id, selectedTask.title)">
          Nộp báo cáo
        </v-btn>
      </v-card-actions>
    </v-card>
  </v-dialog>

  <v-dialog v-model="showEndCampaignDialog" max-width="500px">
    <v-card class="pa-4">
      <v-card-title class="headline text-center">
        Xác nhận
      </v-card-title>

      <v-card-text class="text-center">
        Bạn có chắc chắn muốn kết thúc chiến dịch này không?
      </v-card-text>

      <v-card-actions class="justify-end">
        <v-btn
            color="grey" text @click="showEndCampaignDialog = false"
        >
          Hủy
        </v-btn>
        <v-btn
            color="blue-darken-1" text @click="endCampaign"
        >
          Đồng ý
        </v-btn>
      </v-card-actions>
    </v-card>
  </v-dialog>

  <Footer />
</template>

<style scoped>
@import url("https://fonts.googleapis.com/css2?family=Inter:ital,opsz,wght@0,14..32,100..900;1,14..32,100..900&family=Oleo+Script:wght@400;700&display=swap");

.v-container,
.v-dialog,
.v-btn,
span {
  padding: 16px;
  font-family: 'Inter';
}

.width-100 {
  width: 100%;
}

.v-form p,
.v-card-text p,
span {
  color: #414651;
  font-weight: 600;
}
.task-description-container {
  background-color: #f5f5f5;
  padding: 8px;
  border-radius: 8px;
  margin-top: 8px;
}

.task-item, .kol-item {
  color: #fff;
  padding: 8px;
  border-radius: 12px;
  margin-bottom: 8px;
  transition: all 0.3s ease;
}

.task-item:hover {
  background-color: #3f63b5;
  transform: translateY(-2px);
  box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);
}

.kol-item:hover {
  background-color: #3399ff;
}

.highlight-box {
  border: 2px solid #9a0c0c;

}

.v-card-title {
  font-weight: bold;
  display: flex;
  align-items: center;
}

.v-btn {
  min-width: auto;
}


.custom-event {
  cursor: default;
  font-size: 0.875rem;
  white-space: nowrap;
  overflow: hidden;
  text-overflow: ellipsis;
  color: white;
  padding: 4px 8px;
  border-radius: 4px;
  box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
}

.custom-event[data-type="milestone"] {
  font-weight: 600;
  letter-spacing: 0.5px;
}

.milestone-header {
  border-top-left-radius: 4px;
  border-top-right-radius: 4px;
}

.milestone-header .v-card-title {
  color: white;
}

.popup-card {
  border-radius: 8px;
  box-shadow: 0 4px 25px 0 rgba(0, 0, 0, 0.1);
}

.endCampaign {
  width: 100%;
  padding: 16px;
  background-color: #ff4d4d;
  color: white;
  font-weight: bold;
  text-transform: uppercase;
  transition: background-color 0.3s ease;
}


</style>