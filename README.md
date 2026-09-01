# Sistema de Control de Inventario

Aplicación web transaccional para el control de inventario orientada a micronegocios locales. Este proyecto automatiza el registro de entradas y salidas de mercadería, garantizando la integridad de la información mediante transacciones de base de datos seguras (Cumplimiento ACID).

**Proyecto de Lenguajes de Programación**

## Equipo de Desarrollo y Roles

* **Sofía Izaguirre (Frontend / Ventas y Catálogo)**
  * **Backend (Catálogo):** Desarrollo del CRUD completo de productos.
  * **Backend (Ventas):** Implementación del controlador y modelo de ventas.
  * **Consistencia de Datos:** Programación de transacciones ACID en la base de datos para asegurar el descuento exacto de stock y prevenir saldos negativos.

* **Daniel Cortez (Backend / Compras e Ingresos)**
  * **Base de Datos:** Configuración inicial del repositorio, conexión PDO y manejo de errores de tablas.
  * **Backend (Ingresos):** Desarrollo de la lógica para el registro de ingresos de nueva mercadería.
  * **API Rest:** Implementación del endpoint `/api/ingresos` para sumar stock al inventario de forma segura.

* **Alexander Nieves (Backend / Kardex y Dashboard)**
  * **Frontend:** Estructuración de la aplicación y enrutamiento principal (Dashboard, Catálogo, Transacciones y Kardex) mediante `GoRouter`.
  * **Backend (Kardex):** Creación del sistema de rastreo de historial de movimientos.
  * **Backend (Ajustes & Dashboard):** Lógica para la aplicación de ajustes manuales y actividad reciente.

## Stack Tecnologico
* **Backend:** PHP (API RESTful)
* **Base de Datos:** MySQL (Relacional con soporte ACID)
* **Frontend:** Dart / Flutter Web / GoRouter (manejo de estado y rutas).

