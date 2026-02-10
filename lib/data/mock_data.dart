/// Mock data for HR Management Demo (CBLuna)
/// All data is hardcoded and lives only in memory during the session
/// NO backend connections, NO authentication, NO persistence
/// Demo context: Professional company with 50-60 employees, fiscal year 2026
library;

import 'package:flutter/material.dart';
import '../models/models.dart';

/// ============================================================================
/// HR MANAGEMENT SYSTEM - MOCK DATA
/// ============================================================================

class MockDataRRHH {
  /// ========================================================================
  /// ÁREAS / DEPARTAMENTOS
  /// ========================================================================
  static final List<Area> areas = [
    Area(
      id: 'area-001',
      nombre: 'Tecnología e Innovación',
      responsable: 'Ing. Carlos Méndez',
      empleadosCount: 12,
      descripcion: 'Desarrollo de software, infraestructura y soporte técnico',
    ),
    Area(
      id: 'area-002',
      nombre: 'Recursos Humanos',
      responsable: 'Lic. María Fernández',
      empleadosCount: 5,
      descripcion: 'Gestión del talento, nómina y relaciones laborales',
    ),
    Area(
      id: 'area-003',
      nombre: 'Ventas y Comercial',
      responsable: 'Lic. Roberto Sánchez',
      empleadosCount: 15,
      descripcion:
          'Comercialización, atención a clientes y desarrollo de negocios',
    ),
    Area(
      id: 'area-004',
      nombre: 'Operaciones',
      responsable: 'Ing. Laura Torres',
      empleadosCount: 10,
      descripcion: 'Logística, producción y mejora de procesos',
    ),
    Area(
      id: 'area-005',
      nombre: 'Finanzas',
      responsable: 'C.P. Jorge Ramírez',
      empleadosCount: 6,
      descripcion: 'Contabilidad, tesorería y planeación financiera',
    ),
    Area(
      id: 'area-006',
      nombre: 'Marketing',
      responsable: 'Lic. Ana Martínez',
      empleadosCount: 8,
      descripcion: 'Comunicación, branding y estrategia digital',
    ),
    Area(
      id: 'area-007',
      nombre: 'Soporte al Cliente',
      responsable: 'Lic. Pedro Hernández',
      empleadosCount: 9,
      descripcion: 'Atención postventa, call center y satisfacción del cliente',
    ),
  ];

