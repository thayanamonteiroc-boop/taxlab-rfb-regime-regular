#!/bin/sh
set -eu
java -jar /app/api-regime-geral.jar &
JAVA_PID=$!
trap 'kill "$JAVA_PID" 2>/dev/null || true' TERM INT
nginx -g 'daemon off;' &
NGINX_PID=$!
while kill -0 "$JAVA_PID" 2>/dev/null && kill -0 "$NGINX_PID" 2>/dev/null; do sleep 2; done
kill "$JAVA_PID" "$NGINX_PID" 2>/dev/null || true
wait || true
exit 1
