## 1.1.1
- El menú desplegable (DropdownMenu) usa la misma caja de 40 y los mismos bordes que los campos de texto; antes medía 56.

## 1.1.0
- Tema oscuro calculado con las reglas de tono de Material 3 sobre las paletas PIDI (antes venía copiado fijo). Las superficies (tarjetas, menús, hojas) ahora van de más oscura a más clara a partir del fondo PIDI #22222C y con su mismo tono.
- PidiTextField: TalkBack y VoiceOver anuncian un solo elemento con la etiqueta como nombre del campo, y la etiqueta se pinta de rojo también cuando el error viene del validator de un Form. Nuevos parámetros focusNode y autofillHints.
- flutter_lints 6.0.0.
- Pruebas del tema oscuro, de los botones de acción, de la semántica y del error del campo.

## 1.0.0
- Primera versión: esquemas Light y Dark PIDI, escala tipográfica Roboto, formas de 4 px en controles, espaciado y PidiTextField.