  /// ========================================================================
  /// EMPLEADOS (65 empleados con variedad de estados)
  /// ========================================================================
  static final List<Empleado> empleados = [
    // ---- TECNOLOGÍA E INNOVACIÓN (12 empleados) ----
    Empleado(
      id: 'emp-001',
      nombre: 'Carlos',
      apellido: 'Méndez García',
      foto: 'avatar01.jpg',
      puesto: 'Director de Tecnología',
      area: 'Tecnología e Innovación',
      fechaIngreso: DateTime(2020, 3, 15),
      estado: 'activo',
      email: 'carlos.mendez@company.com',
      telefono: '+52 55 1234 5678',
      ultimaEvaluacion: DateTime(2025, 11, 20),
      promedioEvaluacion: 4.8,
    ),
    Empleado(
      id: 'emp-002',
      nombre: 'Sofía',
      apellido: 'López Hernández',
      foto: 'avatar02.jpg',
      puesto: 'Desarrolladora Senior',
      area: 'Tecnología e Innovación',
      fechaIngreso: DateTime(2021, 6, 10),
      estado: 'activo',
      email: 'sofia.lopez@company.com',
      telefono: '+52 55 2345 6789',
      ultimaEvaluacion: DateTime(2025, 10, 15),
      promedioEvaluacion: 4.5,
    ),
    Empleado(
      id: 'emp-003',
      nombre: 'Miguel',
      apellido: 'Rodríguez Pérez',
      foto: 'avatar03.jpg',
      puesto: 'Desarrollador Full Stack',
      area: 'Tecnología e Innovación',
      fechaIngreso: DateTime(2022, 1, 20),
      estado: 'activo',
      email: 'miguel.rodriguez@company.com',
      telefono: '+52 55 3456 7890',
      ultimaEvaluacion: DateTime(2025, 12, 5),
      promedioEvaluacion: 4.3,
    ),
    Empleado(
      id: 'emp-004',
      nombre: 'Ana',
      apellido: 'Martínez Silva',
      foto: 'avatar04.jpg',
      puesto: 'Diseñadora UX/UI',
      area: 'Tecnología e Innovación',
      fechaIngreso: DateTime(2022, 8, 5),
      estado: 'vacaciones',
      email: 'ana.martinez@company.com',
      telefono: '+52 55 4567 8901',
      ultimaEvaluacion: DateTime(2025, 9, 10),
      promedioEvaluacion: 4.6,
      notas: 'De vacaciones hasta el 15 de enero',
    ),
    Empleado(
      id: 'emp-005',
      nombre: 'Luis',
      apellido: 'González Torres',
      foto: 'avatar05.jpg',
      puesto: 'Ingeniero DevOps',
      area: 'Tecnología e Innovación',
      fechaIngreso: DateTime(2021, 4, 12),
      estado: 'activo',
      email: 'luis.gonzalez@company.com',
      telefono: '+52 55 5678 9012',
      ultimaEvaluacion: DateTime(2025, 11, 28),
      promedioEvaluacion: 4.7,
    ),
    Empleado(
      id: 'emp-006',
      nombre: 'Carmen',
      apellido: 'Ramírez Flores',
      puesto: 'QA Tester',
      area: 'Tecnología e Innovación',
      fechaIngreso: DateTime(2023, 2, 1),
      estado: 'activo',
      email: 'carmen.ramirez@company.com',
      telefono: '+52 55 6789 0123',
      ultimaEvaluacion: DateTime(2025, 10, 22),
      promedioEvaluacion: 4.2,
    ),
    Empleado(
      id: 'emp-007',
      nombre: 'Diego',
      apellido: 'Hernández Castro',
      foto: 'avatar06.jpg',
      puesto: 'Analista de Sistemas',
      area: 'Tecnología e Innovación',
      fechaIngreso: DateTime(2023, 7, 15),
      estado: 'evaluacion',
      email: 'diego.hernandez@company.com',
      telefono: '+52 55 7890 1234',
      notas: 'En periodo de evaluación anual',
    ),
    Empleado(
      id: 'emp-008',
      nombre: 'Valeria',
      apellido: 'Sánchez Morales',
      puesto: 'Desarrolladora Backend',
      area: 'Tecnología e Innovación',
      fechaIngreso: DateTime(2022, 9, 20),
      estado: 'activo',
      email: 'valeria.sanchez@company.com',
      telefono: '+52 55 8901 2345',
      ultimaEvaluacion: DateTime(2025, 11, 10),
      promedioEvaluacion: 4.4,
    ),
    Empleado(
      id: 'emp-009',
      nombre: 'Roberto',
      apellido: 'Jiménez Vargas',
      foto: 'avatar07.jpg',
      puesto: 'Arquitecto de Software',
      area: 'Tecnología e Innovación',
      fechaIngreso: DateTime(2020, 11, 8),
      estado: 'activo',
      email: 'roberto.jimenez@company.com',
      telefono: '+52 55 9012 3456',
      ultimaEvaluacion: DateTime(2025, 12, 1),
      promedioEvaluacion: 4.9,
    ),
    Empleado(
      id: 'emp-010',
      nombre: 'Patricia',
      apellido: 'Torres Ruiz',
      puesto: 'Desarrolladora Frontend',
      area: 'Tecnología e Innovación',
      fechaIngreso: DateTime(2023, 3, 10),
      estado: 'activo',
      email: 'patricia.torres@company.com',
      telefono: '+52 55 0123 4567',
      ultimaEvaluacion: DateTime(2025, 10, 5),
      promedioEvaluacion: 4.1,
    ),
    Empleado(
      id: 'emp-011',
      nombre: 'Fernando',
      apellido: 'Castro Mejía',
      foto: 'avatar08.jpg',
      puesto: 'Especialista en Seguridad',
      area: 'Tecnología e Innovación',
      fechaIngreso: DateTime(2021, 12, 1),
      estado: 'activo',
      email: 'fernando.castro@company.com',
      telefono: '+52 55 1122 3344',
      ultimaEvaluacion: DateTime(2025, 11, 15),
      promedioEvaluacion: 4.6,
    ),
    Empleado(
      id: 'emp-012',
      nombre: 'Daniela',
      apellido: 'Moreno Ortiz',
      puesto: 'Soporte Técnico',
      area: 'Tecnología e Innovación',
      fechaIngreso: DateTime(2024, 5, 20),
      estado: 'activo',
      email: 'daniela.moreno@company.com',
      telefono: '+52 55 2233 4455',
    ),

    // ---- RECURSOS HUMANOS (5 empleados) ----
    Empleado(
      id: 'emp-013',
      nombre: 'María',
      apellido: 'Fernández Luna',
      foto: 'avatar09.jpg',
      puesto: 'Directora de RRHH',
      area: 'Recursos Humanos',
      fechaIngreso: DateTime(2019, 8, 15),
      estado: 'activo',
      email: 'maria.fernandez@company.com',
      telefono: '+52 55 3344 5566',
      ultimaEvaluacion: DateTime(2025, 11, 25),
      promedioEvaluacion: 4.9,
    ),
    Empleado(
      id: 'emp-014',
      nombre: 'Jorge',
      apellido: 'Vega Domínguez',
      puesto: 'Analista de Nómina',
      area: 'Recursos Humanos',
      fechaIngreso: DateTime(2021, 3, 5),
      estado: 'activo',
      email: 'jorge.vega@company.com',
      telefono: '+52 55 4455 6677',
      ultimaEvaluacion: DateTime(2025, 10, 18),
      promedioEvaluacion: 4.3,
    ),
    Empleado(
      id: 'emp-015',
      nombre: 'Gabriela',
      apellido: 'Reyes Campos',
      foto: 'avatar10.jpg',
      puesto: 'Reclutadora',
      area: 'Recursos Humanos',
      fechaIngreso: DateTime(2022, 6, 10),
      estado: 'activo',
      email: 'gabriela.reyes@company.com',
      telefono: '+52 55 5566 7788',
      ultimaEvaluacion: DateTime(2025, 11, 5),
      promedioEvaluacion: 4.5,
    ),
    Empleado(
      id: 'emp-016',
      nombre: 'Andrés',
      apellido: 'Mendoza Ríos',
      puesto: 'Coordinador de Capacitación',
      area: 'Recursos Humanos',
      fechaIngreso: DateTime(2023, 1, 15),
      estado: 'permiso',
      email: 'andres.mendoza@company.com',
      telefono: '+52 55 6677 8899',
      ultimaEvaluacion: DateTime(2025, 9, 20),
      promedioEvaluacion: 4.2,
      notas: 'Permiso personal por 3 días',
    ),
    Empleado(
      id: 'emp-017',
      nombre: 'Carolina',
      apellido: 'Silva Estrada',
      puesto: 'Asistente de RRHH',
      area: 'Recursos Humanos',
      fechaIngreso: DateTime(2024, 4, 1),
      estado: 'activo',
      email: 'carolina.silva@company.com',
      telefono: '+52 55 7788 9900',
    ),

    // ---- VENTAS Y COMERCIAL (15 empleados) ----
    Empleado(
      id: 'emp-018',
      nombre: 'Roberto',
      apellido: 'Sánchez Cruz',
      foto: 'avatar11.jpg',
      puesto: 'Director Comercial',
      area: 'Ventas y Comercial',
      fechaIngreso: DateTime(2019, 5, 10),
      estado: 'activo',
      email: 'roberto.sanchez@company.com',
      telefono: '+52 55 8899 0011',
      ultimaEvaluacion: DateTime(2025, 12, 2),
      promedioEvaluacion: 4.7,
    ),
    Empleado(
      id: 'emp-019',
      nombre: 'Elena',
      apellido: 'Jiménez Parra',
      puesto: 'Gerente de Ventas',
      area: 'Ventas y Comercial',
      fechaIngreso: DateTime(2020, 9, 20),
      estado: 'activo',
      email: 'elena.jimenez@company.com',
      telefono: '+52 55 9900 1122',
      ultimaEvaluacion: DateTime(2025, 11, 18),
      promedioEvaluacion: 4.6,
    ),
    Empleado(
      id: 'emp-020',
      nombre: 'Javier',
      apellido: 'Ortiz Navarro',
      foto: 'avatar12.jpg',
      puesto: 'Ejecutivo de Ventas',
      area: 'Ventas y Comercial',
      fechaIngreso: DateTime(2021, 2, 15),
      estado: 'activo',
      email: 'javier.ortiz@company.com',
      telefono: '+52 55 0011 2233',
      ultimaEvaluacion: DateTime(2025, 10, 25),
      promedioEvaluacion: 4.4,
    ),
    Empleado(
      id: 'emp-021',
      nombre: 'Mariana',
      apellido: 'Castro León',
      puesto: 'Ejecutiva de Ventas',
      area: 'Ventas y Comercial',
      fechaIngreso: DateTime(2021, 7, 5),
      estado: 'activo',
      email: 'mariana.castro@company.com',
      telefono: '+52 55 1122 3344',
      ultimaEvaluacion: DateTime(2025, 11, 8),
      promedioEvaluacion: 4.3,
    ),
    Empleado(
      id: 'emp-022',
      nombre: 'Pablo',
      apellido: 'Morales Aguilar',
      foto: 'avatar13.jpg',
      puesto: 'Ejecutivo de Ventas',
      area: 'Ventas y Comercial',
      fechaIngreso: DateTime(2022, 3, 12),
      estado: 'activo',
      email: 'pablo.morales@company.com',
      telefono: '+52 55 2233 4455',
      ultimaEvaluacion: DateTime(2025, 10, 30),
      promedioEvaluacion: 4.5,
    ),
    Empleado(
      id: 'emp-023',
      nombre: 'Isabella',
      apellido: 'Rojas Guzmán',
      puesto: 'Coordinadora de Cuentas',
      area: 'Ventas y Comercial',
      fechaIngreso: DateTime(2022, 8, 20),
      estado: 'evaluacion',
      email: 'isabella.rojas@company.com',
      telefono: '+52 55 3344 5566',
      ultimaEvaluacion: DateTime(2025, 9, 15),
      promedioEvaluacion: 4.2,
      notas: 'En evaluación trimestral',
    ),
    Empleado(
      id: 'emp-024',
      nombre: 'Héctor',
      apellido: 'Vargas Montoya',
      foto: 'avatar14.jpg',
      puesto: 'Ejecutivo de Ventas',
      area: 'Ventas y Comercial',
      fechaIngreso: DateTime(2023, 1, 10),
      estado: 'activo',
      email: 'hector.vargas@company.com',
      telefono: '+52 55 4455 6677',
      ultimaEvaluacion: DateTime(2025, 11, 12),
      promedioEvaluacion: 4.1,
    ),
    Empleado(
      id: 'emp-025',
      nombre: 'Camila',
      apellido: 'Reyes Salazar',
      puesto: 'Ejecutiva de Ventas',
      area: 'Ventas y Comercial',
      fechaIngreso: DateTime(2023, 5, 8),
      estado: 'activo',
      email: 'camila.reyes@company.com',
      telefono: '+52 55 5566 7788',
      ultimaEvaluacion: DateTime(2025, 10, 20),
      promedioEvaluacion: 4.3,
    ),
    Empleado(
      id: 'emp-026',
      nombre: 'Sebastián',
      apellido: 'Delgado Ramos',
      foto: 'avatar15.jpg',
      puesto: 'Analista Comercial',
      area: 'Ventas y Comercial',
      fechaIngreso: DateTime(2023, 9, 15),
      estado: 'activo',
      email: 'sebastian.delgado@company.com',
      telefono: '+52 55 6677 8899',
    ),
    Empleado(
      id: 'emp-027',
      nombre: 'Victoria',
      apellido: 'Núñez Herrera',
      puesto: 'Ejecutiva de Ventas',
      area: 'Ventas y Comercial',
      fechaIngreso: DateTime(2024, 2, 1),
      estado: 'activo',
      email: 'victoria.nunez@company.com',
      telefono: '+52 55 7788 9900',
    ),
    Empleado(
      id: 'emp-028',
      nombre: 'Adrián',
      apellido: 'Fuentes Medina',
      puesto: 'Ejecutivo de Ventas',
      area: 'Ventas y Comercial',
      fechaIngreso: DateTime(2024, 6, 10),
      estado: 'activo',
      email: 'adrian.fuentes@company.com',
      telefono: '+52 55 8899 0011',
    ),
    Empleado(
      id: 'emp-029',
      nombre: 'Natalia',
      apellido: 'Guerrero Vidal',
      foto: 'avatar16.jpg',
      puesto: 'Asistente de Ventas',
      area: 'Ventas y Comercial',
      fechaIngreso: DateTime(2024, 9, 5),
      estado: 'activo',
      email: 'natalia.guerrero@company.com',
      telefono: '+52 55 9900 1122',
    ),
    Empleado(
      id: 'emp-030',
      nombre: 'Ricardo',
      apellido: 'Peña Castillo',
      puesto: 'Ejecutivo de Ventas',
      area: 'Ventas y Comercial',
      fechaIngreso: DateTime(2024, 11, 1),
      estado: 'activo',
      email: 'ricardo.pena@company.com',
      telefono: '+52 55 0011 2233',
    ),
    Empleado(
      id: 'emp-031',
      nombre: 'Lucía',
      apellido: 'Ibarra Soto',
      puesto: 'Coordinadora de Ventas',
      area: 'Ventas y Comercial',
      fechaIngreso: DateTime(2021, 11, 20),
      estado: 'vacaciones',
      email: 'lucia.ibarra@company.com',
      telefono: '+52 55 1122 3344',
      ultimaEvaluacion: DateTime(2025, 10, 10),
      promedioEvaluacion: 4.4,
      notas: 'Vacaciones programadas hasta el 10 de enero',
    ),
    Empleado(
      id: 'emp-032',
      nombre: 'Emilio',
      apellido: 'Campos Ríos',
      foto: 'avatar17.jpg',
      puesto: 'Ejecutivo de Ventas',
      area: 'Ventas y Comercial',
      fechaIngreso: DateTime(2022, 4, 25),
      estado: 'incapacidad',
      email: 'emilio.campos@company.com',
      telefono: '+52 55 2233 4455',
      ultimaEvaluacion: DateTime(2025, 9, 5),
      promedioEvaluacion: 4.0,
      notas: 'Incapacidad médica temporal',
    ),

    // ---- OPERACIONES (10 empleados) ----
    Empleado(
      id: 'emp-033',
      nombre: 'Laura',
      apellido: 'Torres Paredes',
      foto: 'avatar18.jpg',
      puesto: 'Gerente de Operaciones',
      area: 'Operaciones',
      fechaIngreso: DateTime(2019, 10, 5),
      estado: 'activo',
      email: 'laura.torres@company.com',
      telefono: '+52 55 3344 5566',
      ultimaEvaluacion: DateTime(2025, 11, 22),
      promedioEvaluacion: 4.8,
    ),
    Empleado(
      id: 'emp-034',
      nombre: 'Sergio',
      apellido: 'Álvarez Salas',
      puesto: 'Coordinador de Logística',
      area: 'Operaciones',
      fechaIngreso: DateTime(2020, 12, 10),
      estado: 'activo',
      email: 'sergio.alvarez@company.com',
      telefono: '+52 55 4455 6677',
      ultimaEvaluacion: DateTime(2025, 10, 28),
      promedioEvaluacion: 4.4,
    ),
    Empleado(
      id: 'emp-035',
      nombre: 'Mónica',
      apellido: 'Gutiérrez Bernal',
      foto: 'avatar19.jpg',
      puesto: 'Analista de Procesos',
      area: 'Operaciones',
      fechaIngreso: DateTime(2021, 5, 18),
      estado: 'activo',
      email: 'monica.gutierrez@company.com',
      telefono: '+52 55 5566 7788',
      ultimaEvaluacion: DateTime(2025, 11, 3),
      promedioEvaluacion: 4.3,
    ),
    Empleado(
      id: 'emp-036',
      nombre: 'Alberto',
      apellido: 'Ruiz Chávez',
      puesto: 'Supervisor de Almacén',
      area: 'Operaciones',
      fechaIngreso: DateTime(2022, 2, 20),
      estado: 'activo',
      email: 'alberto.ruiz@company.com',
      telefono: '+52 55 6677 8899',
      ultimaEvaluacion: DateTime(2025, 10, 12),
      promedioEvaluacion: 4.1,
    ),
    Empleado(
      id: 'emp-037',
      nombre: 'Claudia',
      apellido: 'Montes Lara',
      puesto: 'Coordinadora de Producción',
      area: 'Operaciones',
      fechaIngreso: DateTime(2022, 7, 8),
      estado: 'activo',
      email: 'claudia.montes@company.com',
      telefono: '+52 55 7788 9900',
      ultimaEvaluacion: DateTime(2025, 11, 18),
      promedioEvaluacion: 4.5,
    ),
    Empleado(
      id: 'emp-038',
      nombre: 'Raúl',
      apellido: 'Molina Escobar',
      foto: 'avatar20.jpg',
      puesto: 'Especialista en Calidad',
      area: 'Operaciones',
      fechaIngreso: DateTime(2023, 3, 15),
      estado: 'activo',
      email: 'raul.molina@company.com',
      telefono: '+52 55 8899 0011',
    ),
    Empleado(
      id: 'emp-039',
      nombre: 'Beatriz',
      apellido: 'Cortés Robles',
      puesto: 'Asistente de Operaciones',
      area: 'Operaciones',
      fechaIngreso: DateTime(2023, 8, 10),
      estado: 'activo',
      email: 'beatriz.cortes@company.com',
      telefono: '+52 55 9900 1122',
    ),
    Empleado(
      id: 'emp-040',
      nombre: 'Francisco',
      apellido: 'Navarro Solís',
      foto: 'avatar21.jpg',
      puesto: 'Operador de Equipo',
      area: 'Operaciones',
      fechaIngreso: DateTime(2024, 1, 5),
      estado: 'activo',
      email: 'francisco.navarro@company.com',
      telefono: '+52 55 0011 2233',
    ),
    Empleado(
      id: 'emp-041',
      nombre: 'Sandra',
      apellido: 'Valdez Luna',
      puesto: 'Analista de Inventarios',
      area: 'Operaciones',
      fechaIngreso: DateTime(2024, 5, 12),
      estado: 'activo',
      email: 'sandra.valdez@company.com',
      telefono: '+52 55 1122 3344',
    ),
    Empleado(
      id: 'emp-042',
      nombre: 'Gerardo',
      apellido: 'Figueroa Ávila',
      puesto: 'Coordinador de Distribución',
      area: 'Operaciones',
      fechaIngreso: DateTime(2024, 10, 1),
      estado: 'evaluacion',
      email: 'gerardo.figueroa@company.com',
      telefono: '+52 55 2233 4455',
      notas: 'Evaluación de desempeño en proceso',
    ),

    // ---- FINANZAS (6 empleados) ----
    Empleado(
      id: 'emp-043',
      nombre: 'Jorge',
      apellido: 'Ramírez Contreras',
      foto: 'avatar22.jpg',
      puesto: 'Director Financiero',
      area: 'Finanzas',
      fechaIngreso: DateTime(2019, 2, 1),
      estado: 'activo',
      email: 'jorge.ramirez@company.com',
      telefono: '+52 55 3344 5566',
      ultimaEvaluacion: DateTime(2025, 12, 1),
      promedioEvaluacion: 4.9,
    ),
    Empleado(
      id: 'emp-044',
      nombre: 'Teresa',
      apellido: 'Domínguez Valle',
      puesto: 'Contador General',
      area: 'Finanzas',
      fechaIngreso: DateTime(2020, 6, 15),
      estado: 'activo',
      email: 'teresa.dominguez@company.com',
      telefono: '+52 55 4455 6677',
      ultimaEvaluacion: DateTime(2025, 11, 10),
      promedioEvaluacion: 4.6,
    ),
    Empleado(
      id: 'emp-045',
      nombre: 'Arturo',
      apellido: 'Mendoza Pacheco',
      foto: 'avatar23.jpg',
      puesto: 'Analista Financiero',
      area: 'Finanzas',
      fechaIngreso: DateTime(2021, 9, 10),
      estado: 'activo',
      email: 'arturo.mendoza@company.com',
      telefono: '+52 55 5566 7788',
      ultimaEvaluacion: DateTime(2025, 10, 22),
      promedioEvaluacion: 4.4,
    ),
    Empleado(
      id: 'emp-046',
      nombre: 'Gloria',
      apellido: 'Rivas Santana',
      puesto: 'Auxiliar Contable',
      area: 'Finanzas',
      fechaIngreso: DateTime(2022, 11, 5),
      estado: 'activo',
      email: 'gloria.rivas@company.com',
      telefono: '+52 55 6677 8899',
      ultimaEvaluacion: DateTime(2025, 11, 5),
      promedioEvaluacion: 4.2,
    ),
    Empleado(
      id: 'emp-047',
      nombre: 'Ernesto',
      apellido: 'Acosta Méndez',
      puesto: 'Tesorero',
      area: 'Finanzas',
      fechaIngreso: DateTime(2023, 4, 20),
      estado: 'activo',
      email: 'ernesto.acosta@company.com',
      telefono: '+52 55 7788 9900',
    ),
    Empleado(
      id: 'emp-048',
      nombre: 'Lorena',
      apellido: 'Velázquez Trejo',
      foto: 'avatar24.jpg',
      puesto: 'Analista de Cobranza',
      area: 'Finanzas',
      fechaIngreso: DateTime(2024, 7, 8),
      estado: 'activo',
      email: 'lorena.velazquez@company.com',
      telefono: '+52 55 8899 0011',
    ),

    // ---- MARKETING (8 empleados) ----
    Empleado(
      id: 'emp-049',
      nombre: 'Ana',
      apellido: 'Martínez Campos',
      foto: 'avatar25.jpg',
      puesto: 'Directora de Marketing',
      area: 'Marketing',
      fechaIngreso: DateTime(2020, 4, 10),
      estado: 'activo',
      email: 'ana.martinez@company.com',
      telefono: '+52 55 9900 1122',
      ultimaEvaluacion: DateTime(2025, 11, 28),
      promedioEvaluacion: 4.7,
    ),
    Empleado(
      id: 'emp-050',
      nombre: 'Rodrigo',
      apellido: 'Salinas Peña',
      puesto: 'Especialista en Redes Sociales',
      area: 'Marketing',
      fechaIngreso: DateTime(2021, 8, 15),
      estado: 'activo',
      email: 'rodrigo.salinas@company.com',
      telefono: '+52 55 0011 2233',
      ultimaEvaluacion: DateTime(2025, 10, 15),
      promedioEvaluacion: 4.4,
    ),
    Empleado(
      id: 'emp-051',
      nombre: 'Silvia',
      apellido: 'Bravo Herrera',
      foto: 'avatar26.jpg',
      puesto: 'Coordinadora de Contenidos',
      area: 'Marketing',
      fechaIngreso: DateTime(2022, 1, 20),
      estado: 'activo',
      email: 'silvia.bravo@company.com',
      telefono: '+52 55 1122 3344',
      ultimaEvaluacion: DateTime(2025, 11, 8),
      promedioEvaluacion: 4.5,
    ),
    Empleado(
      id: 'emp-052',
      nombre: 'Gustavo',
      apellido: 'Ríos Mora',
      puesto: 'Diseñador Gráfico',
      area: 'Marketing',
      fechaIngreso: DateTime(2022, 6, 5),
      estado: 'activo',
      email: 'gustavo.rios@company.com',
      telefono: '+52 55 2233 4455',
      ultimaEvaluacion: DateTime(2025, 10, 18),
      promedioEvaluacion: 4.3,
    ),
    Empleado(
      id: 'emp-053',
      nombre: 'Paola',
      apellido: 'Cordero Díaz',
      puesto: 'Analista de Marketing Digital',
      area: 'Marketing',
      fechaIngreso: DateTime(2023, 2, 10),
      estado: 'activo',
      email: 'paola.cordero@company.com',
      telefono: '+52 55 3344 5566',
    ),
    Empleado(
      id: 'emp-054',
      nombre: 'Mauricio',
      apellido: 'León Blanco',
      foto: 'avatar27.jpg',
      puesto: 'Community Manager',
      area: 'Marketing',
      fechaIngreso: DateTime(2023, 7, 18),
      estado: 'activo',
      email: 'mauricio.leon@company.com',
      telefono: '+52 55 4455 6677',
    ),
    Empleado(
      id: 'emp-055',
      nombre: 'Amanda',
      apellido: 'Ponce Gallardo',
      puesto: 'Especialista SEO',
      area: 'Marketing',
      fechaIngreso: DateTime(2024, 3, 5),
      estado: 'activo',
      email: 'amanda.ponce@company.com',
      telefono: '+52 55 5566 7788',
    ),
    Empleado(
      id: 'emp-056',
      nombre: 'Óscar',
      apellido: 'Padilla Cabrera',
      puesto: 'Asistente de Marketing',
      area: 'Marketing',
      fechaIngreso: DateTime(2024, 8, 12),
      estado: 'activo',
      email: 'oscar.padilla@company.com',
      telefono: '+52 55 6677 8899',
    ),

    // ---- SOPORTE AL CLIENTE (9 empleados) ----
    Empleado(
      id: 'emp-057',
      nombre: 'Pedro',
      apellido: 'Hernández Maldonado',
      foto: 'avatar28.jpg',
      puesto: 'Gerente de Soporte',
      area: 'Soporte al Cliente',
      fechaIngreso: DateTime(2020, 7, 1),
      estado: 'activo',
      email: 'pedro.hernandez@company.com',
      telefono: '+52 55 7788 9900',
      ultimaEvaluacion: DateTime(2025, 11, 20),
      promedioEvaluacion: 4.6,
    ),
    Empleado(
      id: 'emp-058',
      nombre: 'Rosa',
      apellido: 'Miranda Ochoa',
      puesto: 'Supervisor de Call Center',
      area: 'Soporte al Cliente',
      fechaIngreso: DateTime(2021, 10, 12),
      estado: 'activo',
      email: 'rosa.miranda@company.com',
      telefono: '+52 55 8899 0011',
      ultimaEvaluacion: DateTime(2025, 10, 25),
      promedioEvaluacion: 4.4,
    ),
    Empleado(
      id: 'emp-059',
      nombre: 'Ignacio',
      apellido: 'Serrano Villegas',
      foto: 'avatar29.jpg',
      puesto: 'Agente de Soporte',
      area: 'Soporte al Cliente',
      fechaIngreso: DateTime(2022, 3, 8),
      estado: 'activo',
      email: 'ignacio.serrano@company.com',
      telefono: '+52 55 9900 1122',
      ultimaEvaluacion: DateTime(2025, 11, 2),
      promedioEvaluacion: 4.2,
    ),
    Empleado(
      id: 'emp-060',
      nombre: 'Olga',
      apellido: 'Carrillo Bautista',
      puesto: 'Agente de Soporte',
      area: 'Soporte al Cliente',
      fechaIngreso: DateTime(2022, 8, 15),
      estado: 'activo',
      email: 'olga.carrillo@company.com',
      telefono: '+52 55 0011 2233',
      ultimaEvaluacion: DateTime(2025, 10, 10),
      promedioEvaluacion: 4.1,
    ),
    Empleado(
      id: 'emp-061',
      nombre: 'Mario',
      apellido: 'Palacios Juárez',
      puesto: 'Agente de Soporte',
      area: 'Soporte al Cliente',
      fechaIngreso: DateTime(2023, 1, 20),
      estado: 'activo',
      email: 'mario.palacios@company.com',
      telefono: '+52 55 1122 3344',
    ),
    Empleado(
      id: 'emp-062',
      nombre: 'Cristina',
      apellido: 'Durán Esquivel',
      foto: 'avatar30.jpg',
      puesto: 'Agente de Soporte',
      area: 'Soporte al Cliente',
      fechaIngreso: DateTime(2023, 6, 5),
      estado: 'activo',
      email: 'cristina.duran@company.com',
      telefono: '+52 55 2233 4455',
    ),
    Empleado(
      id: 'emp-063',
      nombre: 'Tomás',
      apellido: 'Zamora Cuevas',
      puesto: 'Analista de Satisfacción',
      area: 'Soporte al Cliente',
      fechaIngreso: DateTime(2023, 11, 10),
      estado: 'activo',
      email: 'tomas.zamora@company.com',
      telefono: '+52 55 3344 5566',
    ),
    Empleado(
      id: 'emp-064',
      nombre: 'Verónica',
      apellido: 'Aguilar Sandoval',
      puesto: 'Agente de Soporte',
      area: 'Soporte al Cliente',
      fechaIngreso: DateTime(2024, 4, 18),
      estado: 'activo',
      email: 'veronica.aguilar@company.com',
      telefono: '+52 55 4455 6677',
    ),
    Empleado(
      id: 'emp-065',
      nombre: 'Uriel',
      apellido: 'Espinoza Cortés',
      foto: 'avatar31.jpg',
      puesto: 'Agente de Soporte',
      area: 'Soporte al Cliente',
      fechaIngreso: DateTime(2024, 9, 2),
      estado: 'activo',
      email: 'uriel.espinoza@company.com',
      telefono: '+52 55 5566 7788',
    ),
  ];

