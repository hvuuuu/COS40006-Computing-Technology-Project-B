import { createRouter, createWebHistory } from 'vue-router';
import WelcomePage from '../views/WelcomePage.vue';
import Login from '../views/Login.vue';
import Register from '../views/Register.vue';
import BusinessRegister from '../views/BusinessRegister.vue';
import InfluencerRegister from '../views/InfluencerRegister.vue';
import Error from '@/views/Error.vue';
import axios from 'axios';
import CampaignCreation from '../views/CampaignCreation.vue';
import InfluencerCampaignDetail from '../views/InfluencerCampaignDetail.vue';
import BusinessCampaignDetail from '../views/BusinessCampaignDetail.vue';
import CampaignTimeline from '../views/CampaignTimeline.vue';
import InfluencerDashboard from '../views/InfluencerDashboard.vue';
import BusinessDashboard from '../views/BusinessDashboard.vue';
import ProfileCreationKOL from '../views/ProfileCreationKOL.vue';
import ProfileCreationBusiness from '../views/ProfileCreationBusiness.vue';
import BusinessSearch from "../views/BusinessSearch.vue";
import BusinessSaveList from "@/views/BusinessSaveList.vue";
import CampaignSearch from "../views/CampaignSearch.vue";
import CampaignApply from '../views/CampaignApply.vue';
import AdminUser from '../views/AdminUser.vue';
import AdminContent from "@/views/AdminContent.vue";
import InfluencerSavelist from '../views/InfluencerSavelist.vue';
import InfluencerProfile_BusinessView from '../views/InfluencerProfile_BusinessView.vue';
import EditCampaign from "../views/EditCampaign.vue";
import BusinessProfile from "@/views/BusinessProfile.vue";
import BusinessSetting from '@/views/BusinessSetting.vue';
import KolSetting from '@/views/KolSetting.vue';
import InfluencerProfile_InfluencerView from "@/views/InfluencerProfile_InfluencerView.vue";
import PendingApplication from "@/views/PendingApplication.vue";
import CampaignTimelineInfluencer from "@/views/CampaignTimelineInfluencer.vue";

const routes = [
    { path: '/', name: 'welcomepage', component: WelcomePage },
    { path: '/login', name: 'login', component: Login },
    { path: '/register', name: 'register', component: Register },
    { path: '/business-register', name: 'business-register', component: BusinessRegister },
    { path: '/influencer-register', name: 'influencer-register', component: InfluencerRegister },
    { path: '/business-dashboard', name: 'business-dashboard', component: BusinessDashboard, meta: { requiresAuth: true, role: 'business' } },
    { path: '/influencer-dashboard', name: 'influencer-dashboard', component: InfluencerDashboard, meta: { requiresAuth: true, role: 'influencer' } },
    { path: '/influencer-savelist', name: 'influencer-savelist', component: InfluencerSavelist, meta: { requiresAuth: true, role: 'influencer' } },
    { path: '/profile-creation-kol', name: 'profile-creation-kol', component: ProfileCreationKOL, meta: { requiresAuth: true, role: 'influencer' } },
    { path: '/profile-creation-business', name: 'profile-creation-business', component: ProfileCreationBusiness, meta: { requiresAuth: true, role: 'business' } },
    // { path: '/campaign-timeline/:id-:bid', name: 'campaign-timeline', component: CampaignTimeline, meta: { requiresAuth: true, role: 'business' }, props: true, },
    { path: '/campaign-timeline-influencer/:id/:bid', name: 'campaign-timeline-influencer', component: CampaignTimelineInfluencer, meta: { requiresAuth: true }, props: route => ({id: route.params.id, business_id: route.params.bid})},
    { path: '/error', name: 'error', component: Error },
    { path: '/campaign-creation', name: 'campaign-creation', component: CampaignCreation, meta: { requiresAuth: true, role: 'business' } },
    { path: '/influencer-campaign-detail/:id', name: 'influencer-campaign-detail', component: InfluencerCampaignDetail, meta: { requiresAuth: true, role: 'influencer' },props: true,  },
    { path: '/business-campaign-detail/:id', name: 'business-campaign-detail', component: BusinessCampaignDetail, meta: { requiresAuth: true, role: 'business' }, props: true, },
    { path: '/business-search', name:'business-search', component: BusinessSearch, meta: { requiresAuth: true, role: 'business' } },
    { path: '/campaign-search', name:'campaign-search', component: CampaignSearch, meta: { requiresAuth: true, role: 'influencer' } },
    { path: '/campaign-apply/:id-:iid', name:'campaign-apply', component: CampaignApply, meta: { requiresAuth: true, role: 'influencer' }, props: true, },
    { path: '/business-savelist', name:'business-savelist', component: BusinessSaveList, meta: { requiresAuth: true, role: 'business' } },
    { path: '/influencer-profile/:id', name:'influencer-profile-businessview', component: InfluencerProfile_BusinessView, meta: { requiresAuth: true, role: 'business' }, props: true, },
    { path: '/admin-user', name: 'admin-user', component: AdminUser, meta: { requiresAuth: true, role: 'business' } },
    { path: '/admin-content', name: 'admin-content', component: AdminContent, meta: { requiresAuth: true, role: 'business' } },
    { path: '/edit-campaign/:id', name: 'edit-campaign', component: EditCampaign, meta: { requiresAuth: true, role: 'business' }, props: true, },
    { path: '/business/setting', name:'business-setting', component: BusinessSetting, meta: { requiresAuth: true, role: 'business' }, props: true, },
    { path : '/influencer/setting', name:'influencer-setting', component: KolSetting, meta: { requiresAuth: true, role: 'influencer' } },
    { path: '/business-profile', name:'business-profile', component: BusinessProfile, meta: { requiresAuth: true, role: 'business' }, props: true, },
    { path: '/my-profile', name:'influencer-profile-influencerview', component: InfluencerProfile_InfluencerView, meta: { requiresAuth: true, role: 'influencer' }, props: true, },
    { path: '/pending-application/:id', name:'pending-application', component: PendingApplication, meta: { requiresAuth: true, role: 'business' }, props: true, },
];

const router = createRouter({
    history: createWebHistory(),
    routes,
});

router.beforeEach(async (to, from, next) => {
    try {
        const response = await axios.get(`${import.meta.env.VITE_API_URL}/api/check-session`, {
            withCredentials: true,
        });
        const user = response.data.user;

        if (user) {
            // Redirect authenticated users away from login and register pages
            if (to.name === 'login' || to.name === 'register' || to.name === 'business-register' || to.name === 'influencer-register') {
                if (user.accountType === 'business') {
                    return next('/business-dashboard');
                } else if (user.accountType === 'influencer') {
                    return next('/influencer-dashboard');
                }
            }

            // Check the route and user role to allow access
            if (to.meta.requiresAuth) {
                if (!to.meta.role || to.meta.role === user.accountType) {
                    return next();
                } else {
                    return next('/error'); // Redirect to home if user role doesn’t match
                }
            }
        } else {
            if (to.meta.requiresAuth) {
                return next('/login'); // Redirect to login if no session
            }
        }
    } catch (error) {
        console.error('No active session:', error.response?.data?.error);
        if (to.meta.requiresAuth) {
            return next('/login'); // Redirect to login if session check fails
        }
    }
    next(); // Proceed if route does not require auth
});

export default router;