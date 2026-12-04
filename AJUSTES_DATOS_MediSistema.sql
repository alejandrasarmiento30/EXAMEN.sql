USE MediSistema;


-- 1. TIPO_MEDICO
INSERT INTO TIPO_MEDICO (nombre, descripcion) VALUES
('TITULAR', 'Médico con plaza fija asignada en el centro de salud'),
('INTERINO', 'Médico que ocupa temporalmente una plaza vacante'),
('SUSTITUTO', 'Médico que cubre ausencias, bajas o vacaciones de otros médicos');


-- 2. ESPECIALIDAD
INSERT INTO ESPECIALIDAD (nombre, descripcion) VALUES
('Medicina General', 'Atención primaria, diagnóstico general y seguimiento integral'),
('Pediatría', 'Atención médica preventiva y clínica de niños y adolescentes'),
('Cardiología', 'Prevención, diagnóstico y tratamiento de enfermedades cardiovasculares'),
('Dermatología', 'Diagnóstico y tratamiento de afecciones de la piel');


-- 3. EMPLEADO 
INSERT INTO EMPLEADO (identificacion, nombre, apellidos, telefono, categoria_empleado, turno, estado_activo, fecha_ingreso) VALUES
('1001234501', 'Jazmín', 'Agudelo', '3101112233', 'ADMINISTRATIVO', 'MANANA', TRUE, '2020-02-10'),
('1001234502', 'Cristian', 'Uyaban', '3102223344', 'ATS', 'MANANA', TRUE, '2019-06-15'),
('1001234503', 'Karen', 'Escobar', '3103334455', 'AUXILIAR_ENFERMERIA', 'TARDE', TRUE, '2021-04-01'),
('1001234504', 'Duban', 'Cortés', '3104445566', 'CELADOR', 'ROTATIVO', TRUE, '2022-08-20'),
('1001234505', 'Deisy', 'Cifuentes', '3105556677', 'ADMINISTRATIVO', 'TARDE', TRUE, '2023-01-12');


-- 4. MEDICO 
INSERT INTO MEDICO (num_colegiado, nombre, apellidos, telefono, id_tipo_medico, id_especialidad, estado_activo, fecha_alta) VALUES
('COL-1001', 'Alexander', 'Castaño', '3201111111', 1, 1, TRUE, '2018-03-01'),
('COL-1002', 'Brayan', 'Cristancho', '3202222222', 1, 2, TRUE, '2019-07-15'),
('COL-1003', 'Juan', 'Esparza', '3203333333', 2, 3, TRUE, '2022-01-10'),
('COL-1004', 'Sofía', 'López', '3204444444', 3, 1, TRUE, '2024-02-05'),
('COL-1005', 'Santiago', 'Pérez', '3205555555', 3, 2, TRUE, '2024-04-12'),
('COL-1006', 'Anguie', 'Mendoza', '3206666666', 2, 4, TRUE, '2023-09-01');


-- 5. MEDICO_EMPLEADO 
INSERT INTO MEDICO_EMPLEADO (id_medico, id_empleado, rol_relacion, fecha_asignacion) VALUES
(1, 1, 'SUPERVISION_ADMINISTRATIVA', '2024-01-15'),
(2, 1, 'SUPERVISION_ADMINISTRATIVA', '2024-01-15'),
(4, 1, 'SUPERVISION_ADMINISTRATIVA', '2024-02-10'),
(1, 2, 'APOYO_ENFERMERIA', '2024-03-01'),
(3, 2, 'SUPERVISION_CLINICA', '2024-03-01'),
(5, 2, 'SUPERVISION_CLINICA', '2024-04-15'),
(2, 3, 'APOYO_CONSULTA', '2024-05-01'),
(6, 5, 'SUPERVISION_ADMINISTRATIVA', '2024-06-01');


-- 6. HORARIO_CONSULTA
INSERT INTO HORARIO_CONSULTA (id_medico, dia_semana, hora_inicio, hora_fin) VALUES
(1, 'LUNES', '08:00:00', '14:00:00'),
(1, 'MIERCOLES', '08:00:00', '14:00:00'),
(1, 'VIERNES', '08:00:00', '13:00:00'),
(2, 'MARTES', '09:00:00', '15:00:00'),
(2, 'JUEVES', '09:00:00', '15:00:00'),
(3, 'LUNES', '14:00:00', '20:00:00'),
(3, 'JUEVES', '14:00:00', '20:00:00'),
(4, 'LUNES', '08:00:00', '14:00:00'),
(4, 'VIERNES', '08:00:00', '13:00:00'),
(5, 'MARTES', '09:00:00', '15:00:00'),
(6, 'MIERCOLES', '14:00:00', '19:00:00');


