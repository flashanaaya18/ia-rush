# Lecciones aprendidas (RushAI las lee antes de programar)

## egui 0.31: `.context_menu` sobre `CentralPanel` roba todos los clics
`central.response.context_menu(..)` coloca un widget `Sense::click` encima de todo el panel y se pierden clics y dobles clics. Solución: dentro del panel, **antes** de dibujar el contenido, usar `ui.interact(ui.max_rect(), ui.id().with("bg"), Sense::click())` y ponerle el `context_menu` a esa respuesta.

## egui: arrastrar vs doble clic
Con `Sense::click_and_drag()` un movimiento mínimo se vuelve arrastre y cancela el doble clic. Iniciar el arrastre solo si el puntero se movió más de 8 px y con `dragged_by(PointerButton::Primary)`. Respaldo de doble clic: mismo índice dos veces en menos de 450 ms.

## Rust: préstamos al iterar `self`
Iterar `&self.drives` y llamar `self.notify(..)` da E0502. Usar `std::mem::replace(&mut self.drives, nuevo)` y trabajar con el valor viejo.

## windows 0.58
- `FindFirstFileExW` pide `FIND_FIRST_EX_FLAGS(0)`, no un entero.
- Las banderas `FOF_*` son `FILEOPERATION_FLAGS`. Usar `.0 as u16`, no `as u16` directo.
- `DragQueryFileW` recibe `HDROP(handle.0)`. No hacer `GlobalLock` antes.

## Rendimiento: `jwalk` + `rayon` llegaron a 824 MB de RAM
Recorrer el disco con un pool de hilos recorrió carpetas de Windows y junctions. Usar DFS iterativo de un solo hilo, saltar symlinks y bloquear rutas de Windows.

## Fuentes: cuadros `□` en la UI
La fuente por defecto de egui no trae flechas ni símbolos. Dibujar iconos con vectores y cargar `segoeui.ttf` y `seguisym.ttf` desde `C:\Windows\Fonts`.

## Android: app "se ve como TV" en el celular
Casi siempre es el manifest o el flavor. Revisar `screenOrientation="landscape"` en todas las Activity, el filtro `LEANBACK_LAUNCHER` y la detección de TV. Detectar TV solo con `UiModeManager` o `FEATURE_LEANBACK`, nunca por ancho de pantalla.

## Android 15/16: alineación ELF de 16 KB
Compilar Rust con `RUSTFLAGS="-C link-arg=-Wl,-z,max-page-size=16384"` (`cargo ndk`) y `useLegacyPackaging = false` en Gradle.

## Herramientas en este PC
- `run_command` de Antigravity falla si el workspace de la conversación fue borrado. Recrear la carpeta.
- `pnpm`/`npm` y descargas de crates necesitan salir de la sandbox.
- JADX: `java -cp jadx-gui-*-all.jar jadx.cli.JadxCLI -d salida archivo.apk`.

## Ollama + qwen2.5-coder:3b escribe la herramienta como texto
El modelo a veces responde un JSON `{"name":..,"arguments":..}` en content en vez de 	ool_calls. RushAI lo detecta (	ext_tool_call), ejecuta la herramienta y devuelve el resultado como mensaje de usuario. Si falla seguido, usar un modelo mayor (Gemini o Groq).

## PowerShell 5.1 y argumentos con JSON
Al pasar JSON a un .exe hay que escapar las comillas como `\"`, y los argumentos con espacios dentro del JSON se parten. Para pruebas usar valores de una sola palabra.

## 2026-12-19 — Error al leer proyectos_activos.md
El sistema no puede encontrar la ruta especificada. (os error 3)

## 2026-12-19 — Error al leer proyectos_activos.md
El sistema no puede encontrar la ruta especificada. (os error 3)

## 2026-12-19 — Error al leer proyectos_activos.md
El sistema no puede encontrar la ruta especificada. (os error 3)

## 2026-12-19 — Error al leer proyectos_activos.md
El sistema no puede encontrar la ruta especificada. (os error 3)

## 2026-12-19 — Error al leer proyectos_activos.md
El sistema no puede encontrar la ruta especificada. (os error 3)

## 2026-12-19 — Error al leer proyectos_activos.md
El sistema no puede encontrar la ruta especificada. (os error 3)

## 2026-12-19 — Error al leer proyectos_activos.md
El sistema no puede encontrar la ruta especificada. (os error 3)

## 2026-12-19 — Error al leer proyectos_activos.md
El sistema no puede encontrar la ruta especificada. (os error 3)
