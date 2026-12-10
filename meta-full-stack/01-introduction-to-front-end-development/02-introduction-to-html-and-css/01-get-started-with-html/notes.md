# ¿Qué es el lenguaje de marcado de hipertexto?

El hipertexto (*Hypertext*) es texto que contiene enlaces que permiten acceder a otros textos.

El marcado se refiere a las etiquetas y elementos utilizados dentro de un documento.

**Etiqueta:** las marcas que delimitan el contenido.

**Ejemplo:** `<p> </p>`

**Elemento HTML:** es el conjunto formado por una etiqueta de apertura, el contenido y una etiqueta de cierre.

**Ejemplo:** `<p>Hola mundo</p>`

Con esta forma se le dice al navegador que se trata de un documento HTML `<!DOCTYPE html>`

`<html></html>` Este será el elemento raíz del documento.  

# Etiquetas HTML básicas

Resumen de las etiquetas HTML más comunes para texto, listas y contenedores.

## Encabezados

Sirven para mostrar títulos y subtítulos. Existen seis niveles, de `<h1>` (el más importante) a `<h6>` (el menos importante).

```html
<h1>Heading 1</h1>
<h2>Heading 2</h2>
<h6>Heading 6</h6>
```

## Párrafos y saltos de línea

- `<p>` contiene texto. El navegador **ignora** los saltos de línea escritos dentro de él.
- `<br>` fuerza un salto de línea y **no necesita etiqueta de cierre**.

```html
<p>
  This paragraph<br>
  contains a lot of lines<br>
  and they are displayed.
</p>
```

## Formato de texto

| Etiqueta   | Qué hace                       | Tipo      |
|------------|--------------------------------|-----------|
| `<strong>` | Pone el texto en **negrita**   | Semántica |
| `<b>`      | Pone el texto en **negrita**   | Visual    |
| `<em>`     | Pone el texto en *cursiva*     | Semántica |
| `<i>`      | Pone el texto en *cursiva*     | Visual    |

```html
<p>No matter how much the dog barks: <strong>don't feed him chocolate</strong>.</p>
<p>The primary colors are <b>red</b>, <b>yellow</b> and <b>blue</b>.</p>
<p>Wake up <em>now</em>!</p>
<p>My favourite book is <i>Dracula</i>.</p>
```

### Diferencias clave

- **`<strong>` vs `<b>`:** se ven igual, pero `<strong>` aporta significado de importancia y `<b>` solo resalta visualmente.
- **`<em>` vs `<i>`:** también se ven igual por defecto. `<em>` enfatiza una palabra o frase; `<i>` marca texto diferente del resto.
- Los lectores de pantalla **no anuncian** la diferencia con `<i>`.

## Listas

- **`<ul>`:** lista desordenada (viñetas).
- **`<ol>`:** lista ordenada (numerada).
- **`<li>`:** cada elemento de la lista, en ambos tipos.

```html
<ul>
  <li>Tea</li>
  <li>Sugar</li>
</ul>

<ol>
  <li>Rocky</li>
  <li>Rocky II</li>
</ol>
```

## Div

`<div>` es un **contenedor genérico** que agrupa contenido. No tiene efecto visual a menos que se le aplique CSS, y puede anidarse dentro de otros`<div>`.

## Comentarios

Permiten dejar notas para otros desarrolladores. El navegador **no los muestra**.

```html
<!-- This is a comment -->
```

## Tipos de campos de un formulario

| Elemento / tipo | Para qué sirve |
|---|---|
| `<input type="text">` | Texto de una sola línea. |
| `<input type="password">` | Oculta los caracteres que se escriben. |
| `<input type="checkbox">` | Permite marcar ninguna, una o varias opciones. |
| `<input type="radio">` | Permite elegir una sola opción dentro de un grupo (mismo `name`). |
| `<input type="number">` | Solo acepta números. |
| `<input type="email">` | El navegador valida que parezca un correo. |
| `<input type="file">` | Permite elegir un archivo del dispositivo. |
| `<input type="submit">` | Botón que envía el formulario. |
| `<textarea>` | Texto de varias líneas. |
| `<select>` con `<option>` | Lista desplegable para elegir una opción. |

# Introduccíon al DOM

El modelo de objetos de documentos (Document Object Model), es una representación de todos los elementos del documento HTML, organizados en una estructura de árbol, para que JavaScript pueda acceder a ellos y modificarlos.

 