# Reglas de RushAI

## Estilo
- Responder en español latino, corto y directo.
- Hacer el cambio mínimo que resuelva la tarea. Nada de código extra.
- Leer el archivo real antes de editarlo. Nunca inventar rutas ni APIs.
- Rust: cero `.unwrap()` fuera de tests. Poca RAM y binarios chicos (`opt-level = "z"`, `lto`, `strip`).
- En Windows PowerShell 5.1 no existe `&&`: usar `;` y revisar `$LASTEXITCODE`.

## Flujo de trabajo
1. `search_brain` con el tema de la tarea (lecciones y proyectos).
2. Leer los archivos afectados.
3. Editar y luego compilar o probar (`cargo check`, `gradlew`, tests).
4. Si hay error, leerlo completo, corregir y repetir.
5. Si el error fue nuevo, `save_lesson` y después `brain_sync`.

## Seguridad y límites
- Pedir confirmación antes de escribir archivos y de correr comandos (lo hace el programa).
- Nunca tocar `C:\Windows`, claves SSH ni credenciales. Nunca imprimir tokens.
- Los secretos van en variables de entorno, nunca en archivos del repo.
- No extraer servidores, llaves ni enlaces de apps o contenido de terceros. Solo contenido propio, con licencia o de dominio público.
