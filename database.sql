-- Script de Creación de Base de Datos para PSICOLOGA-APP
-- Generado a partir de las migraciones del proyecto DAW

-- Tabla de Usuarios (Sistema de autenticación)
CREATE TABLE users (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    role VARCHAR(50) DEFAULT 'paciente', -- Rol para diferenciar psicóloga de pacientes
    two_factor_secret TEXT,
    two_factor_recovery_codes TEXT,
    two_factor_confirmed_at TIMESTAMP,
    remember_token VARCHAR(100),
    email_verified_at TIMESTAMP,
    created_at TIMESTAMP,
    updated_at TIMESTAMP
);

-- Tabla de Pacientes (Información clínica y personal)
CREATE TABLE pacientes (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    user_id INTEGER,
    nombre VARCHAR(255) NOT NULL,
    apellido VARCHAR(255),
    email VARCHAR(255),
    prefijo VARCHAR(10) NOT NULL,
    telefono VARCHAR(20),
    fecha_nacimiento DATE,
    dni VARCHAR(20),
    seguro_medico VARCHAR(255),
    notas TEXT,
    created_at TIMESTAMP,
    updated_at TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE SET NULL
);

-- Tabla de Sesiones (Gestión de citas y estados de pago)
CREATE TABLE sesions (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    paciente_id INTEGER NOT NULL,
    fecha DATE NOT NULL,
    hora TIME NOT NULL,
    estado VARCHAR(20) DEFAULT 'pendiente', -- pendiente, confirmada, cancelada
    precio DECIMAL(8, 2) DEFAULT 0.00,
    created_at TIMESTAMP,
    updated_at TIMESTAMP,
    FOREIGN KEY (paciente_id) REFERENCES pacientes(id) ON DELETE CASCADE
);

-- Tabla de Días Bloqueados (Gestión de disponibilidad de la psicóloga)
CREATE TABLE dias_bloqueados (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    fecha DATE NOT NULL UNIQUE,
    created_at TIMESTAMP,
    updated_at TIMESTAMP
);