  /// ========================================================================
  /// ASISTENCIAS (generadas dinámicamente para el mes actual)
  /// ========================================================================
  static List<Asistencia> get asistencias {
    final List<Asistencia> lista = [];
    final DateTime hoy = DateTime.now();

    // Generar registros para empleados activos del mes actual
    for (var empleado in empleados.where((e) => e.estado == 'activo')) {
      for (int dia = 1; dia <= hoy.day; dia++) {
        final fecha = DateTime(hoy.year, hoy.month, dia);

        // Saltar fines de semana (sábado=6, domingo=7)
        if (fecha.weekday == 6 || fecha.weekday == 7) continue;

        // 80% presente, 10% tarde, 5% falta justificada, 5% falta
        final double probabilidad = (dia * empleado.id.hashCode) % 100 / 100.0;

        String tipo;
        TimeOfDay? entrada;
        TimeOfDay? salida;
        int? minutosRetraso;
        String? nota;

        if (probabilidad <= 0.80) {
          // Presente (80%)
          tipo = 'presente';
          entrada = const TimeOfDay(hour: 9, minute: 0);
          salida = const TimeOfDay(hour: 18, minute: 0);
        } else if (probabilidad <= 0.90) {
          // Tarde (10%)
          tipo = 'tarde';
          minutosRetraso = 15 + (dia % 45); // 15-60 minutos
          entrada = TimeOfDay(hour: 9, minute: minutosRetraso);
          salida = const TimeOfDay(hour: 18, minute: 0);
          nota = 'Tráfico vehicular';
        } else if (probabilidad <= 0.95) {
          // Falta justificada (5%)
          tipo = 'justificada';
          nota = 'Cita médica';
        } else {
          // Falta (5%)
          tipo = 'falta';
          nota = 'Inasistencia sin justificación';
        }

        lista.add(Asistencia(
          id: 'asist-${empleado.id}-${fecha.year}${fecha.month.toString().padLeft(2, '0')}${dia.toString().padLeft(2, '0')}',
          empleadoId: empleado.id,
          fecha: fecha,
          tipo: tipo,
          horaEntrada: entrada,
          horaSalida: salida,
          nota: nota,
          minutosRetraso: minutosRetraso,
        ));
      }
    }

    return lista;
  }

