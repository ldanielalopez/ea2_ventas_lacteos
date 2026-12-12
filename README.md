# Ventas - Lácteos -ea2_ventas_lacteos

- **Aprendiz:** Laura Daniela López Ortiz
- **Programa:** Tecnólogo en Análisis y Desarrollo de Software (ADSO)
- **Ficha:** 3410385
- **Centro de Formación:** SENA
- **Unidad productiva:** Lácteos

## Descripción de la aplicación

Es una aplicación para celular desarrollada en flutter para la gestión de catálogo de productos lácteos, control de inventario y registro de ventas con  base de datos SQLite

## Funcionalidades principales

- Panel de inicio: Resumen en tiempo real con el total de productos activos, alertas de stock bajo o agotado y el total vendido en el día.
- Gestión de productos (CRUD): Creación, consulta, edición y eliminación controlada de productos con validación de nombre único, precio mayor a cero, stock, categoría (Yogur ,Leches, Queso, Postres), unidad de medida y estado activo/inactivo.
- Búsqueda y filtrado: Filtro por nombre y por categoría.
- Alertas visuales de inventario: Etiquetas según disponibilidad (Disponible > 5 unidades, Stock bajo entre 1 y 5, Agotado en 0).
- Registro de ventas: Selección de productos activos con existencias, validación de cantidad disponible, medio de pago (Efectivo o Transferencia) y cálculo automático del total a pagar.
- Integridad transaccional: Al confirmar una venta se registra la operación y se descuenta el stock en una misma transacción SQLite.
- Historial de ventas: Consulta de ventas realizadas, con totales acumulados y del día.

## Tecnologías y paquetes

- Framework: Flutter
- Lenguaje: Dart
- **Gestión de estado: provider
- Base de datos local: sqlite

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

1. Clonar repositorio:
git clone [https://github.com/ldanielalopez/ea2_ventas_lacteos.git](https://github.com/ldanielalopez/ea2_ventas_lacteos.git)
cd ea2_ventas_lacteos

2. Instalar dependencias
flutter pub get

3. Ejecutar en un emulador o dispositivo conectado:
flutter run

## Requerimientos funcionales

RF01 - Mostrar resumen con total de productos activos, stock bajo/agotados y total vendido hoy - CUMPLIDO
RF02 - Listar productos ordenados por nombre, mostrando categoría, precio en pesos y estado de stock - CUMPLIDO
RF03 - Buscar productos por nombre en tiempo real mientras se escribe. - CUMPLIDO
RF04 - Filtrar el listado de productos por categoría mediante ChoiceChip. - CUMPLIDO
RF05 - Registrar un producto mediante formulario con validaciones (RN01 a RN03). - CUMPLIDO
RF06 - Editar un producto reutilizando el mismo formulario con los datos precargados. - CUMPLIDO
RF07 - Eliminar un producto previa confirmación con AlertDialog y validación de ventas (RN07). - CUMPLIDO
RF08 - Registrar una venta seleccionando producto disponible, cantidad y medio de pago con total en vivo. - CUMPLIDO
RF09 - Consultar historial de ventas con nombre del producto (INNER JOIN) y total vendido (SUM). - CUMPLIDO
RF10 - Navegar entre todas las pantallas desde el inicio y regresar con la flecha del AppBar. - CUMPLIDO

## Bocetos de diseño de la aplicación

Estos bocetos son el diseño inicial de la aplicación para la unidad productiva

![Pantalla de inicio](docs/bocetos/01_boceto_inicio.png)

Este es el boceto de la pantalla de inicio de la app

![Productos](docs/bocetos/02_boceto_productos.png)

Boceto con los productos disponibles en la app

![Formulario de productos](docs/bocetos/03_boceto_producto_form.png)

En la pantalla se muestra el formuario para agregar un producto

![Registrar venta](docs/bocetos/04_boceto_venta_form.png)

Boceto para registrar una venta en la app

![Historial de ventas](docs/bocetos/05_boceto_historial.png)

Boceto de historial de ventas de la app

## Capturas de la app funcionando

Estas son algunas capturas de la aplicación y su funcionamiento

![Pantalla de inicio](docs/capturas/01_inicio.png)

![Pantalla de productos](docs/capturas/02_productos.png)

![Registrar producto](docs/capturas/03_producto_form.png)

![Registrar venta](docs/capturas/04_venta_form.png)

![Historial de ventas](docs/capturas/05_historial_ventas.png)

## Evidencias de casos de pruebas 

![Nombre duplicado](docs/capturas/cp04_nombre_duplicado.png)

![Stock insuficiente](docs/capturas/cp07_stock_insuficiente.png)

![Venta válida](docs/capturas/cp08_venta_valida_kefir.png)

![Stock bajo - agotado](docs/capturas/cp09_stock_bajo_agotado.png)