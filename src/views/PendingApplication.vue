<script>
import BusinessHeader from '@/components/BusinessHeader.vue'; 
import Footer from '@/components/Footer.vue';
import { ref, onMounted, computed, watch } from 'vue';
import axios from 'axios';
import { useRoute } from 'vue-router';
import { useToast } from 'vue-toastification';
import TikTokIcon from '@/components/icons/TikTokIcon.vue';

export default {
    name: 'PendingApplication',
    components: {
        BusinessHeader,
        Footer,
        TikTokIcon
    },
    props: {
        campaignId: {
            type: String,
            required: true
        },
    },
    setup() {
        const applications = ref([]);
        const acceptedApplications = ref([]);
        const route = useRoute();
        const influencerImages = ref({});
        const toast = useToast();
        const currentPage = ref(1);
        const perPage = ref(12);
        const loading = ref(false);
        const campaignId = route.params.id; // Get campaign ID from route
        const error = ref(null)
        const similarityScore = ref({});
        const explanation = ref({});
        const flippedStates = ref({});
        const hoverTimeouts = ref({});
        const hoverStates = ref({});
        const fetchingExplanation = ref({});

        const paginatedInfluencers = computed(() => {
            const start = (currentPage.value - 1) * perPage.value;
            const end = start + perPage.value;
            return applications.value.slice(start, end);
        });

        const pageCount = computed(() => {
            return Math.ceil(applications.value.length / perPage.value);
        });


        const fetchApplications = async () => {
            try {
                loading.value = true;
                const response = await axios.get(`${import.meta.env.VITE_API_URL}/api/pending-application/${campaignId}`);
                applications.value = response.data.data;

                // Added: Parallel processing for images + explanations
                await Promise.all(applications.value.map(async (application) => {
                    await fetchInfluencerImages(application.influencer_id);
                    
                    // NEW: Fetch explanation if similarity exists
                    if (application.similarity_score !== null) {
                        await fetchExplanation(application.influencer_id);
                    }
                }));
                
            } catch (error) {
                console.error('Error:', error);
                error.value = 'Failed to load applications';
            } finally {
                loading.value = false;
            }
        };


        const fetchInfluencerImages = async (influencerId) => {
            try {
                const response = await axios.get(`${import.meta.env.VITE_API_URL}/api/getInfluencerImages/${influencerId}`, {
                withCredentials: true,
                });
                influencerImages.value[influencerId] = response.data;
            } catch (error) {
                console.error("Error fetching influencer images:", error);
            }
        };

        const fetchAcceptedApplications = async () => {
            try {
                loading.value = true;
                const response = await axios.get(`${import.meta.env.VITE_API_URL}/api/active/${campaignId}`);
                acceptedApplications.value = response.data.data;
                console.log('API Response:', response.data);
            } catch (error) {
                console.error('Error:', error);
                error.value = 'Failed to load applications';
            } finally {
                loading.value = false;
            }
        };

        const acceptApplication = async (applicationId) => {
            try {
                loading.value = true;
                const response = await axios.post(`${import.meta.env.VITE_API_URL}/api/accept/${applicationId}`);
                console.log('API Response:', response.data);
                toast.success('Ứng viên được chấp thuận.');
                // Fetch the updated applications list
                await fetchAcceptedApplications();
                await fetchApplications();
            } catch (error) {
                console.error('Error:', error);
                if (error.response && error.response.data && error.response.data.error === 'AAE_01') {
                    toast.error('Influencer đã được chấp thuận cho chiến dịch này.');
                } else {
                    toast.error('Đã có lỗi xảy ra. Vui lòng thử lại.');
                }
                error.value = 'Failed to accept application';
            } finally {
                loading.value = false;
            }
        };

        const rejectApplication = async (applicationId) => {
            try {
                loading.value = true;
                const response = await axios.delete(`${import.meta.env.VITE_API_URL}/api/reject/${applicationId}`);
                toast.info('Ứng viên bị từ chối.');
                console.log('API Response:', response.data);
                // Fetch the updated applications list
                await fetchAcceptedApplications();
                await fetchApplications();
            } catch (error) {
                console.error('Error:', error);
                toast.error('Đã có lỗi xảy ra. Vui lòng thử lại.');
                error.value = 'Failed to reject application';
            } finally {
                loading.value = false;
            }
        };

        const fetchSimilarityScore = async (applicationId, influencerId) => {
            try {
                const response = await axios.get(`${import.meta.env.VITE_API_URL}/api/similarity/${campaignId}-${influencerId}`);
                const score = response.data.similarity_rate;
                const formattedScore = formatSimilarityScore(score);
                similarityScore.value[influencerId] = formattedScore;
                console.log('API Similarity Score Response:', response.data);
                await postSimilarityScore(applicationId, formattedScore);
                await fetchApplications(); // Refresh applications data
                await fetchAcceptedApplications();
            } catch (error) {
                console.error("Error fetching similarity score:", error);
                similarityScore.value[influencerId] = null;
            }
        };

        const fetchExplanation = async (applicationId, influencerId) => {
            try {
                const response = await axios.get(`${import.meta.env.VITE_API_URL}/api/explanation/${campaignId}-${influencerId}`);
                explanation.value[influencerId] = response.data;
                console.log('API Explanation Response:', response.data);
                await postExplanation(applicationId, response.data);
                await fetchApplications(); // Refresh applications data
                await fetchAcceptedApplications();
            } catch (error) {
                console.error("Error fetching explanation:", error);
                explanation.value[influencerId] = null;
            }
        };

        const postExplanation = async (applicationId, explanationText) => {
            try {
                const response = await axios.post(`${import.meta.env.VITE_API_URL}/api/explain/${applicationId}`, {
                    explanation: explanationText
                });
                console.log('API Explanation Response:', response.data);
            } catch (error) {
                console.error('Error:', error);
                error.value = 'Failed to post explanation';
            }
        };

        const postSimilarityScore = async (applicationId, similarityScore) => {
            try {
                const response = await axios.post(`${import.meta.env.VITE_API_URL}/api/similarity/${applicationId}`, {
                    similarityScore: similarityScore
                });
                console.log('API Response:', response.data);
            } catch (error) {
                console.error('Error:', error);
                error.value = 'Failed to post similarity score';
            }
        };

        const formatFollowers = (followers) => {
            if (followers >= 1000000) {
                return (followers / 1000000).toFixed(1) + 'M';
            } else if (followers >= 1000) {
                return (followers / 1000).toFixed(1) + 'K';
            } else if (followers >= 1000000000) {
                return (followers / 1000000000).toFixed(1) + 'B';
            } else {
                return followers;
            }
        };

        const formatSimilarityScore = (score) => {
            if (typeof score === 'number' && score >= 1 && score <= 100) {
            return score;
            }
            return score ? (score * 100).toFixed(2) : 'N/A';
        };

        const startHoverTimer = (applicationId) => {
            // Clear any existing timeout
            if (hoverTimeouts.value[applicationId]) {
                clearTimeout(hoverTimeouts.value[applicationId]);
            }

            // Determine target flip state
            const targetFlipped = !flippedStates.value[applicationId];
            
            // Set new timeout
            hoverTimeouts.value[applicationId] = setTimeout(() => {
                flippedStates.value[applicationId] = targetFlipped;
                
                // If still hovering, queue next flip
                if (hoverStates.value[applicationId]) {
                    startHoverTimer(applicationId); // Recursive call for continuous flipping
                }
            }, 2500);

            // Track hover state
            hoverStates.value[applicationId] = true;
        };

        const resetHoverTimer = (applicationId) => {
            hoverStates.value[applicationId] = false;
            if (hoverTimeouts.value[applicationId]) {
                clearTimeout(hoverTimeouts.value[applicationId]);
                delete hoverTimeouts.value[applicationId];
            }
        };

        onMounted(() => {
            console.log('Component mounted, campaignId:', campaignId);
            fetchApplications();
            fetchAcceptedApplications();
        });

        watch(applications, (newApplications) => {
            newApplications.forEach((application) => {
                if (
                    application.similarity_score === null &&
                    similarityScore.value[application.influencer_id] === undefined
                ) {
                    fetchSimilarityScore(application.application_id, application.influencer_id);
                }
            });
        });

        watch(
            applications,
            (newApplications) => {
                newApplications.forEach((application) => {
                    if (
                        application.similarity_score !== null && // Ensure similarity_score is not null
                        application.explanation === null && // Ensure explanation is not already set
                        explanation.value[application.influencer_id] === undefined && // Ensure explanation is not already fetched
                        !fetchingExplanation.value[application.influencer_id] // Ensure explanation is not already being fetched
                    ) {
                        // Mark as fetching to prevent duplicate calls
                        fetchingExplanation.value[application.influencer_id] = true;

                        // Fetch the explanation
                        fetchExplanation(application.application_id, application.influencer_id)
                            .finally(() => {
                                // Remove the fetching flag after the fetch completes
                                fetchingExplanation.value[application.influencer_id] = false;
                            });
                    }
                });
            },
            { immediate: true }
        );

        return {
            applications,
            acceptedApplications,
            influencerImages,
            loading,
            acceptApplication,
            rejectApplication,
            formatFollowers,
            formatSimilarityScore,
            similarityScore,
            postSimilarityScore,
            error,
            fetchSimilarityScore,
            flippedStates,
            startHoverTimer,
            resetHoverTimer,
            fetchExplanation,
            explanation,
            postExplanation,
            paginatedInfluencers,
            currentPage,
            perPage,
            pageCount
        };
    }
}; 
</script>

