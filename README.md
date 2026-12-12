# Ventas - Lácteos (`ea2_ventas_lacteos`)

- **Aprendiz:** Laura Daniela López Ortiz
- **Programa:** Tecnólogo en Análisis y Desarrollo de Software (ADSO)
- **Ficha:** 3410385
- **Centro de Formación:** SENA – Centro de Gestión y Desarrollo Sostenible Surcolombiano
- **Unidad productiva:** Lácteos

## Descripción de la aplicación

Aplicación móvil offline desarrollada en **Flutter** para la gestión del catálogo de productos lácteos, control de inventario y registro de ventas con persistencia local en base de datos **SQLite**.

## Funcionalidades principales

- **Panel de inicio:** Resumen en tiempo real con el total de productos activos, alertas de stock bajo o agotado y el total vendido en el día.
- **Gestión de productos (CRUD):** Creación, consulta, edición y eliminación controlada de productos con validación de nombre único, precio mayor a cero, stock, categoría (`Yogur`, `Leches`, `Queso`, `Postres`), unidad de medida y estado activo/inactivo.
- **Búsqueda y filtrado:** Filtro instantáneo por nombre mientras se escribe y pestañas por categoría.
- **Alertas visuales de inventario:** Etiquetas dinámicas según disponibilidad (`Disponible` > 5 unidades, `Stock bajo` entre 1 y 5, `Agotado` en 0).
- **Registro de ventas:** Selección exclusiva de productos activos con existencias, validación de cantidad disponible, medio de pago (`Efectivo` o `Transferencia`) y cálculo automático del total a pagar en vivo.
- **Integridad transaccional:** Al confirmar una venta se registra la operación y se descuenta el stock en una misma transacción SQLite.
- **Historial de ventas:** Consulta cronológica de ventas realizadas con el nombre del producto y los totales acumulados general y del día.

## Tecnologías y paquetes

- **Framework:** Flutter (Material Design 3)
- **Lenguaje:** Dart
- **Gestión de estado:** Provider (`ChangeNotifier`, `MultiProvider`)
- **Base de datos local:** SQLite (`sqflite`, `path`)
- **Formateo de moneda y fechas:** `intl`

## Estructura del proyecto

```text
lib/
├── database/
│   └── database_helper.dart      # Conexión SQLite, DDL, CRUD y transacciones
├── models/
│   ├── producto.dart             # Modelo y mapeo de la tabla productos
│   └── venta.dart                # Modelo y mapeo de la tabla ventas
├── providers/
│   ├── producto_provider.dart    # Estado reactivo del inventario
│   └── venta_provider.dart       # Estado reactivo de ventas y totales
├── screens/
│   ├── inicio_page.dart          # Dashboard principal y accesos rápidos
│   ├── productos_page.dart       # Catálogo, buscador y filtros
│   ├── producto_form_page.dart   # Formulario de creación y edición
│   ├── venta_form_page.dart      # Formulario de registro de venta
│   └── ventas_page.dart          # Historial y resumen financiero
├── utils/
│   ├── formatos.dart             # Formato de pesos colombianos y fecha actual
│   └── validadores.dart          # Validaciones de formularios
├── widgets/
│   ├── etiqueta_stock.dart       # Indicador visual de disponibilidad
│   └── tarjeta_resumen.dart      # Tarjeta métrica reutilizable
└── main.dart                     # Configuración de proveedores y tema verde
```

## Instalación y ejecución

1. Clonar el repositorio y ubicarse en la rama personal:
   ```bash
   git clone [https://github.com/ldanielalopez/ea2_ventas_lacteos.git](https://github.com/ldanielalopez/ea2_ventas_lacteos.git)
   cd ea2_ventas_lacteos
   git switch laura-lopez
   ```
2. Instalar dependencias:
   ```bash
   flutter pub get
   ```
3. Ejecutar en un emulador o dispositivo Android conectado:
   ```bash
   flutter run
   ```

## Requerimientos funcionales

| Código | Descripción del requerimiento | Pantalla | Estado |
| :--- | :--- | :--- | :--- |
| **RF01** | Mostrar resumen con total de productos activos, stock bajo/agotados y total vendido hoy. | Inicio | Cumplido |
| **RF02** | Listar productos ordenados por nombre, mostrando categoría, precio en pesos y estado de stock. | Productos | Cumplido |
| **RF03** | Buscar productos por nombre en tiempo real mientras se escribe. | Productos | Cumplido |
| **RF04** | Filtrar el listado de productos por categoría mediante `ChoiceChip`. | Productos | Cumplido |
| **RF05** | Registrar un producto mediante formulario con validaciones (`RN01` a `RN03`). | Formulario de producto | Cumplido |
| **RF06** | Editar un producto reutilizando el mismo formulario con los datos precargados. | Formulario de producto | Cumplido |
| **RF07** | Eliminar un producto previa confirmación con `AlertDialog` y validación de ventas (`RN07`). | Productos | Cumplido |
| **RF08** | Registrar una venta seleccionando producto disponible, cantidad y medio de pago con total en vivo. | Registrar venta | Cumplido |
| **RF09** | Consultar historial de ventas con nombre del producto (`INNER JOIN`) y total vendido (`SUM`). | Historial de ventas | Cumplido |
| **RF10** | Navegar entre todas las pantallas desde el inicio y regresar con la flecha del `AppBar`. | Todas | Cumplido |

