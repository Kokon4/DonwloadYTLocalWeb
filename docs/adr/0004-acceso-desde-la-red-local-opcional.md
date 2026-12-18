# Acceso desde la red local, opcional y desactivado por defecto

Al principio la app solo se podía usar desde el propio PC: escucha en `127.0.0.1` porque no tiene autenticación. Más tarde surgió la necesidad de usarla desde otros dispositivos de casa (móvil, otro ordenador). Se decidió permitirlo **solo si se pide explícitamente**: `docker-compose.yml` publica el puerto en `${DOWNLOADYT_HOST:-127.0.0.1}`, así que basta con `DOWNLOADYT_HOST=0.0.0.0` para abrirla a la red local. Sin esa variable todo sigue como antes.

## Considered Options

- **Abrirla siempre a la red (`0.0.0.0` por defecto)**: descartado. Cualquiera en la misma wifi podría usarla sin contraseña, también en redes que no son de confianza, y sin que el usuario lo haya decidido.
- **Añadir autenticación (usuario y contraseña)**: descartado por ahora. Es una funcionalidad completa (sesiones, almacenamiento de credenciales, pantalla de acceso) para una app de uso doméstico. Si alguna vez se expone fuera de casa, habrá que reabrir esta decisión.
- **Solo local, sin opción**: descartado. Es la necesidad real que motivó este ADR.

## Consequences

- Con el acceso activado, cualquiera en la misma red puede crear, cancelar y recoger Descargas. Debe usarse solo en redes de confianza.
- No hace falta tocar el código: la entrega de archivos ya pasa por el navegador, así que el archivo llega al dispositivo que lo pide (ver ADR 0001).
- En desarrollo, el equivalente es `npm run dev -- --host` (solo Vite queda expuesto; reenvía `/api` al backend local).