<template>
    <BusinessHeader />
    <v-container class="py-8 px-16" fluid>
        <!-- Page Title -->
        <v-row class="mb-6">
            <v-col cols="12">
                <p class="my_campaign">Danh sách KOLs được chấp thuận</p>
            </v-col>
        </v-row>
        <v-table>
            <thead>
                <tr>
                <th>No.</th>
                <th>Tên</th>
                <th>Email</th>
                <th>Lượng người theo dõi</th>
                </tr>
            </thead>
            <tbody>
                <tr v-for="(application, index) in acceptedApplications" :key="application.application_id">
                <td>{{ index + 1 }}</td>
                <td>{{ application.nick_name }}</td>
                <td>{{ application.email }}</td>
                <td>{{ formatFollowers(application.followers) }}</td>
                </tr>
            </tbody>
        </v-table>

        <!-- Page Title -->
        <v-row class="mb-6 mt-10">
            <v-col cols="12">
                <p class="my_campaign">Ứng viên chờ xét duyệt</p>
            </v-col>
        </v-row>

        <!-- KOL Cards -->
        <v-row>
            <v-col 
                v-for="application in applications" :key="application.application_id"
                cols="12"
                sm="6"
                md="4"
                lg="3"
                class="mb-6"
                >
                <v-card class="business-card rounded-xl" elevation="6" @mouseenter="startHoverTimer(application.application_id)"
                @mouseleave="resetHoverTimer(application.application_id)">
                    <div class="card-inner" :class="{ 'is-flipped': flippedStates[application.application_id] }">
                        <div class="card-face card-front">
                            <!-- Background Image -->
                            <v-img
                                v-if="influencerImages[application.influencer_id]" :src=influencerImages[application.influencer_id].backgroundUrl
                                height="150"
                                aspect-ratio="1/1" cover
                            ></v-img>

                            <!-- Avatar -->
                            <router-link :to="{ name: 'influencer-profile-businessview', params: { name: application.name, id: application.influencer_id }}" class="text-decoration-none">
                                <v-avatar
                                    size="120"
                                    class="avatar-overlay rounded-circle"
                                    color="white"
                                    tile
                                >
                                    <v-img
                                        v-if="influencerImages[application.influencer_id]" :src=influencerImages[application.influencer_id].avatarUrl
                                        max-width="120"
                                        max-height="120"
                                        aspect-ratio="1/1" cover
                                    ></v-img>
                                </v-avatar>
                            </router-link>
                            <!-- Content -->
                            <v-card-text class="card-content">
                                <div class="text-h6 font-weight-bold text-center my-2">
                                    {{ application.nick_name }}
                                </div>
                                <div class="text-subtitle-1 font-weight-light text-center">
                                    {{ application.experience_field || 'Chưa xác định' }}
                                </div>
                                <div class="d-flex align-center text-center">
                                    <v-col cols="4" rows="2">
                                        <p class="mb-1">
                                            <v-btn icon="mdi-account-file-text" variant="text" :href="application.resume_file" density="comfortable" target="_blank" rel="noopener noreferrer"></v-btn>
                                        </p>
                                        <p class="text-body-1 mt-n1" style="color: #42A5F5;">CV</p>
                                    </v-col>
                                    <v-col cols="4" rows="2">
                                        <p class="text-h6 font-weight-bold">{{ formatFollowers(application.followers) }}</p>
                                        <p class="text-body-1 mt-1" style="color: #42A5F5;">Followers</p>
                                    </v-col>
                                    <v-col cols="4" rows="2">
                                        <p class="text-h6 font-weight-medium">
                                        <v-icon>mdi-map-marker</v-icon>
                                        </p>
                                        <p class="text-body-1 mt-1" style="color: #42A5F5;">{{ application.work_location }}</p>
                                    </v-col>
                                </div>
                            </v-card-text>
                                
                            <div class="text-center py-1">
                                <v-tooltip text="Được tính toán bằng mô hình AI dựa trên tỷ lệ tương tác của KOL" location="top">
                                    <template v-slot:activator="{ props }">
                                        <v-chip v-bind="props" color="black" outlined>
                                            Độ phù hợp:&nbsp; 
                                            <strong>
                                                <template v-if="application.similarity_score !== null">
                                                    {{ formatSimilarityScore(application.similarity_score) }} %
                                                </template>
                                                <template v-else>
                                                    {{ similarityScore[application.influencer_id] !== undefined ? formatSimilarityScore(similarityScore[application.influencer_id]) : 'Đang tính toán...' }}
                                                </template>
                                            </strong>
                                        </v-chip>
                                    </template>
                                </v-tooltip>
                            </div>
                            
                                
                            <!-- Social Icons -->
                            <div class="mt-2">
                                <v-btn icon color="blue" class="mx-3 sns">
                                    <v-icon large>mdi-facebook</v-icon>
                                </v-btn>
                                <v-btn icon color="red-darken-1" class="mx-3 sns">
                                    <v-icon large>mdi-youtube</v-icon>
                                </v-btn>
                                <v-btn icon color="pink-accent-2" class="mx-3 sns">
                                    <v-icon large>mdi-instagram</v-icon>
                                </v-btn>
                                <v-btn icon color="black" class="mx-3 sns">
                                    <TikTokIcon />
                                </v-btn>
                            </div>
                            <!-- Action Buttons -->
                            <v-card-actions class="justify-center mt-5">
                                <v-btn
                                    @click="rejectApplication(application.application_id)"
                                    class=" mr-12 action-btn reject-btn"
                                    outlined
                                >
                                    Từ chối
                                </v-btn>
                                <v-btn
                                    @click="acceptApplication(application.application_id)"
                                    class="action-btn accept-btn"
                                    outlined
                                >
                                    Chấp nhận
                                </v-btn>
                            </v-card-actions>
                        </div>
                        <!-- Back Face -->
                        <div v-if="application.similarity_score !== null" class="card-face card-back">
                            <p class="text-body-1 px-6 py-8">
                                <template v-if="application.explanation !== null">
                                    {{ application.explanation }}
                                </template>
                                <template v-else>
                                    {{ explanation[application.influencer_id] !== undefined ? explanation[application.influencer_id] : 'Đang giải thích... Mọi thông tin đưa ra chưa được xác thực vì đây là tính năng thử nghiệm.' }}
                                </template>
                            </p>
                        </div>
                        <div v-else class="card-face card-back">
                            <p class="text-body-1 px-6 py-8">
                                Đang tính toán độ tương thích và giải thích cho KOL này. Vui lòng đợi trong giây lát.
                            </p>
                        </div>
                    </div>
                </v-card>
            </v-col>
        </v-row>
        <v-row>
			<v-col cols="12" class="d-flex justify-center">
				<v-pagination
					:length="pageCount"
					v-model="currentPage"
					:total-visible="5"
				></v-pagination>
			</v-col>
		</v-row>
    </v-container>
    <Footer />
