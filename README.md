# AbuFarm

Aplicación móvil multiplataforma para la gestión integral de granjas avícolas: inventario de lotes, conteo de huevos, control de mortalidad y módulo contable con historial de transacciones.

## Resumen

AbuFarm está diseñada para digitalizar la operación diaria de una granja de aves en una interfaz moderna, rápida y orientada a producción real.

Principales objetivos del producto:
- Registrar la operación avícola día a día sin fricción.
- Tener visibilidad financiera mensual (ingresos, gastos y balance).
- Centralizar información de lotes, postura y mortalidad en una sola app.

## Características principales

- Dashboard con balance general y métricas rápidas.
- Conteo de huevos con accesos rápidos y entrada personalizada.
- Gestión de lotes de aves (crear, editar y ver detalle).
- Registro de eventos de mortalidad y reclasificación.
- Módulo contable con:
	- Resumen mensual.
	- Registro de ingresos y gastos.
	- Categorías personalizadas por tipo de transacción.
	- Historial con filtros por fecha y método.
- Menú de acciones rápidas en contabilidad con botón flotante expandible.
- Identidad visual personalizada: nombre de app, icono launcher y splash.

## Stack tecnológico

- Flutter (Dart)
- Riverpod (estado reactivo)
- Drift + SQLite (persistencia local)
- flutter_svg (iconografía SVG)
- intl (formato de moneda/fechas)

## Arquitectura del proyecto

Estructura modular por feature para facilitar mantenibilidad y escalabilidad:

```text
lib/
	core/
		constants/
		database/
		theme/
		widgets/
	features/
		home/
		egg_counting/
		flock_registry/
		accounting/
	shared/
```

## Módulos funcionales

### 1) Home
- Resumen general del estado de la granja.
- Tarjetas de métricas y balance.

### 2) Egg Counting
- Registro de producción de huevos.
- Atajos de cantidades frecuentes.
- Feedback visual al registrar.

### 3) Flock Registry
- Administración de lotes activos.
- Visualización de información por lote.
- Flujos de edición y eventos de control.

### 4) Accounting
- Control de ingresos y gastos.
- Vista de transacciones recientes.
- Historial completo con filtros.

## Requisitos

- Flutter SDK 3.7+ (recomendado: estable más reciente)
- Dart SDK compatible con el proyecto
- Android Studio o VS Code
- Dispositivo físico o emulador

## Instalación local

1. Clonar repositorio:

```bash
git clone <URL_DEL_REPOSITORIO>
cd abufarm_official
```

2. Instalar dependencias:

```bash
flutter pub get
```

3. Ejecutar en modo desarrollo:

```bash
flutter run
```

## Build de producción (APK)

Generar APK release:

```bash
flutter build apk --release
```

Salida esperada:

```text
build/app/outputs/flutter-apk/app-release.apk
```

Instalar APK en dispositivo conectado:

```bash
flutter install --use-application-binary build\\app\\outputs\\flutter-apk\\app-release.apk
```

## Branding (icono y splash)

Actualmente configurado con:
- Logo: `assets/images/logos/abulogo.png`
- Nombre visible de app: AbuFarm
- Splash nativo blanco con logo
- Pantalla de carga animada en Flutter al inicio

Comandos de generación de branding:

```bash
dart run flutter_launcher_icons
dart run flutter_native_splash:create
```

## Calidad y estilo

- Código con organización modular por dominio.
- Diseño de UI consistente (paleta verde suave + componentes reutilizables).
- Enfoque en experiencia de usuario para flujos operativos diarios.

## Roadmap sugerido

- Autenticación y perfiles por rol.
- Backup/sincronización en la nube.
- Exportación de reportes (PDF/Excel).
- Dashboard analítico con indicadores históricos.

## Estado del proyecto

En desarrollo activo. Base funcional lista para pruebas de operación en campo.

## Autor

Proyecto desarrollado por Johan Felipe Pabon.