  /// ========================================================================
  /// EVALUACIONES (20-30 evaluaciones completadas y pendientes)
  /// ========================================================================
  static final List<Evaluacion> evaluaciones = [
    Evaluacion(
      id: 'eval-001',
      empleadoId: 'emp-001',
      fecha: DateTime(2025, 11, 20),
      competencias: {
        'liderazgo': 5,
        'trabajo_equipo': 5,
        'tecnico': 5,
        'comunicacion': 4,
        'resolucion_problemas': 5,
      },
      comentario:
          'Excelente desempeño como Director de Tecnología. Liderazgo ejemplar.',
      evaluador: 'CEO - María Fernández Luna',
      estado: 'completada',
      planMejora:
          'Continuar desarrollando habilidades de comunicación estratégica.',
    ),
    Evaluacion(
        id: 'eval-002',
        empleadoId: 'emp-002',
        fecha: DateTime(2025, 10, 15),
        competencias: {
          'liderazgo': 4,
          'trabajo_equipo': 5,
          'tecnico': 5,
          'comunicacion': 4,
          'resolucion_problemas': 5,
        },
        comentario:
            'Desarrolladora altamente competente con excelentes capacidades técnicas.',
        evaluador: 'Carlos Méndez García',
        estado: 'completada'),
    Evaluacion(
        id: 'eval-003',
        empleadoId: 'emp-005',
        fecha: DateTime(2025, 11, 28),
        competencias: {
          'liderazgo': 5,
          'trabajo_equipo': 5,
          'tecnico': 5,
          'comunicacion': 4,
          'resolucion_problemas': 5,
        },
        comentario:
            'Ingeniero DevOps excepcional. Ha optimizado significativamente nuestros procesos.',
        evaluador: 'Carlos Méndez García',
        estado: 'completada'),
    Evaluacion(
      id: 'eval-004',
      empleadoId: 'emp-013',
      fecha: DateTime(2025, 11, 25),
      competencias: {
        'liderazgo': 5,
        'trabajo_equipo': 5,
        'tecnico': 5,
        'comunicacion': 5,
        'resolucion_problemas': 4,
      },
      comentario: 'Liderazgo ejemplar en el área de Recursos Humanos.',
      evaluador: 'CEO - Jorge Ramírez',
      estado: 'completada',
      planMejora: 'Implementar nuevas estrategias de retención de talento.',
    ),
    Evaluacion(
        id: 'eval-005',
        empleadoId: 'emp-018',
        fecha: DateTime(2025, 12, 2),
        competencias: {
          'liderazgo': 5,
          'trabajo_equipo': 4,
          'tecnico': 5,
          'comunicacion': 5,
          'resolucion_problemas': 4,
        },
        comentario:
            'Director Comercial con resultados sobresalientes en ventas.',
        evaluador: 'CEO - Jorge Ramírez',
        estado: 'completada'),
    Evaluacion(
        id: 'eval-006',
        empleadoId: 'emp-019',
        fecha: DateTime(2025, 11, 18),
        competencias: {
          'liderazgo': 5,
          'trabajo_equipo': 5,
          'tecnico': 4,
          'comunicacion': 5,
          'resolucion_problemas': 4,
        },
        comentario: 'Gerente de Ventas con excelente gestión de equipo.',
        evaluador: 'Roberto Sánchez Cruz',
        estado: 'completada'),
    Evaluacion(
        id: 'eval-007',
        empleadoId: 'emp-033',
        fecha: DateTime(2025, 11, 22),
        competencias: {
          'liderazgo': 5,
          'trabajo_equipo': 5,
          'tecnico': 5,
          'comunicacion': 4,
          'resolucion_problemas': 5,
        },
        comentario: 'Gerente de Operaciones extremadamente competente.',
        evaluador: 'CEO - Jorge Ramírez',
        estado: 'completada'),
    Evaluacion(
        id: 'eval-008',
        empleadoId: 'emp-043',
        fecha: DateTime(2025, 12, 1),
        competencias: {
          'liderazgo': 5,
          'trabajo_equipo': 5,
          'tecnico': 5,
          'comunicacion': 5,
          'resolucion_problemas': 4,
        },
        comentario: 'Director Financiero con gestión impecable.',
        evaluador: 'CEO - Jorge Ramírez',
        estado: 'completada'),
    Evaluacion(
        id: 'eval-009',
        empleadoId: 'emp-049',
        fecha: DateTime(2025, 11, 28),
        competencias: {
          'liderazgo': 5,
          'trabajo_equipo': 4,
          'tecnico': 5,
          'comunicacion': 5,
          'resolucion_problemas': 4,
        },
        comentario: 'Directora de Marketing con estrategias innovadoras.',
        evaluador: 'CEO - Jorge Ramírez',
        estado: 'completada'),
    Evaluacion(
        id: 'eval-010',
        empleadoId: 'emp-057',
        fecha: DateTime(2025, 11, 20),
        competencias: {
          'liderazgo': 5,
          'trabajo_equipo': 5,
          'tecnico': 4,
          'comunicacion': 5,
          'resolucion_problemas': 4,
        },
        comentario: 'Gerente de Soporte con excelente atención al cliente.',
        evaluador: 'CEO - Jorge Ramírez',
        estado: 'completada'),
    // Evaluaciones programadas (pendientes)
    Evaluacion(
        id: 'eval-011',
        empleadoId: 'emp-007',
        fecha: DateTime(2026, 1, 15),
        competencias: {},
        comentario: '',
        evaluador: 'Carlos Méndez García',
        estado: 'programada'),
    Evaluacion(
        id: 'eval-012',
        empleadoId: 'emp-023',
        fecha: DateTime(2026, 1, 18),
        competencias: {},
        comentario: '',
        evaluador: 'Roberto Sánchez Cruz',
        estado: 'programada'),
    Evaluacion(
        id: 'eval-013',
        empleadoId: 'emp-042',
        fecha: DateTime(2026, 1, 20),
        competencias: {},
        comentario: '',
        evaluador: 'Laura Torres Paredes',
        estado: 'programada'),
    Evaluacion(
        id: 'eval-014',
        empleadoId: 'emp-010',
        fecha: DateTime(2025, 12, 10),
        competencias: {
          'liderazgo': 4,
          'trabajo_equipo': 4,
          'tecnico': 4,
          'comunicacion': 4,
          'resolucion_problemas': 4,
        },
        comentario: 'Desarrolladora frontend con buen desempeño general.',
        evaluador: 'Carlos Méndez García',
        estado: 'completada'),
    Evaluacion(
        id: 'eval-015',
        empleadoId: 'emp-020',
        fecha: DateTime(2025, 10, 25),
        competencias: {
          'liderazgo': 4,
          'trabajo_equipo': 5,
          'tecnico': 4,
          'comunicacion': 5,
          'resolucion_problemas': 4,
        },
        comentario: 'Ejecutivo de Ventas con buen desempeño comercial.',
        evaluador: 'Roberto Sánchez Cruz',
        estado: 'completada'),
    Evaluacion(
        id: 'eval-016',
        empleadoId: 'emp-034',
        fecha: DateTime(2025, 10, 28),
        competencias: {
          'liderazgo': 4,
          'trabajo_equipo': 5,
          'tecnico': 4,
          'comunicacion': 4,
          'resolucion_problemas': 5,
        },
        comentario: 'Coordinador de Logística eficiente y organizado.',
        evaluador: 'Laura Torres Paredes',
        estado: 'completada'),
    Evaluacion(
        id: 'eval-017',
        empleadoId: 'emp-044',
        fecha: DateTime(2025, 11, 10),
        competencias: {
          'liderazgo': 4,
          'trabajo_equipo': 5,
          'tecnico': 5,
          'comunicacion': 4,
          'resolucion_problemas': 5,
        },
        comentario: 'Contador General con conocimientos sólidos.',
        evaluador: 'Jorge Ramírez Contreras',
        estado: 'completada'),
    Evaluacion(
        id: 'eval-018',
        empleadoId: 'emp-050',
        fecha: DateTime(2025, 10, 15),
        competencias: {
          'liderazgo': 4,
          'trabajo_equipo': 5,
          'tecnico': 4,
          'comunicacion': 5,
          'resolucion_problemas': 4,
        },
        comentario: 'Especialista en Redes Sociales creativo y efectivo.',
        evaluador: 'Ana Martínez Campos',
        estado: 'completada'),
    Evaluacion(
        id: 'eval-019',
        empleadoId: 'emp-058',
        fecha: DateTime(2025, 10, 25),
        competencias: {
          'liderazgo': 4,
          'trabajo_equipo': 5,
          'tecnico': 4,
          'comunicacion': 5,
          'resolucion_problemas': 4,
        },
        comentario: 'Supervisora de Call Center con buena gestión de equipo.',
        evaluador: 'Pedro Hernández Maldonado',
        estado: 'completada'),
    Evaluacion(
        id: 'eval-020',
        empleadoId: 'emp-003',
        fecha: DateTime(2025, 12, 5),
        competencias: {
          'liderazgo': 4,
          'trabajo_equipo': 4,
          'tecnico': 5,
          'comunicacion': 4,
          'resolucion_problemas': 4,
        },
        comentario: 'Desarrollador Full Stack competente.',
        evaluador: 'Carlos Méndez García',
        estado: 'completada'),
  ];

