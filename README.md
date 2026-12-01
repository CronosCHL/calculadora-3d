# Calculadora 3D · Full3DPuq

Cotizador de impresión 3D con historial de cotizaciones y trazabilidad de pedidos.
Funciona sin internet, en el teléfono (como app instalable) y en Windows (con instalador .exe).

- **App web / teléfono:** https://cronoschl.github.io/calculadora-3d/
- **Instalador de Windows:** pestaña [Releases](../../releases) → descarga el archivo `.exe`.

## Qué hace

- **Cotizar:** usa las mismas fórmulas que la planilla original (material + electricidad + uso de máquina + ganancia).
  Además puede sumar trabajo, insumos/embalaje, reserva por fallas, comisión de pago, IVA, redondeo y envío.
  Todos estos extras vienen en 0, así que por defecto el resultado es igual al del Excel.
- **Historial:** cada cotización recibe un código correlativo (F3D-0001…). Se puede buscar y filtrar por estado,
  y muestra la tasa de aceptación, lo vendido y la ganancia.
- **Trazabilidad de cada pedido:** estados (Cotizada → Aceptada → En impresión → Impresa → Entregada / Rechazada / Cancelada),
  bitácora con fecha y hora de cada cambio, notas libres, impresora usada, lote o carrete de cada filamento,
  y gramos y horas reales para comparar el costo real con el cotizado.
  Los precios quedan congelados en cada cotización. "Re-cotizar" crea una nueva con los precios actuales y deja enlazadas las dos.
- **Datos:** se guardan en cada dispositivo. Puedes exportarlos a Excel (CSV) y descargar un respaldo .json
  para restaurarlo en otro dispositivo.

## Instalar

- **Android (Chrome):** abre el enlace de la app → menú ⋮ → **Instalar app**.
- **iPhone (Safari):** abre el enlace de la app → **Compartir** → **Agregar a inicio**.
- **Windows:** descarga el `.exe` desde Releases y ábrelo. Como el instalador no está firmado, Windows puede mostrar
  el aviso "Windows protegió su PC": pulsa **Más información → Ejecutar de todas formas**.
  No necesita permisos de administrador.

Las cotizaciones de cada dispositivo son independientes. Para pasarlas de uno a otro, usa
**Ajustes → Descargar respaldo** en uno y **Restaurar respaldo** en el otro.

## Estructura

| Carpeta | Contenido |
|---|---|
| `docs/` | La app (`index.html`, `manifest.webmanifest`, `sw.js`, `icons/`). GitHub Pages la publica desde aquí. |
| `src-tauri/` | Envoltorio de escritorio con [Tauri 2](https://tauri.app) que genera el instalador de Windows. |
| `.github/workflows/` | Compilación automática del `.exe` en GitHub Actions. |

## Publicar una versión nueva

1. Edita `docs/index.html`.
2. En `docs/sw.js`, cambia `VERSION` (por ejemplo, a `calc3d-v1.1`) para que los teléfonos tomen la versión nueva.
3. En `src-tauri/tauri.conf.json` y `src-tauri/Cargo.toml`, sube el número `version`.
4. Sube los cambios a `main`. La app web se actualiza sola en 1 o 2 minutos.
5. Para publicar el instalador nuevo, crea una etiqueta con la versión (por ejemplo, `v1.1.0`).
   GitHub Actions compila el `.exe` y lo publica en Releases.

Tus cotizaciones no se pierden al actualizar.
