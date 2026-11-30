CREATE DATABASE IF NOT EXISTS centro_salud CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE centro_salud;

CREATE TABLE especialidades (
    id_especialidad INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL UNIQUE,
    descripcion TEXT
) ENGINE=InnoDB;

CREATE TABLE empleados (
    id_empleado INT AUTO_INCREMENT PRIMARY KEY,
    dni VARCHAR(15) NOT NULL UNIQUE,
    nombre VARCHAR(100) NOT NULL,
    apellidos VARCHAR(100) NOT NULL,
    tipo_empleado ENUM('ATS', 'Auxiliar de Enfermería', 'Celador', 'Administrativo') NOT NULL,
    telefono VARCHAR(20),
    fecha_alta DATE NOT NULL,
    activo BOOLEAN DEFAULT TRUE
) ENGINE=InnoDB;

CREATE TABLE medicos (
    id_medico INT AUTO_INCREMENT PRIMARY KEY,
    dni VARCHAR(15) NOT NULL UNIQUE,
    num_colegiado VARCHAR(20) NOT NULL UNIQUE,
    nombre VARCHAR(100) NOT NULL,
    apellidos VARCHAR(100) NOT NULL,
    tipo_medico ENUM('Titular', 'Interino', 'Sustituto') NOT NULL,
    id_especialidad INT NOT NULL,
    id_supervisor INT NULL,
    telefono VARCHAR(20),
    fecha_alta DATE NOT NULL,
    activo BOOLEAN DEFAULT TRUE,
    CONSTRAINT fk_medico_especialidad FOREIGN KEY (id_especialidad) REFERENCES especialidades(id_especialidad),
    CONSTRAINT fk_medico_supervisor FOREIGN KEY (id_supervisor) REFERENCES empleados(id_empleado) ON DELETE SET NULL
) ENGINE=InnoDB;

CREATE TABLE horarios_consulta (
    id_horario INT AUTO_INCREMENT PRIMARY KEY,
    id_medico INT NOT NULL,
    dia_semana ENUM('Lunes', 'Martes', 'Miércoles', 'Jueves', 'Viernes', 'Sábado', 'Domingo') NOT NULL,
    hora_inicio TIME NOT NULL,
    hora_fin TIME NOT NULL,
    consultorio VARCHAR(20),
    CONSTRAINT fk_horario_medico FOREIGN KEY (id_medico) REFERENCES medicos(id_medico) ON DELETE CASCADE,
    CONSTRAINT chk_horas CHECK (hora_fin > hora_inicio)
) ENGINE=InnoDB;
CREATE TABLE pacientes (
    id_paciente INT AUTO_INCREMENT PRIMARY KEY,
    dni VARCHAR(15) NOT NULL UNIQUE,
    num_seguridad_social VARCHAR(25) NOT NULL UNIQUE,
    nombre VARCHAR(100) NOT NULL,
    apellidos VARCHAR(100) NOT NULL,
    fecha_nacimiento DATE NOT NULL,
    telefono VARCHAR(20),
    id_medico_asignado INT NOT NULL,
    CONSTRAINT fk_paciente_medico FOREIGN KEY (id_medico_asignado) REFERENCES medicos(id_medico)
) ENGINE=InnoDB;
CREATE TABLE vacaciones_medicos (
    id_vacacion_med INT AUTO_INCREMENT PRIMARY KEY,
    id_medico INT NOT NULL,
    fecha_inicio DATE NOT NULL,
    fecha_fin DATE NOT NULL,
    estado ENUM('Planificada', 'Disfrutada') NOT NULL,
    CONSTRAINT fk_vac_medico FOREIGN KEY (id_medico) REFERENCES medicos(id_medico) ON DELETE CASCADE,
    CONSTRAINT chk_fechas_vac_med CHECK (fecha_fin >= fecha_inicio)
) ENGINE=InnoDB;

CREATE TABLE vacaciones_empleados (
    id_vacacion_emp INT AUTO_INCREMENT PRIMARY KEY,
    id_empleado INT NOT NULL,
    fecha_inicio DATE NOT NULL,
    fecha_fin DATE NOT NULL,
    estado ENUM('Planificada', 'Disfrutada') NOT NULL,
    CONSTRAINT fk_vac_empleado FOREIGN KEY (id_empleado) REFERENCES empleados(id_empleado) ON DELETE CASCADE,
    CONSTRAINT chk_fechas_vac_emp CHECK (fecha_fin >= fecha_inicio)
) ENGINE=InnoDB;