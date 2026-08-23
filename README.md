# Sistema de Control de Inventario 📦

Aplicación web transaccional para el control de inventario orientada a micronegocios locales. Este proyecto automatiza el registro de entradas y salidas de mercadería, garantizando la integridad de la información mediante transacciones de base de datos seguras (Cumplimiento ACID).

**Proyecto de Lenguajes de Programación - Avance 1**

## 👥 Integrantes
* Sofía Izaguirre (Frontend / Ventas)
* Alexander Nieves (Backend / Kardex)
* Daniel Cortez (Backend / Compras)

## 🛠️ Stack Tecnológico
* **Backend:** PHP (API RESTful)
* **Base de Datos:** MySQL (Relacional con soporte ACID)
* **Frontend:** Dart / Flutter Web (En desarrollo)

---

## 🚀 Guía de Instalación (Entorno WSL / Ubuntu)

Dado que las distribuciones de WSL vienen limpias por defecto, es necesario instalar el entorno de servidor y base de datos antes de correr el proyecto. Sigue estos pasos al pie de la letra:

### 1. Instalar Dependencias (PHP y MySQL)
Abre tu terminal en WSL y ejecuta los siguientes comandos para actualizar los repositorios e instalar PHP, el servidor MySQL y la extensión para conectar ambos:

```bash
sudo apt update
sudo apt install mysql-server php-cli php-mysql -y
```

### 2. Configurar Autenticación de MySQL
Por defecto, Ubuntu utiliza un socket para MySQL que bloquea el acceso con contraseña normal. Debemos cambiar esto:

Inicia el servicio de MySQL:

```bash
sudo service mysql start
```

Entra como administrador temporal:
```bash
sudo mysql
```
⚠️ NOTA: Si el comando anterior arroja el error ERROR 1045 (using password: NO), significa que tu entorno MySQL ya tiene una contraseña configurada y no es una instalación limpia. En ese caso, sáltate el resto de este Paso 2 y utiliza mysql -u root -p para avanzar directamente al Paso 3.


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
INSERT INTO productos (codigo, nombre, categoria, stock_actual, precio) VALUES ('PRD-001', 'Cable de Red 10m', 'Componentes', 50, 15.50);
EXIT;
```

## 💻 Levantar el Servidor (Backend)

### Opción A: Podman (Recomendado para Fedora/Linux)
Si tienes Podman y `podman-compose` instalados:
```bash
podman-compose up -d
```

### Opción B: PHP Local (WSL/Ubuntu)
Asegúrate de estar dentro de la carpeta `backend/public`:
```bash
cd backend/public
php -S localhost:8000 index.php
```

## 📝 Documentación de la API (Endpoints)

Todas las peticiones deben incluir la cabecera `Content-Type: application/json`.

### 1. Gestión de Catálogo (CRUD de Productos)
**GET** `/api/catalogo`
*   **Descripción:** Retorna la lista completa de productos.

**POST** `/api/catalogo`
*   **Descripción:** Crea un nuevo producto.
*   **Request Body:**
    ```json
    {
      "codigo": "PRD-002",
      "nombre": "Mouse Óptico",
      "categoria": "Periféricos",
      "stock_actual": 10,
      "precio": 25.00
    }
    ```

**PUT** `/api/catalogo`
*   **Descripción:** Actualiza un producto existente.
*   **Request Body:**
    ```json
    {
      "id": 1,
      "codigo": "PRD-001",
      "nombre": "Cable de Red Pro",
      "categoria": "Redes",
      "stock_actual": 50,
      "precio": 18.50
    }
    ```

**DELETE** `/api/catalogo?id={id}`
*   **Descripción:** Elimina un producto. Falla si el producto tiene historial en el Kardex.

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
*   **Descripción:** Descuenta stock y registra la transacción. Falla si no hay stock suficiente (ACID).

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
*   **Descripción:** Retorna el historial de movimientos de un producto específico.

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
*   **Descripción:** Sobrescribe el stock actual con un valor absoluto y registra el ajuste.

## 🧪 Probar el Avance 1
Con el servidor corriendo, abre una nueva pestaña en tu terminal y ejecuta el siguiente comando curl para simular una petición HTTP POST desde el frontend. Esto descontará stock de la base de datos de manera transaccional:

Prueba 1: Gestión de Catálogo (CRUD)
```bash
# Agregar Producto
curl -i -X POST http://localhost:8000/api/catalogo \
-H "Content-Type: application/json" \
-d '{"codigo": "PRD-X", "nombre": "Nuevo Producto", "categoria": "Test", "precio": 9.99, "stock_actual": 0}'

# Editar Producto (ID 1)
curl -i -X PUT http://localhost:8000/api/catalogo \
-H "Content-Type: application/json" \
-d '{"id": 1, "codigo": "PRD-001", "nombre": "Producto Editado", "categoria": "Redes", "precio": 19.99, "stock_actual": 50}'

# Eliminar Producto (ID 2)
curl -i -X DELETE "http://localhost:8000/api/catalogo?id=2"
```

Prueba 2: Registro de Ventas (Sofía)
```bash
curl -i -X POST http://localhost:8000/api/ventas \
-H "Content-Type: application/json" \
-d '{
    "responsable": "Sofia Izaguirre",
    "items": [{"producto_id": 1, "cantidad": 2}]
}'
```

Prueba 3: Ingreso de Mercadería (Daniel)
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