  /// ========================================================================
  /// VACANTES (5 vacantes abiertas y cerradas)
  /// ========================================================================
  static final List<Vacante> vacantes = [
    Vacante(
      id: 'vac-001',
      titulo: 'Desarrollador Backend Senior',
      area: 'Tecnología e Innovación',
      descripcion:
          'Buscamos desarrollador backend con experiencia en Node.js, Python o Java para proyectos de gran escala.',
      estado: 'abierta',
      candidatosTotal: 8,
      fechaApertura: DateTime(2025, 12, 1),
      requisitos: [
        '3+ años de experiencia en desarrollo backend',
        'Dominio de bases de datos SQL y NoSQL',
        'Conocimientos en arquitectura de microservicios',
        'Experiencia con APIs RESTful',
      ],
    ),
    Vacante(
      id: 'vac-002',
      titulo: 'Ejecutivo de Ventas',
      area: 'Ventas y Comercial',
      descripcion:
          'Ejecutivo comercial proactivo para expansión de cartera de clientes corporativos.',
      estado: 'abierta',
      candidatosTotal: 12,
      fechaApertura: DateTime(2025, 11, 20),
      requisitos: [
        '2+ años de experiencia en ventas B2B',
        'Habilidades de negociación',
        'Orientación a resultados',
        'Manejo de CRM',
      ],
    ),
    Vacante(
      id: 'vac-003',
      titulo: 'Diseñador UX/UI',
      area: 'Marketing',
      descripcion:
          'Diseñador creativo para desarrollo de interfaces web y móviles centradas en el usuario.',
      estado: 'en_proceso',
      candidatosTotal: 6,
      fechaApertura: DateTime(2025, 11, 15),
      requisitos: [
        'Portafolio demostrable',
        'Dominio de Figma, Adobe XD',
        'Conocimientos de usabilidad y accesibilidad',
        'Experiencia en diseño responsive',
      ],
    ),
    Vacante(
      id: 'vac-004',
      titulo: 'Coordinador de Logística',
      area: 'Operaciones',
      descripcion:
          'Coordinador para optimización de procesos logísticos y cadena de suministro.',
      estado: 'abierta',
      candidatosTotal: 5,
      fechaApertura: DateTime(2025, 12, 5),
      requisitos: [
        'Experiencia en logística y distribución',
        'Conocimientos en software de gestión de inventarios',
        'Capacidad analítica',
        'Disponibilidad de horarios',
      ],
    ),
    Vacante(
      id: 'vac-005',
      titulo: 'Analista Financiero',
      area: 'Finanzas',
      descripcion:
          'Analista para elaboración de reportes financieros y proyecciones presupuestales.',
      estado: 'cerrada',
      candidatosTotal: 10,
      fechaApertura: DateTime(2025, 10, 10),
      fechaCierre: DateTime(2025, 11, 30),
      requisitos: [
        'Licenciatura en Finanzas, Contabilidad o afín',
        'Experiencia en análisis financiero',
        'Dominio de Excel avanzado',
        'Conocimiento en ERP',
      ],
    ),
  ];

