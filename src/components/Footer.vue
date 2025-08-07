<template>
    <v-footer class="d-flex flex-column px-16 h-0">
        <v-divider class="border-opacity-75 my-3 w-100" color="#3F63B5" :thickness="2"></v-divider>
        <div class="d-flex w-100 py-3">
            <p class="me-auto">© 2024 Kollab. Mọi quyền được bảo lưu.</p>

            <v-spacer></v-spacer>
        
            <div>
                <a class="mx-6 text-decoration-none" href="#" rel="noopener noreferrer" target="_blank">Điều khoản sử dụng</a>
                <a class="mx-6 text-decoration-none" href="#" rel="noopener noreferrer" target="_blank">Chính sách bảo mật</a>
                <a class="ml-6 text-decoration-none" href="#" rel="noopener noreferrer" target="_blank">Cookies</a>
            </div>
        </div>
    </v-footer>
</template>
<style scoped>
.v-footer p, a {
    color: #717680;
}
</style>