<script setup lang="ts">
import { Form, Head, Link, usePage } from '@inertiajs/vue3';
import { computed } from 'vue';
import ProfileController from '@/actions/App/Http/Controllers/Settings/ProfileController';
import DeleteUser from '@/components/DeleteUser.vue';
import Heading from '@/components/Heading.vue';
import InputError from '@/components/InputError.vue';
import { Button } from '@/components/ui/button';
import { Input } from '@/components/ui/input';
import { Label } from '@/components/ui/label';
import AppLayout from '@/layouts/AppLayout.vue'; // Importamos el layout común
import { edit } from '@/routes/profile';
import { send } from '@/routes/verification';

type Props = {
    mustVerifyEmail: boolean;
    status?: string;
};

defineProps<Props>();

defineOptions({
    layout: {
        breadcrumbs: [
            {
                title: 'Profile settings',
                href: edit(),
            },
        ],
    },
});

const page = usePage();
const user = computed(() => page.props.auth.user);
</script>

<template>
    <AppLayout>
        <Head title="Profile settings" />

        <h1 class="sr-only">Profile settings</h1>

        <!-- Envoltura con el mismo ancho max, márgenes y padding que Pacientes -->
        <div class="max-w-5xl mx-auto px-6 py-7 space-y-8">
            
            <!-- Migas de pan manuales idénticas a las de Pacientes -->
            <div class="flex items-center gap-2 text-sm text-gray-400 mb-6">
                <Link href="/dashboard" class="hover:text-gray-600">Inicio</Link>
                <span>/</span>
                <span class="text-gray-600">Configuración de perfil</span>
            </div>

            <!-- Bloque de Información de Perfil -->
            <div class="space-y-6">
                <Heading
                    variant="small"
                    title="Información del perfil"
                    description="Actualiza tu nombre y correo electrónico."
                />

                <!-- Limitamos el ancho del formulario a max-w-xl para que los inputs no se estiren al infinito -->
                <Form
                    v-bind="ProfileController.update.form()"
                    class="space-y-6 max-w-xl"
                    v-slot="{ errors, processing, recentlySuccessful }"
                >
                    <div class="grid gap-2">
                        <Label for="name">Nombre</Label>
                        <Input
                            id="name"
                            class="mt-1 block w-full"
                            name="name"
                            :default-value="user.name"
                            required
                            autocomplete="name"
                            placeholder="Full name"
                        />
                        <InputError class="mt-2" :message="errors.name" />
                    </div>

                    <div class="grid gap-2">
                        <Label for="email">Correo electrónico</Label>
                        <Input
                            id="email"
                            type="email"
                            class="mt-1 block w-full"
                            name="email"
                            :default-value="user.email"
                            required
                            autocomplete="username"
                            placeholder="Email address"
                        />
                        <InputError class="mt-2" :message="errors.email" />
                    </div>

                    <div v-if="mustVerifyEmail && !user.email_verified_at">
                        <p class="-mt-4 text-sm text-muted-foreground">
                            Tu correo no está verificado.
                            <Link
                                :href="send()"
                                as="button"
                                class="text-foreground underline decoration-neutral-300 underline-offset-4 transition-colors duration-300 ease-out hover:decoration-current! dark:decoration-neutral-500"
                            >
                                Haz clic para reenviar el correo de verificación.
                            </Link>
                        </p>

                        <div
                            v-if="status === 'verification-link-sent'"
                            class="mt-2 text-sm font-medium text-green-600"
                        >
                            Se ha enviado un nuevo enlace de verificación a tu dirección de correo electrónico.
                        </div>
                    </div>

                    <div class="flex items-center gap-4">
                        <Button :disabled="processing" data-test="update-profile-button">
                            Guardar
                        </Button>

                        <Transition
                            enter-active-class="transition ease-in-out"
                            enter-from-class="opacity-0"
                            leave-active-class="transition ease-in-out"
                            leave-to-class="opacity-0"
                        >
                            <p
                                v-show="recentlySuccessful"
                                class="text-sm text-neutral-600"
                            >
                                Saved.
                            </p>
                        </Transition>
                    </div>
                </Form>
            </div>

            <!-- Línea divisoria sutil para separar secciones limpiamente -->
            <hr class="border-gray-200 dark:border-neutral-800" />

            <!-- Bloque de Eliminar Cuenta (Mapea el diseño de DeleteUser si corresponde, o lo deja actuar dentro del contenedor estructurado) -->
            <div class="max-w-xl">
                <DeleteUser />
            </div>
        </div>
    </AppLayout>
</template>