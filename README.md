 # AURA - Sistema de Bienestar Mental

AURA es una aplicación móvil integral diseñada para apoyar y promover el bienestar mental a través de una plataforma segura, interactiva y centrada en la comunidad.

## Descripción

AURA proporciona un espacio digital seguro donde los usuarios pueden acceder a herramientas de apoyo emocional, conectarse con una comunidad comprensiva y llevar un seguimiento personalizado de su bienestar mental. La aplicación combina características de red social, herramientas de autoayuda y comunicación asistida por IA para crear una experiencia integral de cuidado mental.

## Características Principales

### Autenticación y Seguridad
- Sistema de autenticación JWT seguro con interceptores automáticos
- Almacenamiento cifrado de credenciales y datos sensibles
- Manejo de múltiples ambientes (desarrollo, staging, producción)
- Recuperación de contraseñas por email

### Comunidad y Conexión Social
- **Feed de Actividades**: Comparte y descubre contenido relacionado con bienestar mental
- **Grupos de Apoyo**: Únete a comunidades temáticas basadas en intereses comunes
- **Actividades Colaborativas**: Participa en eventos y actividades de bienestar grupal
- **Sistema de Publicaciones**: Crea y comparte experiencias con la comunidad

### Herramientas de Bienestar Personal
- **Diario Personal**: Registro privado de emociones y pensamientos diarios
- **Chat con IA (AURA)**: Asistente conversacional especializado en apoyo emocional
- **Seguimiento de Estado de Ánimo**: Monitoreo de patrones emocionales
- **Actividades de Autocuidado**: Sugerencias personalizadas para mejorar el bienestar

### Perfil y Personalización
- **Perfil de Usuario**: Gestión completa de información personal
- **Configuraciones Avanzadas**: Personalización de experiencia y privacidad
- **Estadísticas Personales**: Seguimiento de progreso y participación

## Arquitectura Técnica

### Stack Tecnológico
- **Framework**: Flutter 3.9.0+
- **Lenguaje**: Dart
- **Gestión de Estado**: Provider Pattern
- **Navegación**: GoRouter para navegación declarativa
- **HTTP Client**: Dio con interceptores personalizados
- **Almacenamiento Local**: Flutter Secure Storage
- **Inyección de Dependencias**: GetIt
- **Arquitectura**: Clean Architecture con separación por capas

### Estructura del Proyecto
```
lib/
├── Core/                          # Componentes centrales
│   ├── Di/                       # Inyección de dependencias
│   ├── Interceptor/              # Interceptores HTTP
│   ├── Network/                  # Configuración de red y APIs
│   ├── Router/                   # Configuración de rutas
│   └── Widgets/                  # Componentes reutilizables
├── features/                      # Funcionalidades por módulos
│   ├── Login/                    # Autenticación
│   ├── Registro/                 # Registro de usuarios
│   ├── Home/                     # Pantalla principal
│   ├── Feed/                     # Publicaciones y contenido
│   ├── Comunidad/                # Grupos y comunidades
│   ├── Actividades/              # Actividades de bienestar
│   ├── Profile/                  # Perfil de usuario
│   ├── Diario/                   # Diario personal
│   ├── ChatAura/                 # Chat con IA
│   ├── Ajustes/                  # Configuraciones
│   └── RecuperarPassword/        # Recuperación de contraseña
└── main.dart                      # Punto de entrada
```

### Patrones de Diseño Implementados
- **Repository Pattern**: Abstracción de fuentes de datos
- **UseCase Pattern**: Lógica de negocio encapsulada
- **Provider Pattern**: Gestión reactiva de estado
- **Dependency Injection**: Inversión de control con GetIt
- **Interceptor Pattern**: Manejo automático de tokens y errores

## Configuración del Entorno

### Prerrequisitos
- Flutter SDK 3.9.0 o superior
- Dart 3.0.0 o superior
- Android SDK (para desarrollo Android)
- Xcode (para desarrollo iOS)
- IDE recomendado: VS Code o Android Studio

### Instalación

1. **Clonar el repositorio**
   ```bash
   git clone <repository-url>
   cd AURA
   ```

2. **Instalar dependencias**
   ```bash
   flutter pub get
   ```

3. **Configurar ambientes**
   La aplicación está configurada para múltiples ambientes. Asegúrate de configurar las URLs de API en `lib/Core/Network/api_constants.dart`

4. **Ejecutar la aplicación**
   ```bash
   flutter run
   ```

## Configuración de API

La aplicación soporta múltiples entornos de API:

- **Desarrollo**: Para pruebas locales
- **Staging**: Para pruebas de integración
- **Producción**: Para el entorno final

Las URLs se configuran en `ApiConstants` y pueden cambiarse dinámicamente usando el widget de configuración de API.

## Dependencias Principales

```yaml
dependencies:
  flutter: sdk
  flutter_secure_storage: ^9.2.2    # Almacenamiento seguro
  dio: ^5.0.0                       # Cliente HTTP
  provider: ^6.1.1                  # Gestión de estado
  go_router: ^14.0.0                # Navegación
  get_it: ^7.6.4                    # Inyección de dependencias
  shared_preferences: ^2.3.3        # Preferencias locales
  image_picker: ^1.1.2              # Selección de imágenes
  device_preview: ^1.3.1            # Vista previa en dispositivos
```

## Contribución

### Convenciones de Código
- Seguir las convenciones de Dart y Flutter
- Usar Clean Architecture para nuevas funcionalidades
- Implementar tests unitarios para casos críticos
- Documentar APIs y funciones complejas

### Estructura de Commits
- `feat:` para nuevas funcionalidades
- `fix:` para corrección de errores
- `docs:` para documentación
- `refactor:` para refactorización de código

## Seguridad y Privacidad

- Todas las comunicaciones están cifradas usando HTTPS
- Las credenciales se almacenan de forma segura usando Flutter Secure Storage
- Los tokens de autenticación se gestionan automáticamente
- Los datos personales están protegidos según las mejores prácticas

## Estado del Proyecto

**Versión**: 1.0.0

**Estado**: En desarrollo activo

**Última Actualización**: Noviembre 2024

## Soporte y Contacto

Para reportar problemas, solicitar funcionalidades o contribuir al proyecto, utiliza el sistema de issues de este repositorio.

---

**AURA** - Tu espacio seguro para conectar, crecer y cuidar tu bienestar mental.
