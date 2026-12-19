# 🧠 rush-brain — Cerebro de RushAI (repo privado)

Memoria de **RushAI** en texto plano. Vive en GitHub, se clona en disco y cuesta **0 MB de RAM**. No hace falta abrir Obsidian.

| Archivo | Para qué sirve |
|---|---|
| `reglas.md` | Reglas fijas del agente (estilo, seguridad, límites). Se carga siempre. |
| `lecciones.md` | Lo aprendido de errores reales. RushAI lo lee antes de programar y lo amplía solo (`save_lesson`). |
| `proyectos/*.md` | Resumen de cada proyecto (stack, rutas, estado). |

## Cómo se automejora
1. Escribe código, compila y lee el error real.
2. Lo corrige y repite hasta que pasa.
3. Guarda la regla en `lecciones.md` con `save_lesson`.
4. Sube todo con `brain_sync` (`git commit` + `push`).

Para conectar con GitHub: `.\conectar_github.ps1`
