# Claramelo — Aplicación Móvil de Repostería Artesanal

Proyecto final del curso **SC-703 Programación para Dispositivos Móviles** (Universidad Fidélitas, Grupo 9).

## Integrantes
- **Mariángel Serrano Ramírez** — Catálogo digital, detalle de productos, registro y administración del catálogo
- **Jeremy Picado Chavarría** — Selección de productos, carrito de compras, autenticación, perfil y consulta de pedidos
- **Jean Pol Soto Oses** — Finalización/envío de pedidos, búsqueda/filtrado y gestión de pedidos recibidos

## Arquitectura y Tecnologías
- **Flutter & Dart** (exportado desde FlutterFlow `claramelo-uynzc9`)
- **Firebase Authentication** (`Email/Password`, `Google Sign-In`, `Anonymous`) y control de acceso por roles (`cliente` / `admin`)
- **Cloud Firestore (9 colecciones)**: `users`, `productos`, `pedidos` *(transaccional)*, `categorias`, `variantes_producto`, `resenas`, `cupones`, `historial_estados` *(transaccional)* y `notificaciones`
- **Firebase Storage**: carga de fotos de productos, comprobantes SINPE Móvil, reseñas con imagen y avatares de usuario
- **API REST en vivo**: conversión CRC → USD mediante `https://open.er-api.com/v6/latest/CRC`
- **Internacionalización (`ES` / `EN`)**: soporte bilingüe completo en `lib/flutter_flow/internationalization.dart`
- **Tecnologías de investigación**: Códigos QR dinámicos SINPE/Retiro (`qr_flutter`), gráficos analíticos personalizados (`AdminSalesChart`) y confirmación directa por WhatsApp (`url_launcher`)

## Custom Widgets Implementados (`lib/custom_code/widgets/`)
1. `OrderStatusStepper`: barra visual de progreso del pedido en 4 etapas.
2. `ClarameloQrSinpe`: generador dinámico de código QR SINPE Móvil y retiro.
3. `AdminSalesChart`: gráfico de barras proporcionales por estado y total de ventas.
4. `StarRatingSelector`: selector e indicador visual de calificación de 1 a 5 estrellas.

## Historias de Usuario (HU-01 a HU-10)
- **HU-01**: Visualización del catálogo digital interactivo
- **HU-02**: Selección de productos y carrito de compras
- **HU-03**: Finalización y envío del pedido (cupón, QR SINPE, comprobante Storage, WhatsApp)
- **HU-04**: Registro de cuenta de usuario
- **HU-05**: Inicio y cierre de sesión (Email, Google, Invitado y recuperación de contraseña)
- **HU-06**: Búsqueda y filtrado de productos por categoría con restablecimiento
- **HU-07**: Selección obligatoria de opciones del producto (Tamaño y Cobertura)
- **HU-08**: Consulta del estado de mis pedidos con seguimiento visual
- **HU-09**: Gestión de pedidos recibidos (Panel Admin)
- **HU-10**: Administración del catálogo de productos (Panel Admin)

## Ejecución Local
```bash
flutter pub get
flutter run
```
