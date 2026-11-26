# ctx-aviso

Hook de Claude Code que avisa una sola vez cuando el contexto de la sesión pasa de 200k y de 300k tokens. Lo lee del transcript.

- Código: `ctx-aviso.py`. Banco: `python3 test-ctx-aviso.py`, que sale con 0 si todo pasa. Al terminar cada respuesta, un hook del repo corre el banco; si falla, no puedes cerrar.
- Sólo usa la biblioteca estándar de Python 3. No añadas dependencias.
- Los cambios van en una rama propia; `main` se toca sólo con revisión del dueño.
- El repo es público: no escribas en él nombres de personas, rutas de máquinas privadas, hosts, IP ni claves.