</template>
<style scoped>
@import url("https://fonts.googleapis.com/css2?family=Inter:ital,opsz,wght@0,14..32,100..900;1,14..32,100..900&family=Oleo+Script:wght@400;700&display=swap");

.my_campaign {
    font-family: 'Inter';
    font-size: 2rem;
    color: #535862;
    font-weight: 600;
}

.v-btn {
    font-family: 'Inter';
}

.business-card {
    position: relative;
    overflow: hidden;
    text-align: center;
    font-family: 'Inter';
    height: 550px;
    perspective: 1000px;
}

.card-inner {
    position: relative;
    width: 100%;
    height: 100%;
    transition: transform 0.6s;
    transform-style: preserve-3d;
}

.is-flipped {
    transform: rotateY(180deg);
    text-align: left;
}

.card-face {
    position: absolute;
    width: 100%;
    height: 100%;
    backface-visibility: hidden;
    background: white;
}

.card-back {
    transform: rotateY(180deg);
    text-align: justify;
    text-justify: inter-word;
}

.card-banner {
    background-color: #2196F3;
    background-image: url("https://cdn.vuetifyjs.com/images/parallax/material2.jpg");
}

.avatar-overlay {
    position: absolute;
    top: 20%;
    left: 50%;
    transform: translateX(-50%);
    z-index: 1;
    border: 5px solid white;
}

.card-content {
    padding-top: 20%;
    color: black;
    overflow: hidden;
    white-space: nowrap;
	text-overflow: ellipsis;
    height: 230px;
    display: -webkit-box;
    -webkit-box-orient: vertical;
}

.custom_label {
    font-size: 15px;
}

.action-btn {
    padding: 8px 20px;
    text-transform: none;
    border: 2px solid;
    box-shadow: 0 2px 4px rgba(0,0,0,0.1);
    transition: all 0.3s ease;
    color: white !important;
    width: 120px;
}

.accept-btn {
    background-color: #42A5F5;
    border-color: #42A5F5;
}

.reject-btn {
    background-color: #bdb9b9;
    border-color: #bdb9b9;
}

.action-btn:hover {
    transform: translateY(-2px);
    box-shadow: 0 4px 8px rgba(0,0,0,0.2);
    opacity: 0.9;
}
.sns {
    width: 36px;
    height: 36px;
}

@media (max-width: 600px) {
    .avatar-overlay {
        top: 70px;
    }
    .card-content {
        padding-top: 40px;
    }
}

</style>
