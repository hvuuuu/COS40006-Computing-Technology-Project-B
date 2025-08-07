<template>
    <transition name="fade" @after-leave="removeNotification">
        <div v-if="visible" class="w-25 bg-green-accent-1 success-box rounded-lg">
            <div class="py-5 pl-5 pr-2 d-flex flex-row">
                <div class="rounded-circle pa-3 bg-green-accent-3 border-thin">
                    <v-icon icon="mdi-check" color="white"></v-icon>
                </div>
                <div class="d-flex justify-space-between w-100">
                    <p class="ml-6 mt-2 text-h6 font-weight-bold">{{ message }}</p>
                    <v-btn icon="mdi-close" variant="text" @click="closeNotification"></v-btn>
                </div>
            </div>
            <div class="bg-green-accent-3 border-md rounded-lg close-time" :style="closeTimeStyle"></div>
        </div>
    </transition>
</template>

<script>
export default {
    props: {
        message: {
            type: String,
            required: true
        }
    },
    data() {
        return {
            visible: true,
            closeTimeStyle: {
                width: '100%',
                transition: 'width 3s linear'
            }
        };
    },
    mounted() {
        this.startCloseTime();
    },
    methods: {
        startCloseTime() {
            setTimeout(() => {
                this.closeTimeStyle.width = '0';
            }, 100); // Start the animation after a short delay
            setTimeout(() => {
                this.visible = false;
            }, 3100); // Hide the notification after the animation completes
        },
        closeNotification() {
            this.visible = false;
        },
        removeNotification() {
            // Clean up if necessary
        }
    }
};
</script>

<style scoped>
@import url("https://fonts.googleapis.com/css2?family=Inter:ital,opsz,wght@0,14..32,100..900;1,14..32,100..900&family=Oleo+Script:wght@400;700&display=swap");

.success-box {
    font-family: 'Inter';
    position: fixed;
    z-index: 1000;
    bottom: 0;
    right: 0;
}

.close-time {
    height: 5px;
}
.fade-leave-active {
    transition: opacity 0.5s;
}
.fade-leave-to {
    opacity: 0;
}
</style>