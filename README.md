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
- **Archivo del laminador (v1.1):** carga el `.gcode` o `.gcode.3mf` de Creality Print, OrcaSlicer, Bambu Studio, PrusaSlicer o Cura
  y la app completa sola los gramos de cada filamento y el tiempo de impresión. En el PC también puedes arrastrar el archivo a la pantalla.
- **Catálogo de productos (v1.1):** guarda tus productos con foto, gramos y tiempos para cotizarlos en dos toques.
  El precio del catálogo se recalcula con tus costos actuales.
- **Imagen de cotización (v1.1):** genera una imagen de 1080×1350 con tu logo, la foto del producto y el precio,
  lista para enviar por WhatsApp o Instagram. El logo y los textos se configuran en Ajustes.
- **Inventario de carretes (v1.2):** registra tus carretes abiertos y asígnalos a cada pedido. Al pasar a «Impresa» o «Entregada»
  se descuentan los gramos (reales si los anotaste); si el pedido vuelve atrás, el filamento regresa al stock. Puedes corregir el stock
  pesando el carrete, y la app avisa cuando queda poco o cuando un pedido necesita más filamento del que tienes.
- **Panel del taller (v1.2):** vendido, ganancia y margen real, ticket promedio, aceptación, pedidos por entregar, ventas por mes,
  productos más vendidos y precisión del laminador (con botón para ajustar la reserva por fallas según lo que realmente usas).
- **Sincronización (v2.0):** con una cuenta (correo y contraseña) el teléfono y el PC comparten cotizaciones, catálogo, fotos,
  carretes y ajustes a través de Supabase. Funciona sin internet y sincroniza al volver la conexión; si dos dispositivos editan
  lo mismo, gana el cambio más reciente de cada registro. Sin cuenta, la app sigue funcionando solo en el dispositivo.
- **Datos:** se guardan en cada dispositivo (el respaldo incluye el catálogo, las fotos y los carretes). Puedes exportarlos a Excel (CSV) y descargar un respaldo .json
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
| `supabase/esquema.sql` | Tabla, permisos (RLS) y regla de "gana el más reciente" para la sincronización. |

## Publicar una versión nueva

1. Edita `docs/index.html`.
2. En `docs/sw.js`, cambia `VERSION` (por ejemplo, a `calc3d-v1.1`) para que los teléfonos tomen la versión nueva.
3. En `src-tauri/tauri.conf.json` y `src-tauri/Cargo.toml`, sube el número `version`.
4. Sube los cambios a `main`. La app web se actualiza sola en 1 o 2 minutos, y GitHub Actions
   compila el `.exe` (unos 5 minutos) y lo publica en Releases con el número de versión nuevo.

Tus cotizaciones no se pierden al actualizar.