  /// ========================================================================
  /// CANDIDATOS (15-20 candidatos en diferentes etapas)
  /// ========================================================================
  static final List<Candidato> candidatos = [
    // Candidatos para vac-001 (Desarrollador Backend Senior)
    Candidato(
      id: 'cand-001',
      vacanteId: 'vac-001',
      nombre: 'Juan Carlos Pérez',
      email: 'jc.perez@email.com',
      telefono: '+52 55 1111 2222',
      estado: 'revision',
      fechaAplicacion: DateTime(2025, 12, 2),
      cv: 'cv_jc_perez.pdf',
      notas: 'Experiencia en Node.js y MongoDB',
    ),
    Candidato(
      id: 'cand-002',
      vacanteId: 'vac-001',
      nombre: 'María Dolores Sánchez',
      email: 'md.sanchez@email.com',
      telefono: '+52 33 2222 3333',
      estado: 'entrevista_agendada',
      fechaAplicacion: DateTime(2025, 12, 3),
      cv: 'cv_md_sanchez.pdf',
      notas: 'Entrevista programada para el 10 de enero',
    ),
    Candidato(
      id: 'cand-003',
      vacanteId: 'vac-001',
      nombre: 'Luis Fernando Mora',
      email: 'lf.mora@email.com',
      telefono: '+52 81 3333 4444',
      estado: 'entrevista_completada',
      fechaAplicacion: DateTime(2025, 12, 1),
      cv: 'cv_lf_mora.pdf',
      notas: 'Excelente perfil técnico, en evaluación final',
    ),
    Candidato(
      id: 'cand-004',
      vacanteId: 'vac-001',
      nombre: 'Ana Patricia Rojas',
      email: 'ap.rojas@email.com',
      estado: 'rechazado',
      fechaAplicacion: DateTime(2025, 12, 1),
      cv: 'cv_ap_rojas.pdf',
      notas: 'Experiencia insuficiente',
    ),

    // Candidatos para vac-002 (Ejecutivo de Ventas)
    Candidato(
      id: 'cand-005',
      vacanteId: 'vac-002',
      nombre: 'Roberto Álvarez',
      email: 'r.alvarez@email.com',
      telefono: '+52 55 4444 5555',
      estado: 'oferta_enviada',
      fechaAplicacion: DateTime(2025, 11, 22),
      cv: 'cv_r_alvarez.pdf',
      notas: 'Oferta económica enviada el 5 de diciembre',
    ),
    Candidato(
      id: 'cand-006',
      vacanteId: 'vac-002',
      nombre: 'Sofía Gutiérrez',
      email: 's.gutierrez@email.com',
      telefono: '+52 33 5555 6666',
      estado: 'entrevista_completada',
      fechaAplicacion: DateTime(2025, 11, 25),
      cv: 'cv_s_gutierrez.pdf',
      notas: 'Buena actitud comercial',
    ),
    Candidato(
      id: 'cand-007',
      vacanteId: 'vac-002',
      nombre: 'Diego Torres',
      email: 'd.torres@email.com',
      telefono: '+52 81 6666 7777',
      estado: 'revision',
      fechaAplicacion: DateTime(2025, 11, 28),
      cv: 'cv_d_torres.pdf',
    ),
    Candidato(
      id: 'cand-008',
      vacanteId: 'vac-002',
      nombre: 'Valeria Castro',
      email: 'v.castro@email.com',
      estado: 'entrevista_agendada',
      fechaAplicacion: DateTime(2025, 11, 26),
      cv: 'cv_v_castro.pdf',
      notas: 'Entrevista el 12 de enero',
    ),

    // Candidatos para vac-003 (Diseñador UX/UI)
    Candidato(
      id: 'cand-009',
      vacanteId: 'vac-003',
      nombre: 'Fernanda Martínez',
      email: 'f.martinez@email.com',
      telefono: '+52 55 7777 8888',
      estado: 'entrevista_completada',
      fechaAplicacion: DateTime(2025, 11, 17),
      cv: 'cv_f_martinez.pdf',
      notas: 'Excelente portafolio, prueba técnica aprobada',
    ),
    Candidato(
      id: 'cand-010',
      vacanteId: 'vac-003',
      nombre: 'Pablo Mendoza',
      email: 'p.mendoza@email.com',
      telefono: '+52 33 8888 9999',
      estado: 'revision',
      fechaAplicacion: DateTime(2025, 11, 18),
      cv: 'cv_p_mendoza.pdf',
    ),
    Candidato(
      id: 'cand-011',
      vacanteId: 'vac-003',
      nombre: 'Daniela Ramírez',
      email: 'd.ramirez@email.com',
      estado: 'rechazado',
      fechaAplicacion: DateTime(2025, 11, 16),
      cv: 'cv_d_ramirez.pdf',
      notas: 'Portafolio no cumple con requisitos',
    ),

    // Candidatos para vac-004 (Coordinador de Logística)
    Candidato(
      id: 'cand-012',
      vacanteId: 'vac-004',
      nombre: 'Miguel Hernández',
      email: 'm.hernandez@email.com',
      telefono: '+52 81 9999 0000',
      estado: 'revision',
      fechaAplicacion: DateTime(2025, 12, 6),
      cv: 'cv_m_hernandez.pdf',
      notas: 'Experiencia en distribución',
    ),
    Candidato(
      id: 'cand-013',
      vacanteId: 'vac-004',
      nombre: 'Laura Jiménez',
      email: 'l.jimenez@email.com',
      telefono: '+52 55 0000 1111',
      estado: 'entrevista_agendada',
      fechaAplicacion: DateTime(2025, 12, 7),
      cv: 'cv_l_jimenez.pdf',
      notas: 'Entrevista el 14 de enero',
    ),

    // Candidatos para vac-005 (Analista Financiero - CERRADA)
    Candidato(
      id: 'cand-014',
      vacanteId: 'vac-005',
      nombre: 'Carlos Ruiz',
      email: 'c.ruiz@email.com',
      telefono: '+52 33 1111 2222',
      estado: 'contratado',
      fechaAplicacion: DateTime(2025, 10, 12),
      cv: 'cv_c_ruiz.pdf',
      notas: 'Candidato seleccionado, inicia el 15 de enero',
    ),
    Candidato(
      id: 'cand-015',
      vacanteId: 'vac-005',
      nombre: 'Patricia Vega',
      email: 'p.vega@email.com',
      estado: 'rechazado',
      fechaAplicacion: DateTime(2025, 10, 15),
      cv: 'cv_p_vega.pdf',
      notas: 'Segundo lugar, no seleccionado',
    ),
  ];

