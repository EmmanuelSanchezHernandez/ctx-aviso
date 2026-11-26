#!/bin/sh
# Stop: corre el banco del repo; si falla, exit 2 para que Claude lo arregle antes de cerrar.
# Si ya se devolvió una vez en este turno (stop_hook_active), no encadena bloqueos.
grep -q '"stop_hook_active": *true' && exit 0
cd "${CLAUDE_PROJECT_DIR:-.}" || exit 0
out=$(PYTHONDONTWRITEBYTECODE=1 python3 test-ctx-aviso.py 2>&1) && exit 0
printf 'El banco falla (python3 test-ctx-aviso.py):\n%s\n' "$(printf '%s\n' "$out" | tail -20)" >&2
exit 2