## Bocetos de diseño de la aplicación

Estos bocetos representan el diseño inicial (wireframes) de cada pantalla de la aplicación para la unidad productiva de lácteos:

| Pantalla | Boceto | Descripción del diseño |
| :--- | :---: | :--- |
| **1. Inicio** | ![Pantalla de inicio](docs/bocetos/01_boceto_inicio.png) | Boceto de la pantalla de inicio con las tarjetas de métricas diarias (productos activos, alertas de stock y total vendido hoy) y accesos directos a cada módulo. |
| **2. Productos** | ![Productos](docs/bocetos/02_boceto_productos.png) | Boceto del catálogo con buscador por nombre, filtros horizontales por categoría (`ChoiceChip`), tarjetas con estado de stock y botón flotante `+`. |
| **3. Formulario de producto** | ![Formulario de productos](docs/bocetos/03_boceto_producto_form.png) | Boceto del formulario reutilizable para agregar o editar un producto lácteo con sus campos de categoría, precio, existencias, unidad de medida y estado activo. |
| **4. Registrar venta** | ![Registrar venta](docs/bocetos/04_boceto_venta_form.png) | Boceto del proceso de venta con selector de producto disponible, cantidad, medio de pago, cálculo de total en vivo y botón de confirmación. |
| **5. Historial de ventas** | ![Historial de ventas](docs/bocetos/05_boceto_historial.png) | Boceto del historial de ventas con resumen superior del total vendido y listado cronológico de operaciones registradas. |

## Capturas de la aplicación funcionando

Capturas reales de la aplicación ejecutándose en el emulador Android con persistencia local en SQLite:

| Pantalla | Captura | Descripción del funcionamiento |
| :--- | :---: | :--- |
| **1. Inicio** | ![Pantalla de inicio](docs/capturas/01_inicio.png) | Muestra el panel principal actualizado en tiempo real con el conteo de productos activos, alertas de inventario y el total vendido en la jornada. |
| **2. Productos** | ![Pantalla de productos](docs/capturas/02_productos.png) | Presenta el catálogo ordenado alfabéticamente con buscador en tiempo real, filtros por categoría, precios en pesos y etiquetas dinámicas de existencias. |
| **3. Registrar producto** | ![Registrar producto](docs/capturas/03_producto_form.png) | Muestra el formulario de creación y edición de productos lácteos aplicando las reglas de validación de nombre, precio, stock, categoría y unidad de medida (`RN01`–`RN03`). |
| **4. Registrar venta** | ![Registrar venta](docs/capturas/04_venta_form.png) | Permite seleccionar productos activos con stock, calcular el total a pagar dinámicamente según la cantidad y registrar la venta con descuento de inventario. |
| **5. Historial de ventas** | ![Historial de ventas](docs/capturas/05_historial_ventas.png) | Consulta las ventas realizadas de la más reciente a la más antigua mediante `INNER JOIN` con el nombre del producto y calcula el total vendido con `SUM`. |

## Evidencias de casos de prueba

Pruebas funcionales realizadas para comprobar el cumplimiento de las reglas de negocio en la interfaz y en SQLite:

| Caso de prueba | Evidencia | Resultado comprobado |
| :--- | :---: | :--- |
| **CP04 – Nombre duplicado** | ![Nombre duplicado](docs/capturas/cp04_nombre_duplicado.png) | Al intentar registrar un producto con un nombre ya existente (`RN01`), el sistema impide duplicarlo y muestra el mensaje de alerta en un `SnackBar`. |
| **CP07 – Stock insuficiente** | ![Stock insuficiente](docs/capturas/cp07_stock_insuficiente.png) | Al ingresar una cantidad mayor al stock disponible (`RN04`), la validación bloquea el registro de la venta e indica las unidades disponibles. |
| **CP08 – Venta válida** | ![Venta válida](docs/capturas/cp08_venta_valida_kefir.png) | Al confirmar una venta válida (`RN04` y `RN05`), se calcula el total en vivo, se descuenta el inventario en la misma transacción y se refleja en el historial. |
| **CP09 – Stock bajo y agotado** | ![Stock bajo - agotado](docs/capturas/cp09_stock_bajo_agotado.png) | Comprueba el cambio de etiqueta según existencias (`RN06`): naranja `Stock bajo` (1 a 5 unidades) y rojo `Agotado` (0 unidades), ocultando el producto en ventas (`RN08`). |