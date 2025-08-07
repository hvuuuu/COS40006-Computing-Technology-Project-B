import { createApp } from 'vue';
import App from './App.vue';
import { createVuetify } from 'vuetify';
import Toast from "vue-toastification";
import "vue-toastification/dist/index.css";
import 'vuetify/styles';
import '@mdi/font/css/materialdesignicons.css';
import { aliases, fa } from 'vuetify/iconsets/fa';
import { mdi } from 'vuetify/iconsets/mdi';
import * as components from 'vuetify/components';
import * as directives from 'vuetify/directives';
import { VCalendar } from 'vuetify/labs/VCalendar';
import router from './router'; // Import the router

const vuetify = createVuetify({
    components: {
        ...components,
        VCalendar,
    },
    directives,
    icons: {
        defaultSet: 'mdi', // Set MDI as the default icon set
    },
});

const app = createApp(App);

const options = {
    position: "bottom-right",
    timeout: 4000
}

app.use(vuetify);
app.use(router);
app.use(Toast, options);
app.mount('#app');