# Control de Horas Extras

Aplicación móvil desarrollada con Flutter para registrar y administrar las horas extras de los técnicos, consultar sus acumulados y gestionar información relacionada con el equipo de trabajo.

## 1. Información del proyecto

| Dato | Información |
|---|---|
| Proyecto | Control de Horas Extras |
| Autor | Ricardo Miguel Iñiguez Valencia |
| GitHub | [@rinigueztn0505-cyber](https://github.com/rinigueztn0505-cyber) |
| Repositorio | [control_horas_extras](https://github.com/rinigueztn0505-cyber/control_horas_extras) |
| Asignatura | Programación para Dispositivos Móviles |
| Docente | Gregorio Cruz |
| Institución | Universidad Ecotec |

### Integrantes

- Ricardo Miguel Iñiguez Valencia
- José — completar apellidos y usuario de GitHub.
- Jhon — completar apellidos y usuario de GitHub.

## 2. Funcionalidades

- Selección de usuario y acceso a perfiles.
- Registro de horas extras con información del técnico, fechas, horarios y actividad.
- Cálculo de horas registradas.
- Administración de técnicos: agregar, modificar y eliminar.
- Consulta de resúmenes de horas extras.
- Consulta de feriados nacionales de Ecuador mediante una API REST.
- Validación de formularios y horarios.
- Indicadores de carga, mensajes de error y opción para reintentar consultas.
- Persistencia local de información y preferencias.
- Cambio entre tema claro y oscuro, conservando la selección al cerrar y volver a abrir la aplicación.

## 3. Tecnologías y paquetes

| Tecnología o paquete | Uso |
|---|---|
| Flutter | Desarrollo de la aplicación móvil |
| Dart | Lenguaje de programación |
| provider | Gestión de estado |
| go_router | Navegación entre pantallas |
| http | Solicitudes HTTP a la API |
| shared_preferences | Almacenamiento local de preferencias y datos |
| material_ui | Componentes de interfaz |
| Nager.Date API | Consulta de feriados nacionales |

## 4. API REST

Se utiliza el servicio Nager.Date para consultar los feriados nacionales de Ecuador.

Endpoint:

`https://date.nager.at/api/v3/PublicHolidays/2026/EC`

La aplicación realiza solicitudes HTTP mediante el paquete `http`, procesa la respuesta JSON y convierte los datos en objetos del modelo `Feriado`.

La consulta contempla el manejo de respuestas HTTP y errores de conexión.

Documentación: https://date.nager.at/

## 5. Investigación individual: tema claro y oscuro persistente

**Tema investigado:** implementación de temas claro y oscuro en Flutter y almacenamiento de preferencias locales.

Se implementó un proveedor denominado `TemaProvider`, encargado de administrar el estado del tema de la aplicación.

La configuración utiliza las propiedades `theme`, `darkTheme` y `themeMode` de `MaterialApp`. Para conservar la selección del usuario se utiliza `SharedPreferences`, que almacena el valor de la preferencia y permite recuperarlo cuando se inicia nuevamente la aplicación.

La opción de cambio de tema está disponible desde la pantalla de perfil.

**Fuentes de consulta:**

- Flutter. Themes: https://docs.flutter.dev/cookbook/design/themes
- Flutter API. MaterialApp: https://api.flutter.dev/flutter/material/MaterialApp-class.html
- shared_preferences: https://pub.dev/packages/shared_preferences
- Flutter. Persist data with shared_preferences: https://docs.flutter.dev/cookbook/persistence/key-value

## 6. Estructura del proyecto

```text
lib/
├── data/
├── models/
├── providers/
├── screens/
├── services/
├── utils/
├── widgets/
└── main.dart

assets/
├── images/
└── icon/
```

## 7. Instalación y ejecución

Requisitos:

- Flutter SDK.
- Dart SDK compatible con el proyecto.
- Android Studio o Visual Studio Code.
- Emulador Android o dispositivo físico.

Clonar el repositorio:

```bash
git clone https://github.com/rinigueztn0505-cyber/control_horas_extras.git
```

Ingresar al proyecto:

```bash
cd control_horas_extras
```

Instalar dependencias:

```bash
flutter pub get
```

Verificar el proyecto:

```bash
flutter analyze
```

Ejecutar la aplicación:

```bash
flutter run
```

## 8. Evidencias de la aplicación

Agregar capturas de las pantallas principales:

- Selección de usuario.
- Inicio.
- Técnicos.
- Perfil.
- Registro de horas extras.
- Resumen.
- Consulta de feriados.
- Tema oscuro.

Las capturas deben mostrar el funcionamiento de la aplicación y sus principales características.

## 9. Colaboración en GitHub

Repositorio principal:

https://github.com/rinigueztn0505-cyber/control_horas_extras

La actividad contempla el trabajo colaborativo mediante ramas, issues y pull requests para implementar mejoras en los repositorios de los integrantes.

**Pull requests recibidos y fusionados:** completar cuando se hayan revisado y aceptado las contribuciones de los compañeros.

**Contribuciones realizadas a otros repositorios:** completar con los enlaces de los issues y pull requests correspondientes.

## 10. Uso de inteligencia artificial

Se utilizó ChatGPT como herramienta de apoyo para investigar la documentación de Flutter, comprender el funcionamiento de los temas, orientar la implementación y revisar aspectos técnicos del proyecto.

La integración del código, las pruebas de funcionamiento y la validación de la aplicación fueron realizadas durante el desarrollo del proyecto.

## 11. Entrega

**APK:** pendiente de agregar enlace de descarga.

**Video demostrativo:** pendiente de agregar enlace, si se utiliza esta modalidad.

---

Proyecto académico desarrollado para la asignatura Programación para Dispositivos Móviles de la Universidad Ecotec.