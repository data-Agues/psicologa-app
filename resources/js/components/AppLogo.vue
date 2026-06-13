<script setup lang="ts">
// Importamos la imagen del logo para que Vite pueda procesarla correctamente
import logoUrl from '../../images/logo.png';
</script>

<template>
    <div
        class="flex aspect-square size-8 items-center justify-center rounded-md bg-sidebar-primary text-sidebar-primary-foreground"
    >
        <img :src="logoUrl" alt="Logo" class="size-5" />
    </div>
    <div class="ml-1 grid flex-1 text-left text-sm">
        <span class="mb-0.5 truncate leading-tight font-semibold"
            >Lic. Lara Bontorno</span
        >
    </div>
</template>