## Indice
1. [Guia de Instalacion (WSL)](#guia-de-instalacion-entorno-wsl-ubuntu)
2. [Levantar el Servidor (Backend)](#levantar-el-servidor-backend)
3. [Interfaz de Usuario (Frontend)](#interfaz-de-usuario-frontend)
4. [Arquitectura Frontend](#arquitectura-frontend)
5. [Documentacion de la API](#documentacion-de-la-api-endpoints)
6. [Pruebas del Sistema](#pruebas-del-sistema)

---

## Guia de Instalacion (Entorno WSL Ubuntu)

Dado que las distribuciones de WSL vienen limpias por defecto, es necesario instalar el entorno de servidor y base de datos antes de correr el proyecto. Sigue estos pasos al pie de la letra:

### 1. Instalar Dependencias (PHP y MySQL)
Abre tu terminal en WSL y ejecuta los siguientes comandos para actualizar los repositorios e instalar PHP, el servidor MySQL y la extensión para conectar ambos:

```bash
sudo apt update
sudo apt install mysql-server php-cli php-mysql -y
```

### 2. Configurar Autenticacion de MySQL
Por defecto, Ubuntu utiliza un socket para MySQL que bloquea el acceso con contraseña normal. Debemos cambiar esto:

Inicia el servicio de MySQL:

```bash
sudo service mysql start
```

Entra como administrador temporal:
```bash
sudo mysql
```
NOTA: Si el comando anterior arroja el error ERROR 1045 (using password: NO), significa que tu entorno MySQL ya tiene una contraseña configurada y no es una instalación limpia. En ese caso, sáltate el resto de este Paso 2 y utiliza mysql -u root -p para avanzar directamente al Paso 3.


Dentro de la consola de MySQL (mysql>), ejecuta estas líneas para asignar la contraseña 123456 al usuario root:

```bash
ALTER USER 'root'@'localhost' IDENTIFIED WITH mysql_native_password BY '123456';
FLUSH PRIVILEGES;
EXIT;
```

### 3. Construir la Base de Datos
Navega hacia la carpeta del backend de este repositorio:

```bash
cd backend
```

Inyecta el esquema de la base de datos (te pedirá la contraseña 123456):

```bash
mysql -u root -p < schema.sql
```
(Opcional) Entra a MySQL e inserta un producto de prueba para poder realizar ventas:

```bash
mysql -u root -p
```
```bash
USE inventory_db;
INSERT INTO productos (codigo, nombre, categoria, stock_actual, precio, ubicacion) VALUES ('PRD-001', 'Cable de Red 10m', 'Componentes', 50, 15.50, 'SEDE GUAYAQUIL');
EXIT;
```

---

## Levantar el Servidor (Backend)

### Opcion A: Podman (Recomendado para Fedora/Linux)
Si tienes Podman y `podman-compose` instalados:
```bash
podman-compose up -d
```

### Opcion B: PHP Local (WSL/Ubuntu)
Asegúrate de estar dentro de la carpeta `backend/public`:
```bash
cd backend/public
php -S localhost:8000
```

---

## Interfaz de Usuario (Frontend)

El frontend está desarrollado en **Flutter Web**, utilizando una arquitectura limpia y el patrón de diseño **BLoC** para la gestión de estados. Ofrece una experiencia fluida y reactiva para el control de inventario.

### 1. Requisitos Previos
*   [Flutter SDK](https://docs.flutter.dev/get-started/install) (Canal stable).
*   Un navegador web (Chrome recomendado).

### 2. Configuracion e Instalacion
Navega hacia la carpeta raiz

Crea el Proyecto Flutter (Optimizado para web):
```bash
flutter create --platforms web frontend
```

Navegar hacia la carpeta del frontend:

Entrar a la carpeta frontend para que los siguientes comandos afecten solo al proyecto de Flutter y no al backend en PHP.
```bash
cd frontend
```

Instalar las dependencias de arquitectura, (patrón BLoC y el generador build_runner):
```bash
flutter pub add flutter_bloc bloc
flutter pub add --dev build_runner
```


### 3. Ejecucion del Proyecto
Para levantar la aplicación en modo desarrollo (Chrome):
```bash
flutter run -d web-server
```

---

## Arquitectura Frontend

La aplicación utiliza **Clean Architecture** organizada por **Features** y el patrón **MVVM (Model-View-ViewModel)** mediante el uso de **BLoC (Business Logic Component)**. Esta estructura es el estándar en la industria para proyectos escalables y fáciles de mantener.

### Por qué esta arquitectura?
1.  **Separación de Responsabilidades:** La lógica de negocio está totalmente aislada de la interfaz de usuario.
2.  **Escalabilidad por Características:** Cada módulo (Catálogo, Dashboard, etc.) es independiente, permitiendo que varios desarrolladores trabajen en áreas distintas sin conflictos.
3.  **Testeabilidad:** Al tener interfaces (Repisitorios) y lógica pura (Dominio), es mucho más sencillo realizar pruebas unitarias.

### Estructura de Carpetas

*   `app/`: Configuración global de la aplicación, como el enrutador (`GoRouter`) y el punto de entrada principal.
*   `core/`: Elementos compartidos por toda la app (cliente de red, temas visuales, utilidades comunes).
*   `features/`: El núcleo del negocio, dividido por módulos:
    *   `domain/`: La capa más interna. Contiene **Entidades** (objetos de negocio puros). No depende de nada externo.
    *   `data/`: Contiene los **Repositorios** concretos (lógica de acceso a datos) y los **Modelos** (para mapear datos de la API).
    *   `presentation/`: Capa de usuario.
        *   `blocs/`: Gestión de estados y lógica de vista.
        *   `views/`: Pantallas completas de la aplicación.
        *   `widgets/`: Componentes visuales específicos del módulo.

---

## Documentacion de la API (Endpoints)

Todas las peticiones deben incluir la cabecera `Content-Type: application/json`.

### 1. Gestion de Catalogo (CRUD de Productos)
**GET** `/api/catalogo`
*   **Descripcion:** Retorna la lista completa de productos.

**POST** `/api/catalogo`
*   **Descripcion:** Crea un nuevo producto.
*   **Request Body:**
    ```json
    {
      "codigo": "PRD-002",
      "nombre": "Mouse Óptico",
      "categoria": "Periféricos",
      "ubicacion": "Pasillo 3 - Estante B",
      "stock_actual": 10,
      "precio": 25.00
    }
    ```

**PUT** `/api/catalogo`
*   **Descripcion:** Actualiza un producto existente.
*   **Request Body:**
    ```json
    {
      "id": 1,
      "codigo": "PRD-001",
      "nombre": "Cable de Red Pro",
      "categoria": "Redes",
      "ubicacion": "SEDE GUAYAQUIL",
      "stock_actual": 50,
      "precio": 18.50
    }
    ```

**DELETE** `/api/catalogo?id={id}`
*   **Descripcion:** Elimina un producto. Falla si el producto tiene historial en el Kardex.

### 2. Registrar Venta (Salida)
**POST** `/api/ventas`
*   **Request Body:**
    ```json
    {
      "responsable": "Nombre del Vendedor",
      "items": [
        { "producto_id": 1, "cantidad": 5 }
      ]
    }
    ```
*   **Descripcion:** Descuenta stock y registra la transacción. Falla si no hay stock suficiente (ACID).

### 3. Registrar Ingreso (Entrada)
**POST** `/api/ingresos`
*   **Request Body:**
    ```json
    {
      "responsable": "Nombre del Comprador",
      "items": [
        { "producto_id": 1, "cantidad": 10 }
      ]
    }
    ```

### 4. Consultar Kardex
**GET** `/api/kardex?producto_id={id}`
*   **Descripcion:** Retorna el historial de movimientos de un producto específico.

### 5. Ajuste de Inventario
**POST** `/api/ajustes`
*   **Request Body:**
    ```json
    {
      "producto_id": 1,
      "cantidad": 100,
      "responsable": "Administrador"
    }
    ```
*   **Descripcion:** Sobrescribe el stock actual con un valor absoluto y registra el ajuste.

---

## Pruebas del Sistema

Puedes probar el flujo completo del sistema (Frontend + Backend) siguiendo estos pasos:

### Escenario A: Uso de la Interfaz (Frontend)
1. Asegúrate de que el **Backend** esté corriendo en `http://localhost:8000`.
2. Ejecuta el **Frontend** con `flutter run -d chrome`.
3. Desde la UI, puedes:
   * **Dashboard:** Visualizar alertas de stock bajo y valor total del inventario.
   * **Catálogo:** Crear, editar o eliminar productos.
   * **Transacciones:** Registrar una "Entrada" o "Salida" masiva de productos.
   * **Kardex:** Consultar el historial de movimientos filtrado por producto.

### Escenario B: Pruebas de API (cURL)
Con el servidor corriendo, abre una nueva pestaña en tu terminal y ejecuta los siguientes comandos para simular peticiones directas:

Prueba 1: Gestion de Catalogo (CRUD)
```bash
# Agregar Producto
curl -i -X POST http://localhost:8000/api/catalogo \
-H "Content-Type: application/json" \
-d '{"codigo": "PRD-X", "nombre": "Nuevo Producto", "categoria": "Test", "ubicacion": "Bodega Principal", "precio": 9.99, "stock_actual": 0}'

# Editar Producto (ID 1)
# Editar Producto (ID 1)
curl -i -X PUT http://localhost:8000/api/catalogo \
-H "Content-Type: application/json" \
-d '{"id": 1, "codigo": "PRD-001", "nombre": "Producto Editado", "categoria": "Redes", "ubicacion": "Bodega Auxiliar", "precio": 19.99, "stock_actual": 50}'

# Eliminar Producto (ID 2)
curl -i -X DELETE "http://localhost:8000/api/catalogo?id=2"
```

Prueba 2: Registro de Ventas (Sofia)
```bash
curl -i -X POST http://localhost:8000/api/ventas \
-H "Content-Type: application/json" \
-d '{
    "responsable": "Sofia Izaguirre",
    "items": [{"producto_id": 1, "cantidad": 2}]
}'
```

Prueba 3: Ingreso de Mercaderia (Daniel)
```bash
curl -i -X POST http://localhost:8000/api/ingresos \
-H "Content-Type: application/json" \
-d '{
    "responsable": "Daniel Cortez",
    "items": [{"producto_id": 1, "cantidad": 20}]
}'
```
Prueba 4: Historial de Kardex (Alexander)
```bash
curl -i -X GET "http://localhost:8000/api/kardex?producto_id=1"
```
Resultado esperado: Todas las peticiones deben devolver un código HTTP/1.1 200 OK o 201 Created con su respectivo mensaje en formato JSON confirmando la ejecución de la transacción.

## Screenshots de la Interfaz

### Dashboard
![Dashboard](screenshots/dashboard.png)

### Catálogo de Productos
![Catálogo](screenshots/catalog.png)

### Registro de Transacciones
![Transacciones](screenshots/transaction.png)

### Historial de Kardex
![Kardex](screenshots/kardex.png)

### Agregar Producto
![Agregar Producto](screenshots/addProduct.png)