# Sistema Integral de Gestión — Fábrica de Pastas

Trabajo Práctico Final de la cátedra **Diseño de Sistemas de Información** — Ingeniería en Sistemas de Información (UTN Facultad Regional Trenque Lauquen, 2026).

* **Alumno:** Alvarez, Juan Eduardo
* **Profesores:** Carabelli, Luis / Tolosa, David
* **Fecha de entrega:** 30/11/2026
* **Link del prototipo publicado:** [sistema-fabrica-de-pastas](https://edu1993.github.io/sistema-fabrica-de-pastas/)

---

## Descripción del proyecto

Este repositorio reúne los entregables completos del análisis y diseño orientado a objetos del **Sistema Integral de Gestión para una Fábrica de Pastas**: el prototipo funcional de pantallas web, el código fuente y las imágenes de los 197 diagramas UML, y el documento fuente HTML preparado para compilar el PDF del Trabajo Práctico.

---

## Estructura y contenido de cada carpeta

```text
sistema-fabrica-de-pastas/
├── README.md          # Documentación general del proyecto y guía de carpetas
├── pantallas/         # Prototipo web completo (32 vistas + index.html + CSS + capturas)
├── documento_tp/      # Fuente HTML del TP, script de compilación a PDF e instrucciones
├── diagramas_puml/    # 197 archivos fuente en formato PlantUML (.puml)
└── diagramas_img/     # 197 diagramas UML renderizados en PNG
```

### 1. `pantallas/`
Contiene todo el prototipo de interfaz web del sistema, completamente autocontenido y sin dependencias externas:
* `index.html`: página de entrada del sistema (Panel Operativo del Día) con menú lateral completo.
* `styles.css`: hoja de estilos compartida por todas las vistas.
* `vista_01_inicio_panel_operativo.html` a `vista_32_parametros_domicilios_iva_pagos.html`: las 32 pantallas navegables que cubren el CRUD y los circuitos operativos de Clientes y Cuentas Corrientes, Productos, Recetas, Pedidos, Hojas de Ruta y Remitos, Donaciones, Facturación y Cobros, Caja Diaria, Planificación y Órdenes de Producción, Maquinarias y Mantenimiento, Materias Primas, Proveedores, Compras, Empleados y Parámetros (con exportación real a CSV en los listados).
* `capturas/`: capturas PNG de las 32 pantallas utilizadas como figuras en la Sección 7 del documento del TP.

### 2. `documento_tp/`
Contiene todo lo necesario para generar y reproducir el documento del Trabajo Práctico en PDF:
* `TP_Fabrica_de_Pastas.html`: documento fuente completo en HTML/CSS (formato A4 con portada, índice independiente, secciones 1 a 7 y Anexo I) con rutas relativas hacia `../diagramas_img/` y `../pantallas/capturas/`.
* `render_pdf.sh`: script ejecutable para compilar automáticamente el HTML a PDF usando Chromium o Google Chrome.
* `README.md`: guía paso a paso con las distintas opciones de renderizado (script automático, comando manual en terminal, impresión desde navegador y regeneración de diagramas PlantUML).

### 3. `diagramas_puml/`
Contiene los **197 archivos fuente en PlantUML (`.puml`)** organizados por tipo de diagrama:
* **8 diagramas de clases** (`01_clase_general.puml` y 7 subsistemas `02_clase_*` a `06c_clase_*`).
* **3 diagramas de patrones de diseño** (`06d_patron_factory_method_*`, `06e_patron_facade_*`, `06f_patron_strategy_*`).
* **8 diagramas de casos de uso** (`07_uc_general.puml` y 7 subsistemas `08_uc_*` a `10e_uc_*`).
* **112 diagramas de secuencia** (28 grupos CRUD con escenarios Alta, Baja, Modificar y Consulta).
* **36 diagramas de actividad**, **16 diagramas de comunicación** y **14 diagramas de máquina de estados**.

### 4. `diagramas_img/`
Contiene las **197 imágenes PNG** ya renderizadas correspondientes uno a uno con los archivos de `diagramas_puml/`, listas para visualizar directamente o incrustar al compilar `documento_tp/TP_Fabrica_de_Pastas.html`.

---

## Cómo ejecutar el prototipo en local

Abrí `pantallas/index.html` con doble clic en cualquier navegador, o levantá un servidor local:

```bash
cd pantallas
python3 -m http.server 8000
```

---

## Cómo compilar el documento del TP a PDF

Entrá en `documento_tp/` y ejecutá:

```bash
cd documento_tp
bash render_pdf.sh
```

Para ver las opciones manuales (navegador o regeneración de `.puml`), consultá [`documento_tp/README.md`](documento_tp/README.md).
