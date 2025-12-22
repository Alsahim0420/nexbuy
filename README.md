# NexBuy - Aplicación E-Commerce

## Descripción General

NexBuy es una aplicación eCommerce completa desarrollada en Flutter que permite a los usuarios explorar, buscar y comprar productos de manera intuitiva. La aplicación utiliza un sistema de diseño personalizado (pablito_ds) y consume datos de la API Fake Store mediante el paquete storely.

## Diagrama de Flujo

![Diagrama de Flujo](docs/diagrama.png)

## Video Demostrativo

<video width="100%" controls>
  <source src="docs/Grabación de pantalla 2025-12-22 a la(s) 7.46.04 a.m..mov" type="video/quicktime">
  Tu navegador no soporta la reproducción de videos. Puedes descargar el video [aquí](docs/Grabación%20de%20pantalla%202025-12-22%20a%20la(s)%207.46.04%20a.m..mov).
</video>

## Características Principales

- 🏠 **Página Principal**: Vista general con productos destacados y promociones
- 🛍️ **Catálogo de Productos**: Navegación y filtrado por categorías
- 🔍 **Búsqueda**: Búsqueda de productos por nombre, descripción o categoría
- 📦 **Detalle de Producto**: Información detallada con imágenes, descripción y ratings
- 👤 **Autenticación**: Sistema de registro e inicio de sesión
- 🛒 **Carrito de Compras**: Gestión completa del carrito con ajuste de cantidades
- 📞 **Soporte y Contacto**: Información de contacto y formulario de contacto
- 📱 **Diseño Responsive**: Adaptable a diferentes tamaños de pantalla

## Tecnologías Utilizadas

- **Flutter**: Framework multiplataforma
- **Dart**: Lenguaje de programación
- **Provider**: Gestión de estado
- **GoRouter**: Navegación y routing
- **pablito_ds**: Sistema de diseño personalizado
- **storely**: Cliente HTTP para consumir la API Fake Store

## Estructura del Proyecto

```
lib/
├── main.dart                 # Punto de entrada de la aplicación
├── models/                   # Modelos de datos
│   ├── product.dart         # Modelo de producto y rating
│   └── user.dart            # Modelo de usuario
├── services/                 # Servicios de datos
│   └── product_service.dart # Servicio para obtener productos de la API
├── providers/                # Providers para gestión de estado
│   ├── auth_provider.dart   # Provider de autenticación
│   ├── cart_provider.dart   # Provider del carrito
│   └── product_provider.dart # Provider de productos
├── pages/                    # Páginas de la aplicación
│   ├── home_page.dart       # Página principal
│   ├── catalog_page.dart    # Catálogo de productos
│   ├── search_page.dart     # Página de búsqueda
│   ├── product_detail_page.dart # Detalle de producto
│   ├── login_page.dart      # Página de login
│   ├── register_page.dart   # Página de registro
│   ├── cart_page.dart       # Página del carrito
│   └── support_page.dart    # Página de soporte
├── widgets/                  # Widgets reutilizables
│   ├── product_card.dart    # Tarjeta de producto
│   ├── cart_item_widget.dart # Item del carrito
│   └── bottom_nav_bar.dart  # Barra de navegación inferior
└── routes/                   # Configuración de rutas
    └── app_router.dart      # Configuración de GoRouter

docs/
└── DIAGRAMA_FLUJO.md        # Diagrama de flujo descriptivo
```

## Instalación

### Requisitos Previos

- Flutter SDK 3.8.1 o superior
- Dart SDK 3.8.1 o superior
- Conexión a internet para descargar dependencias

### Pasos de Instalación

1. Clona el repositorio o descarga el código fuente
2. Navega al directorio del proyecto:
   ```bash
   cd nexbuy
   ```

3. Instala las dependencias:
   ```bash
   flutter pub get
   ```

4. Ejecuta la aplicación:
   ```bash
   flutter run
   ```

## Configuración

