CREATE DATABASE IF NOT EXISTS MediSistema;
USE MediSistema;

-- 1. Tabla: TIPO_MEDICO
CREATE TABLE TIPO_MEDICO (
    id_tipo_medico INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(30) NOT NULL UNIQUE,
    descripcion VARCHAR(150)
) ENGINE=InnoDB;

-- 2. Tabla: ESPECIALIDAD
CREATE TABLE ESPECIALIDAD (
    id_especialidad INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(80) NOT NULL UNIQUE,
    descripcion VARCHAR(200)
) ENGINE=InnoDB;

-- 3. Tabla: EMPLEADO
CREATE TABLE EMPLEADO (
    id_empleado INT AUTO_INCREMENT PRIMARY KEY,
    identificacion VARCHAR(25) NOT NULL UNIQUE,
    nombre VARCHAR(80) NOT NULL,
    apellidos VARCHAR(100) NOT NULL,
    telefono VARCHAR(20),
    categoria_empleado ENUM('ATS', 'AUXILIAR_ENFERMERIA', 'CELADOR', 'ADMINISTRATIVO') NOT NULL,
    turno ENUM('MANANA', 'TARDE', 'NOCHE', 'ROTATIVO') NOT NULL DEFAULT 'MANANA',
    estado_activo BOOLEAN NOT NULL DEFAULT TRUE,
    fecha_ingreso DATE NOT NULL
) ENGINE=InnoDB;

-- 4. Tabla: MEDICO
CREATE TABLE MEDICO (
    id_medico INT AUTO_INCREMENT PRIMARY KEY,
    num_colegiado VARCHAR(25) NOT NULL UNIQUE,
    nombre VARCHAR(80) NOT NULL,
    apellidos VARCHAR(100) NOT NULL,
    telefono VARCHAR(20),
    id_tipo_medico INT NOT NULL,
    id_especialidad INT NOT NULL,
    estado_activo BOOLEAN NOT NULL DEFAULT TRUE,
    fecha_alta DATE NOT NULL,
    CONSTRAINT fk_medico_tipo
        FOREIGN KEY (id_tipo_medico) REFERENCES TIPO_MEDICO(id_tipo_medico)
        ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT fk_medico_especialidad
        FOREIGN KEY (id_especialidad) REFERENCES ESPECIALIDAD(id_especialidad)
        ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB;

-- 5. Tabla intermedia: MEDICO_EMPLEADO
CREATE TABLE MEDICO_EMPLEADO (
    id_medico_empleado INT AUTO_INCREMENT PRIMARY KEY,
    id_medico INT NOT NULL,
    id_empleado INT NOT NULL,
    rol_relacion VARCHAR(80) NOT NULL DEFAULT 'SUPERVISION_APOYO',
    fecha_asignacion DATE NOT NULL,
    CONSTRAINT fk_me_medico
        FOREIGN KEY (id_medico) REFERENCES MEDICO(id_medico)
        ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_me_empleado
        FOREIGN KEY (id_empleado) REFERENCES EMPLEADO(id_empleado)
        ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT uq_medico_empleado_fecha UNIQUE (id_medico, id_empleado, fecha_asignacion)
) ENGINE=InnoDB;

-- 6. Tabla: HORARIO_CONSULTA
CREATE TABLE HORARIO_CONSULTA (
    id_horario INT AUTO_INCREMENT PRIMARY KEY,
    id_medico INT NOT NULL,
    dia_semana ENUM('LUNES', 'MARTES', 'MIERCOLES', 'JUEVES', 'VIERNES', 'SABADO') NOT NULL,
    hora_inicio TIME NOT NULL,
    hora_fin TIME NOT NULL,
    CONSTRAINT fk_horario_medico
        FOREIGN KEY (id_medico) REFERENCES MEDICO(id_medico)
        ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT chk_horas_validas CHECK (hora_fin > hora_inicio),
    CONSTRAINT uq_medico_dia_franja UNIQUE (id_medico, dia_semana, hora_inicio)
) ENGINE=InnoDB;


-- 7. Tabla: SUSTITUCION
CREATE TABLE SUSTITUCION (
    id_sustitucion INT AUTO_INCREMENT PRIMARY KEY,
    id_medico_sustituido INT NOT NULL,
    id_medico_sustituto INT NOT NULL,
    fecha_inicio DATE NOT NULL,
    fecha_fin DATE NULL,
    motivo VARCHAR(150),
    CONSTRAINT fk_sust_sustituido
        FOREIGN KEY (id_medico_sustituido) REFERENCES MEDICO(id_medico)
        ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT fk_sust_sustituto
        FOREIGN KEY (id_medico_sustituto) REFERENCES MEDICO(id_medico)
        ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT chk_fechas_sustitucion CHECK (fecha_fin IS NULL OR fecha_fin >= fecha_inicio)
) ENGINE=InnoDB;

-- 8. Tabla: PACIENTE
CREATE TABLE PACIENTE (
    id_paciente INT AUTO_INCREMENT PRIMARY KEY,
    num_seguridad_social VARCHAR(30) NOT NULL UNIQUE,
    nombre VARCHAR(80) NOT NULL,
    apellidos VARCHAR(100) NOT NULL,
    fecha_nacimiento DATE NOT NULL,
    telefono VARCHAR(20),
    direccion VARCHAR(150),
    id_medico_asignado INT NOT NULL,
    CONSTRAINT fk_paciente_medico
        FOREIGN KEY (id_medico_asignado) REFERENCES MEDICO(id_medico)
        ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB;

-- 9. Tabla: VACACION (Única tabla para vacaciones de médicos y empleados)
CREATE TABLE VACACION (
    id_vacacion INT AUTO_INCREMENT PRIMARY KEY,
    id_medico INT NULL,
    id_empleado INT NULL,
    fecha_inicio DATE NOT NULL,
    fecha_fin DATE NOT NULL,
    dias_solicitados INT NOT NULL,
    estado_vacacion ENUM('PLANIFICADA', 'DISFRUTADA', 'CANCELADA') NOT NULL DEFAULT 'PLANIFICADA',
    observaciones VARCHAR(200),
    CONSTRAINT fk_vac_medico
        FOREIGN KEY (id_medico) REFERENCES MEDICO(id_medico)
        ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_vac_empleado
        FOREIGN KEY (id_empleado) REFERENCES EMPLEADO(id_empleado)
        ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT chk_fechas_vac CHECK (fecha_fin >= fecha_inicio),
    CONSTRAINT chk_dias_vac CHECK (dias_solicitados > 0)
) ENGINE=InnoDB;