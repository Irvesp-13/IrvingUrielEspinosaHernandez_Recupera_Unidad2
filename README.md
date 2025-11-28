# 🌱 Plant Guide App

Una aplicación Flutter que demuestra la implementación del patrón MVVM con gestión de estado usando Provider para una guía interactiva de plantas.

## 🎯 Características del Proyecto

### ✅ Requisitos Implementados

- **✅ Patrón MVVM**: Arquitectura Model-View-ViewModel completamente implementada
- **✅ Provider**: Gestión de estado reactiva con Provider/Consumer
- **✅ StatefulWidget**: Implementación para el cambio de temas
- **✅ Datos JSON**: Carga de datos desde archivo JSON estático en assets
- **✅ Navegación**: Navegación entre pantalla de lista y detalles
- **✅ Manejo de Errores**: Gestión completa de errores de carga de datos
- **✅ Temas Personalizados**: Temas claro y oscuro con switch interactivo

### 🌟 Funcionalidades

1. **Listado de Plantas**: Vista en grid con imagen y nombre común de cada planta
2. **Detalles de Planta**: Pantalla completa con información detallada al tocar una planta
3. **Cambio de Tema**: Switch en la AppBar para alternar entre tema claro y oscuro
4. **Carga de Estados**: Indicadores de carga y manejo de errores con reintentos

## 🏗️ Arquitectura del Proyecto

### Estructura de Carpetas
```
lib/
├── models/
│   └── plant.dart                 # Modelo de datos de Plant
├── services/
│   └── plant_service.dart         # Servicio para cargar datos JSON
├── viewmodels/
│   ├── plant_viewmodel.dart       # ViewModel para gestión de plantas
│   └── theme_viewmodel.dart       # ViewModel para gestión de temas
├── views/
│   ├── plant_list_view.dart       # Vista principal con listado
│   └── plant_detail_view.dart     # Vista de detalles de planta
├── themes/
│   └── app_themes.dart           # Definición de temas claro/oscuro
└── main.dart                     # Punto de entrada con MultiProvider

assets/
└── plants.json                  # Datos estáticos de plantas
```

### Patrón MVVM Implementado

- **Model** (`plant.dart`): Estructura de datos con serialización JSON
- **View** (`plant_list_view.dart`, `plant_detail_view.dart`): UI reactiva con Consumer
- **ViewModel** (`plant_viewmodel.dart`, `theme_viewmodel.dart`): Lógica de negocio con ChangeNotifier

## 🚀 Cómo Ejecutar

### Prerrequisitos
- Flutter SDK (versión 3.9.0 o superior)
- Dart SDK
- VS Code con extensiones de Flutter/Dart (ya instaladas)

### Pasos de Ejecución

1. **Instalar Dependencias**
   ```bash
   flutter pub get
   ```

2. **Ejecutar la Aplicación**
   ```bash
   flutter run
   ```

3. **Ejecutar Tests**
   ```bash
   flutter test
   ```

4. **Análisis de Código**
   ```bash
   flutter analyze
   ```

## 🎨 Características Técnicas

### Estado y Provider
- `PlantViewModel`: Maneja carga de plantas, estados de loading/error
- `ThemeViewModel`: Controla el cambio entre tema claro/oscuro
- `MultiProvider`: Configuración de múltiples providers en el root

### Gestión de Errores
- Try-catch en servicios de datos
- Estados de error con UI específica
- Botón de reintento para recuperación

### UI/UX
- Grid responsivo para listado de plantas
- Scroll infinito con RefreshIndicator
- Transiciones nativas entre pantallas
- Temas coherentes con Material Design

### StatefulWidget Implementation
- `PlantListView` implementa StatefulWidget
- Gestión del ciclo de vida con initState()
- Integración con Provider para reactividad

## 📱 Pantallas de la Aplicación

1. **Pantalla Principal**
   - Grid de plantas con imagen, nombre común y descripción
   - Switch de tema en AppBar
   - Estados de carga y error

2. **Pantalla de Detalles**
   - Imagen grande de la planta
   - Nombre común y científico
   - Secciones de descripción y cuidados
   - Navegación back

## 🧪 Testing

La aplicación incluye tests básicos que verifican:
- Carga correcta de la aplicación
- Presencia de elementos UI principales

## 📦 Dependencias Principales

```yaml
dependencies:
  flutter:
    sdk: flutter
  provider: ^6.1.1        # Gestión de estado
  http: ^1.1.0            # Para carga de imágenes de red
  cupertino_icons: ^1.0.8 # Iconos iOS
```

## 🎓 Cumplimiento del Examen

Esta implementación cumple completamente con todos los requisitos del examen:

- ✅ **Patrón MVVM**: Separación clara de responsabilidades
- ✅ **Provider**: Estado reactivo y gestión centralizada
- ✅ **StatefulWidget**: Implementado con manejo de ciclo de vida
- ✅ **Datos JSON**: Carga desde assets con error handling
- ✅ **Navegación**: Entre pantallas con paso de parámetros
- ✅ **Temas Personalizados**: Claro/oscuro con switch interactivo
- ✅ **Manejo de Errores**: UI de error con opciones de reintento

La aplicación demuestra las mejores prácticas de Flutter y una arquitectura escalable y mantenible.