La aplicación está configurada para funcionar con:
- **Sistema de Diseño**: pablito_ds desde GitHub (https://github.com/Alsahim0420/Pablito_ds)
- **Servicio API**: storely desde GitHub (https://github.com/Alsahim0420/storely)

Estos paquetes se instalan automáticamente al ejecutar `flutter pub get`.

## Funcionalidades Detalladas

### 1. Página Principal

- Muestra un banner de bienvenida
- Barra de búsqueda rápida
- Botones de acción rápida para navegar al catálogo o búsqueda
- Grid de productos destacados (mejor calificados)
- Diseño responsive que se adapta a diferentes tamaños de pantalla

### 2. Catálogo de Productos

- Lista completa de productos disponibles
- Filtrado por categorías (sidebar en desktop, dropdown en móvil)
- Grid responsive que muestra 2-4 columnas según el tamaño de pantalla
- Navegación al detalle del producto al hacer clic

### 3. Búsqueda de Productos

- Búsqueda en tiempo real
- Filtrado por nombre, descripción o categoría
- Muestra contador de resultados
- Mensaje cuando no hay resultados

### 4. Detalle de Producto

- Imagen grande del producto
- Información completa: título, precio, descripción, rating
- Selector de cantidad
- Botón para agregar al carrito
- Validación de autenticación antes de agregar al carrito

### 5. Autenticación

#### Login
- Formulario con validación
- Campos: Email y contraseña
- Link a página de registro

#### Registro
- Formulario con validación completa
- Campos: Nombre, Email, Contraseña, Confirmar Contraseña
- Validación de coincidencia de contraseñas
- Link a página de login

**Nota**: La autenticación es simulada (no conecta con un backend real)

### 6. Carrito de Compras

- Lista de productos agregados
- Ajuste de cantidades
- Eliminación de productos
- Cálculo automático de totales
- Resumen del pedido
- Opción para limpiar el carrito
- Requiere autenticación

### 7. Soporte y Contacto

- Información de contacto (horarios, email, teléfono, dirección)
- Formulario de contacto funcional
- Diseño responsive con layout adaptativo

## Arquitectura

La aplicación sigue una arquitectura en capas:

1. **Capa de Presentación**: Páginas y widgets
2. **Capa de Lógica de Negocio**: Providers (estado)
3. **Capa de Servicios**: Servicios de datos
4. **Capa de Modelos**: Modelos de datos

### Gestión de Estado

Se utiliza el patrón Provider para la gestión de estado:
- `AuthProvider`: Maneja el estado de autenticación
- `CartProvider`: Gestiona el carrito de compras
- `ProductProvider`: Administra los productos y filtros

### Navegación

Se utiliza GoRouter para la navegación:
- Rutas definidas en `app_router.dart`
- Protección de rutas basada en autenticación
- Navegación tipo-stack con soporte para deep linking

## Diseño Responsive

La aplicación está diseñada para ser responsive:

- **Desktop (>1200px)**: Layout amplio con sidebars, 4 columnas en grids
- **Tablet (600-1200px)**: Layout intermedio, 3 columnas en grids
- **Mobile (<600px)**: Layout compacto, 2 columnas en grids, navegación vertical

### Breakpoints Utilizados

- Desktop: `maxWidth > 1200`
- Tablet: `maxWidth > 600 && maxWidth <= 1200`
- Mobile: `maxWidth <= 600`

## Decisiones de Diseño

1. **Sistema de Diseño**: Se utiliza pablito_ds para mantener consistencia visual
2. **Estado Global**: Provider para facilitar el acceso al estado desde cualquier parte
3. **Separación de Responsabilidades**: Cada provider maneja una entidad específica
4. **Reutilización de Componentes**: Widgets como ProductCard para mantener DRY
5. **Validación de Formularios**: Validación tanto en frontend como feedback visual

## Limitaciones Conocidas

1. **Autenticación**: Es simulada, no hay persistencia real ni backend
2. **Pago**: El flujo de pago no está implementado (solo muestra mensaje)
3. **Persistencia**: El carrito no persiste entre sesiones
4. **Favoritos**: No hay funcionalidad de favoritos
5. **Historial**: No hay historial de compras

## Mejoras Futuras

- [ ] Implementar persistencia local (SharedPreferences/SQLite/Hive)
- [ ] Agregar funcionalidad de favoritos
- [ ] Implementar flujo de pago completo
- [ ] Agregar historial de compras
- [ ] Implementar notificaciones push
- [ ] Agregar modo oscuro
- [ ] Implementar internacionalización (i18n)

## Problemas Conocidos

- Algunos componentes del sistema de diseño pueden requerir ajustes según la versión
- La API Fake Store puede tener limitaciones de rate limiting
- Las imágenes pueden tardar en cargar en conexiones lentas

## Contribución

Para contribuir al proyecto:

1. Fork el repositorio
2. Crea una rama para tu feature (`git checkout -b feature/nueva-funcionalidad`)
3. Commit tus cambios (`git commit -m 'Agrega nueva funcionalidad'`)
4. Push a la rama (`git push origin feature/nueva-funcionalidad`)
5. Abre un Pull Request

## Licencia

Este proyecto es parte de una prueba técnica y está destinado únicamente para fines educativos y de evaluación.

## Autor

Desarrollado como parte de la FASE 5 - Prueba Técnica E-Commerce

## Contacto

Para preguntas o sugerencias sobre esta implementación, por favor contacta al desarrollador.

---

**Nota**: Esta aplicación es un prototipo funcional diseñado para demostrar habilidades en desarrollo Flutter, arquitectura de aplicaciones y diseño de interfaces.