-- 7. SUSTITUCION
INSERT INTO SUSTITUCION (id_medico_sustituido, id_medico_sustituto, fecha_inicio, fecha_fin, motivo) VALUES
(1, 4, '2026-12-01', '2026-12-25', 'Vacaciones planificadas del médico titular'),
(2, 5, '2026-10-01', '2026-10-20', 'Incapacidad médica temporal'),
(2, 5, '2026-11-25', NULL, 'Licencia académica y congreso médico'),
(3, 4, '2026-09-05', '2026-09-18', 'Permiso personal del médico interino');


-- 8. PACIENTE 
INSERT INTO PACIENTE (num_seguridad_social, nombre, apellidos, fecha_nacimiento, telefono, direccion, id_medico_asignado) VALUES
('SS-PAC-0001', 'Erick', 'López', '1998-04-12', '3001110001', 'Calle 10 # 15-20', 1),
('SS-PAC-0002', 'David', 'Cuadros', '1999-08-23', '3001110002', 'Carrera 22 # 40-11', 1),
('SS-PAC-0003', 'Jerónimo', 'Castillo', '2000-11-05', '3001110003', 'Avenida 5 # 12-30', 1),
('SS-PAC-0004', 'Julián', 'Contreras', '1997-02-19', '3001110004', 'Calle 34 # 8-45', 1),
('SS-PAC-0005', 'Pablo', 'Figueroa', '1996-06-30', '3001110005', 'Carrera 15 # 52-18', 1),
('SS-PAC-0006', 'Camilo', 'Gutiérrez', '2001-09-14', '3001110006', 'Calle 48 # 21-09', 1),
('SS-PAC-0007', 'Damián', 'Cruz', '2002-03-10', '3001110007', 'Carrera 9 # 14-22', 2),
('SS-PAC-0008', 'Kevin', 'Sierra', '2000-07-25', '3001110008', 'Calle 27 # 19-33', 2),
('SS-PAC-0009', 'Nikol', 'Mejía', '2001-12-03', '3001110009', 'Avenida 19 # 30-12', 3),
('SS-PAC-0010', 'Alejandra', 'Sarmiento', '1999-05-17', '3001110010', 'Calle 60 # 11-40', 3),
('SS-PAC-0011', 'Valeria', 'Rojas', '1998-10-28', '3001110011', 'Carrera 27 # 33-50', 4),
('SS-PAC-0012', 'Mateo', 'Salazar', '1995-01-09', '3001110012', 'Calle 42 # 16-08', 5),
('SS-PAC-0013', 'Camila', 'Navarro', '2003-11-21', '3001110013', 'Carrera 33 # 45-19', 6);


-- 9. VACACION
INSERT INTO VACACION (id_medico, id_empleado, fecha_inicio, fecha_fin, dias_solicitados, estado_vacacion, observaciones) VALUES
(1, NULL, '2026-07-01', '2026-07-15', 15, 'DISFRUTADA', 'Vacaciones de mitad de año'),
(1, NULL, '2026-12-01', '2026-12-25', 25, 'PLANIFICADA', 'Vacaciones de fin de año'),
(2, NULL, '2026-08-01', '2026-08-22', 22, 'PLANIFICADA', 'Descanso anual programado'),
(3, NULL, '2026-05-10', '2026-05-19', 10, 'DISFRUTADA', 'Primer período disfrutado'),
(NULL, 1, '2026-06-01', '2026-06-15', 15, 'DISFRUTADA', 'Vacaciones administrativas'),
(NULL, 1, '2026-12-01', '2026-12-24', 24, 'PLANIFICADA', 'Vacaciones diciembre'),
(NULL, 2, '2026-09-01', '2026-09-12', 12, 'DISFRUTADA', 'Descanso personal enfermería'),
(NULL, 3, '2026-11-01', '2026-11-25', 25, 'PLANIFICADA', 'Vacaciones anuales auxiliar');