  /// ========================================================================
  /// NÓMINA (periodos de nómina simplificados)
  /// ========================================================================
  static final List<Nomina> nominas = [
    Nomina(
      id: 'nom-001',
      periodo: DateTime(2025, 11, 1),
      estado: 'pagada',
      empleadosTotal: 62,
      fechaPago: DateTime(2025, 12, 1),
    ),
    Nomina(
      id: 'nom-002',
      periodo: DateTime(2025, 12, 1),
      estado: 'calculada',
      empleadosTotal: 63,
      fechaPago: DateTime(2026, 1, 2),
    ),
    Nomina(
      id: 'nom-003',
      periodo: DateTime(2026, 1, 1),
      estado: 'pendiente',
      empleadosTotal: 65,
    ),
  ];

  /// ========================================================================
  /// MÉTODOS UTILITARIOS
  /// ========================================================================

  /// Obtener empleado por ID
  static Empleado? getEmpleadoById(String id) {
    try {
      return empleados.firstWhere((e) => e.id == id);
    } catch (e) {
      return null;
    }
  }

  /// Obtener empleados por área
  static List<Empleado> getEmpleadosByArea(String area) {
    return empleados.where((e) => e.area == area).toList();
  }

  /// Obtener empleados activos
  static List<Empleado> get empleadosActivos {
    return empleados.where((e) => e.estado == 'activo').toList();
  }

  /// Obtener asistencias de un empleado
  static List<Asistencia> getAsistenciasByEmpleadoId(String empleadoId) {
    return asistencias.where((a) => a.empleadoId == empleadoId).toList();
  }

  /// Obtener evaluaciones de un empleado
  static List<Evaluacion> getEvaluacionesByEmpleadoId(String empleadoId) {
    return evaluaciones.where((e) => e.empleadoId == empleadoId).toList();
  }

  /// Obtener candidatos de una vacante
  static List<Candidato> getCandidatosByVacanteId(String vacanteId) {
    return candidatos.where((c) => c.vacanteId == vacanteId).toList();
  }

  /// Obtener área por nombre
  static Area? getAreaByNombre(String nombre) {
    try {
      return areas.firstWhere((a) => a.nombre == nombre);
    } catch (e) {
      return null;
    }
  }
}
