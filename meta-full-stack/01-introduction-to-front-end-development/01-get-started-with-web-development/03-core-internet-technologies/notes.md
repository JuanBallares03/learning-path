# Protocolos de internet

## Protocolos IPv4 y IPv6

Los protocolos IP Version4 y IP Version6 son dos versiones del protocolo de IP (Internet Protocol):

- El protocolo IPv4 una dirección IP consta de cuatro octetos separados por puntos. 
Ejemplo: 192.0.2.235

- En el protocolo IPv6 la dirección IP consta de ocho grupos de digitos hexadecimales separados por dos puntos. 
Ejemplo: 4527:0a00:1567:0200:ff00:0042:8329:1f3d

## Direcciones IP

Una dirección IP es la forma en la que se identifica un dispositivo dentro de una red. Cada ordenador tiene su propia IP unica.


## Protocolos más comunes

- Transmission Control Protocol conocido como TCP: El TCP se usa para los datos que deben llegar correctamente y en orden. Esto se debe a que el TCP puede hacer frente a los paquetes de datos que llegan fuera de servicio, se dañan o se corrompen, o se caen o se pierden, aunque con un pequeño retraso

- User Datagram Protocol, también conocido como UDP: El protocolo UDP no garantiza que los paquetes lleguen correctamente ni en orden, e incluso pueden no llegar. Se usa en casos donde los datos pueden tolerar cierta pérdida de información, como en videollamadas o transmisión de video en directo (streaming).

- DNS (Domain Name System), la resolución DNS es crucial para convertir nombres de dominio fáciles de usar en direcciones IP. el DNS facilita el acceso a los sitios web utilizando nombres de dominio fáciles de recordar en lugar de tener que memorizar direcciones IP

- El DNS busca la dirección IP relacionada con el nombre de dominio que escribiste y, gracias a eso, el navegador puede utilizar esa IP para comunicarse con el servidor del sitio web.

- El comando ping es una herramienta sencilla, pero potente para explorar los protocolos de Internet.

# Protocolo HTTP (HyperText Transfer Protocol)

## ¿Qué es HTTP?

- HTTP es un protocolo que permite al navegador comunicarse con el servidor del sitio web al que queremos ingresar. Se usa para transferir recursos web como documentos HTML, imágenes, estilos y otros archivos. Es un protocolo basado en solicitud-respuesta.
- Existen diferentes versiones de HTTP. Las más usadas son 1.1 y 2.0.
- HTTPS es la versión segura de HTTP. Se utiliza para comunicarse de manera segura dos computadores, encriptando la información que se envia y se recibe para que nadie mas la pueda ver. La gran diferencia entre HTTP Y HTTPS, es que se convierte en un codigo secreto antes de enviar para que solamente la otra computador pueda convertir secreto en el original. Si alguien llegara ver el codigo, no seria posible comprenderlo o leerlo.

## HTTP Request (solicitud)

1. **Método:** Describe el método que quiere realizar el usuario.
   - GET: Recuperar información del servidor.
   - POST: Enviar los datos.
   - PUT: Se utiliza para actualizar los datos.
   - DELETE: Elimina los datos.

2. **Ruta.**

3. **Versión y cabeceras:** Las cabeceras contienen información adicional sobre la solicitud y el cliente que realiza la solicitud.

## HTTP Response (respuesta)

- Siguen un formato similar al de la solicitud.
- Después de las cabeceras contendrá un mensaje opcional (Message Body). Este trae el contenido de la respuesta, como el documento HTML, imágenes, estilos y otros archivos.
- El código de la cabecera indica el estado de la solicitud. El código 200 significa que se completó con éxito. Tienen un rango desde 100 hasta 599.

### Grupos de códigos de estado

Existen cinco grupos de códigos de estado:

1. Información: 100-199. 
2. Exitoso: 200-299.
3. Redirección: 300-399.
4. Error del cliente: 400-499.
5. Error del servidor: 500-599.
