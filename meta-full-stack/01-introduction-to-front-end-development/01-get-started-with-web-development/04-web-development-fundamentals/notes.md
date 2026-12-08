# Otros protocolos de Internet

Un protocolo es un conjunto de reglas que establecen cómo deben comunicarse los dispositivos entre sí.

## 1. Protocolo de configuración dinámica de host (DHCP)

Es un protocolo que permite asignar automáticamente direcciones IP a los dispositivos que se conectan a una red.

## 2. Protocolo del sistema de nombres de dominio (DNS)

Es un protocolo que permite buscar la dirección IP relacionada con un nombre de dominio.

## 3. Protocolo de Acceso a Mensajes de Internet (IMAP)

IMAP permite gestionar y consultar los correos electrónicos directamente desde el servidor, manteniendo los mensajes sincronizados entre dispositivos.

## 4. Protocolo de oficina de correos (POP)

Es un protocolo que permite descargar los correos electrónicos desde un servidor a tu dispositivo. Una vez descargado el correo, este se eliminará.

## 5. FTP (File Transfer Protocol)

Es un protocolo que permite transferir archivos entre un cliente FTP y un servidor FTP.

## 6. Protocolo simple de transmisión de correo (SMTP)

SMTP es el protocolo utilizado para enviar correos electrónicos.

## 7. Protocolo Secure Shell (SSH)

SSH es un protocolo que permite conectarnos de forma remota a otro ordenador o servidor y controlarlo mediante comandos.

## 8. Protocolo seguro de transferencia de archivos (SFTP)

SFTP es un protocolo que permite transferir y gestionar archivos entre tu ordenador y un servidor de forma segura, utilizando SSH.

### Diferencia entre SSH y SFTP

- **SSH:** permite conectarte a un servidor y controlarlo mediante comandos.
- **SFTP:** permite transferir y gestionar archivos entre tu ordenador y el servidor.

 
# Marcos y bibliotecas

## Biblioteca (Library)

Es un conjunto de código reutilizable que se puede incorporar en un proyecto para añadir funcionalidades sin tener que programarlas desde cero.

## Marco de trabajo (Framework)

Es una estructura o conjunto de herramientas y reglas preestablecidas sobre las que desarrollas tu proyecto.
Proporciona una base y una forma de organizar el código para construir aplicaciones.

# API y servicios

## 1. Interfaz de programación de aplicaciones (API)

Una API es un conjunto de funciones y procedimientos para la creación de aplicaciones que acceden a las características o los datos de un sistema operativo, otra aplicación u otro servicio, permitiendo intercambiar información.

Una API es un puente que permite que dos sistemas o aplicaciones se comuniquen e intercambien información entre sí.

En el desarrollo de software, una API suele ser un puente entre diferentes componentes o sistemas.

Las más comunes son: Browser API, REST API y Sensor-Based API.

## 2. Tipos de API

### 2.1. API del navegador (Browser API)

Permite utilizar funcionalidades que proporciona el navegador o el dispositivo dentro de una aplicación web.

**Ejemplo:** obtener la ubicación del usuario, guardar información en el navegador o mostrar notificaciones.

### 2.2. REST API

Permite que diferentes aplicaciones o sistemas se comuniquen e intercambien información mediante solicitudes HTTP, siguiendo los principios de REST.

**Ejemplo:** consultar los productos de una tienda, iniciar sesión o registrar un usuario.

### 2.3. API basada en sensores (Sensor-Based API)

Permite acceder a los datos obtenidos por los sensores de un dispositivo. Se basa en el Internet de las cosas (IoT).

**Ejemplo:** detectar el movimiento, la orientación o la luz ambiental de un dispositivo.

## 3. API Endpoint

Un endpoint es un punto de acceso de una API al que podemos enviar solicitudes para realizar una operación o consultar información.

**Ejemplo:**

`https://miweb.com/api/usuarios`

## 4. Respuestas comunes de una API

Cuando hacemos una solicitud a una API, esta nos devuelve una respuesta. Dos formatos que podemos encontrar son:

- **Web page (página web):** una respuesta en formato HTML que el navegador puede interpretar y mostrar como una página.
- **JSON:** un formato de texto utilizado para intercambiar información estructurada entre aplicaciones.

## 5. ¿Qué es una API RESTful?

Una API RESTful es una API que sigue los principios y restricciones de REST.

Por ejemplo, una aplicación puede tener los siguientes endpoints:

| Método HTTP | Endpoint | Función |
|---|---|---|
| GET | `/usuarios` | Consultar usuarios. |
| POST | `/usuarios` | Registrar un usuario. |
| PUT | `/usuarios/1` | Actualizar un usuario. |
| DELETE | `/usuarios/1` | Eliminar un usuario. |

# ¿Qué es un IDE (Integrated development environment)?

Un entorno de desarrollo integrado es un sofware para crear aplicaciones, con diferentes herramientas y funcionalidades.

**Ejemplo**: Visual Studio Code

## Funcionalidades de un IDE
1. Detección de errores: permite identificar errores en el código, como errores de sintaxis.

2. Reconocimiento de archivos: identifica los tipos de archivos mediante sus extensiones, por ejemplo .html, .css, .js o .py.

3. Extensiones y complementos: permite añadir herramientas y funcionalidades para facilitar el desarrollo.

4. Refactorización: permite modificar nombres de funciones, variables y otros elementos en diferentes partes del proyecto sin tener que hacerlo manualmente.

5. Autocompletado inteligente (IntelliSense): Proporciona sugerencias mientras escribes código, como nombres de funciones, variables y métodos.

