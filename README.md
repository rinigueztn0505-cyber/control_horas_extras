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

| Integrante | Usuario de GitHub |
|---|---|
| Ricardo Miguel Iñiguez Valencia | [rinigueztn0505-cyber](https://github.com/rinigueztn0505-cyber) |
| José Yépez | [Santiago-1983](https://github.com/Santiago-1983) |
| Jhon Rizzo | [Jotiux](https://github.com/Jotiux) |

## 2. Funcionalidades

- Selección de usuario y acceso a perfiles.
- Registro de horas extras con información del técnico, fechas, horarios y actividad.
- Cálculo de horas registradas.
- Administración de técnicos: agregar, modificar y eliminar.
- Consulta de resúmenes de horas extras, incluido el resumen por rol.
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

**Endpoint de consulta para 2026:**

`https://date.nager.at/api/v3/PublicHolidays/2026/EC`

La aplicación realiza solicitudes HTTP mediante el paquete `http`, procesa la respuesta JSON y convierte los datos en objetos del modelo `Feriado`. La consulta contempla el manejo de respuestas HTTP y errores de conexión.

Documentación oficial: [Nager.Date API](https://date.nager.at/).

## 5. Investigación individual: tema claro y oscuro persistente

**Tema investigado:** implementación de temas claro y oscuro en Flutter y almacenamiento de preferencias locales.

Se implementó un proveedor denominado `TemaProvider`, encargado de administrar el estado del tema de la aplicación. La configuración utiliza las propiedades `theme`, `darkTheme` y `themeMode` de `MaterialApp`. Para conservar la selección del usuario se utiliza `SharedPreferences`, que almacena el valor de la preferencia y permite recuperarlo cuando se inicia nuevamente la aplicación.

La opción de cambio de tema está disponible desde la pantalla de perfil.

**Fuentes de consulta:**

- Flutter. [Themes](https://docs.flutter.dev/cookbook/design/themes).
- Flutter API. [MaterialApp](https://api.flutter.dev/flutter/material/MaterialApp-class.html).
- [shared_preferences](https://pub.dev/packages/shared_preferences).
- Flutter. [Persist data with shared_preferences](https://docs.flutter.dev/cookbook/persistence/key-value).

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

### Requisitos

- Flutter SDK.
- Dart SDK compatible con el proyecto.
- Android Studio o Visual Studio Code.
- Emulador Android o dispositivo físico.

### Clonar el repositorio

```bash
git clone https://github.com/rinigueztn0505-cyber/control_horas_extras.git
```

### Ingresar al proyecto

```bash
cd control_horas_extras
```

### Instalar dependencias

```bash
flutter pub get
```

### Verificar el proyecto

```bash
flutter analyze
```

### Ejecutar la aplicación

```bash
flutter run
```

## 8. Evidencias de la aplicación

Las siguientes capturas muestran las principales pantallas y funcionalidades de la aplicación.

<table>
  <tr>
    <td align="center" width="50%">
      <strong>Selección de usuario</strong><br><br>
      <img width="150" alt="Selección de usuario" src="https://github.com/user-attachments/assets/ec92bbf2-6ffc-4de5-91e0-2cace4510687" />
    </td>
    <td align="center" width="50%">
      <strong>Inicio</strong><br><br>
      <img width="150" alt="Inicio" src="https://github.com/user-attachments/assets/4e5e99e4-bc50-47cf-b6c1-83f0b0b2e63a" />
    </td>
  </tr>
  <tr>
    <td align="center" width="50%">
      <strong>Técnicos</strong><br><br>
      <img width="150" alt="Técnicos" src="https://github.com/user-attachments/assets/c4825d0e-9119-452d-9db8-09affbe52609" />
    </td>
    <td align="center" width="50%">
      <strong>Perfil</strong><br><br>
      <img width="150" alt="Perfil" src="https://github.com/user-attachments/assets/564a417c-1d0e-4d77-bfbd-6bf35de7ea99" />
    </td>
  </tr>
  <tr>
    <td align="center" width="50%">
      <strong>Registro de horas extras</strong><br><br>
      <img width="150" alt="Registro de horas extras" src="https://github.com/user-attachments/assets/ed49ac05-060a-4cfd-a241-576ee477138d" />
    </td>
    <td align="center" width="50%">
      <strong>Resumen de horas extras</strong><br><br>
      <img width="150" alt="Resumen de horas extras" src="https://github.com/user-attachments/assets/6689e0ff-702a-48e9-a438-15796b0260da" />
    </td>
  </tr>
  <tr>
    <td align="center" width="50%">
      <strong>Consulta de feriados</strong><br><br>
      <img width="150" alt="Consulta de feriados" src="https://github.com/user-attachments/assets/e79ef336-49c8-4750-aa31-3abae9bc1e63" />
    </td>
    <td align="center" width="50%">
      <strong>Tema oscuro</strong><br><br>
      <img width="150" alt="Tema oscuro" src="https://github.com/user-attachments/assets/a40d4c83-1adf-44ce-88ff-e6985a0e50d1" />
    </td>
  </tr>
</table>

## 9. Colaboración en GitHub

**Repositorio principal:** [control_horas_extras](https://github.com/rinigueztn0505-cyber/control_horas_extras).

El desarrollo colaborativo se realizó mediante ramas y pull requests para integrar las contribuciones de los integrantes.

### Pull requests recibidos y fusionados

- [PR #2 — feat: implementar límite mensual de horas extras (Jhon)](https://github.com/rinigueztn0505-cyber/control_horas_extras/pull/2). Estado: fusionado.
- [PR #3 — Feature/jose accesibilidad (José)](https://github.com/rinigueztn0505-cyber/control_horas_extras/pull/3). Estado: fusionado.

### Contribuciones realizadas a otros repositorios

- **Repositorio de José:** [Issue #2 — Implementar funcionalidad de productos favoritos](https://github.com/Santiago-1983/actividad-integradora-guia-web/issues/2) y [PR #1 — Implementar funcionalidad de productos favoritos](https://github.com/Santiago-1983/actividad-integradora-guia-web/pull/1). Ambos aparecen abiertos al momento de esta actualización; no se presentan como contribuciones fusionadas.
- **Repositorio de Jhon:** [Desarrollo-APPS-Moviles](https://github.com/Jotiux/Desarrollo-APPS-Moviles). Los enlaces de Issues y pull requests de esta contribución quedan pendientes de incorporar cuando estén confirmados.

## 10. Uso de inteligencia artificial

Se utilizó ChatGPT como herramienta de apoyo para investigar documentación de Flutter, comprender conceptos técnicos, orientar la implementación y revisar aspectos del proyecto.

Las decisiones de integración, las modificaciones del código, las pruebas de funcionamiento y la validación de la aplicación se realizaron durante el desarrollo del proyecto. El uso de esta herramienta se declara también en el documento individual de entrega, de acuerdo con las indicaciones de la actividad.

## 11. Entrega

**Video demostrativo:** [Ver video de la aplicación](https://drive.google.com/file/d/1f6SViEKoIWj2ED5dZh86Gc1L-0xI0ah_/view?usp=sharing).

**APK:** enlace de descarga pendiente de incorporar cuando el archivo esté disponible.

---

Proyecto académico desarrollado para la asignatura Programación para Dispositivos Móviles de la Universidad Ecotec.
