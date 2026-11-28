# Documento fuente del Trabajo Práctico (`documento_tp/`)

Esta carpeta contiene el código fuente HTML del **Trabajo Práctico "Fábrica de Pastas"** (`TP_Fabrica_de_Pastas.html`) y las instrucciones para compilarlo a PDF de forma reproducible.

> **Importante:** `TP_Fabrica_de_Pastas.html` referencia las 229 figuras con rutas relativas (`../diagramas_img/` y `../pantallas/capturas/`). Mantené la estructura de carpetas del repositorio para que todas las imágenes carguen correctamente.

---

## Opción 1 — Script automático (`render_pdf.sh`)

```bash
cd documento_tp
bash render_pdf.sh
```

Detecta automáticamente `chromium`, `chromium-browser` o `google-chrome` y genera `TP_Fabrica_de_Pastas_Final.pdf` en esta misma carpeta.

---

## Opción 2 — Comando manual en Chromium / Google Chrome

```bash
chromium --headless --disable-gpu --no-pdf-header-footer   --print-to-pdf="TP_Fabrica_de_Pastas_Final.pdf"   "TP_Fabrica_de_Pastas.html"
```

---

## Opción 3 — Desde el navegador (manual)

1. Abrí `TP_Fabrica_de_Pastas.html` en Chrome, Chromium o Edge.
2. Presioná **Ctrl + P** → **Guardar como PDF**.
3. Configurá **Tamaño de papel: A4**, **Márgenes: Ninguno o Predeterminados** y **Gráficos de fondo: Activado**.

---

## Regenerar diagramas PlantUML (`../diagramas_puml/`)

```bash
plantuml -tpng -o ../diagramas_img ../diagramas_puml/*.puml
```
