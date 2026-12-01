#!/usr/bin/env bash
set -euo pipefail
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
./run.sh "$tmp/sysroot"
cat > "$tmp/event.c" <<'EOF'
#include <uv.h>
#include <stdio.h>
static void fired(uv_timer_t *t) { puts(uv_version_string()); uv_close((uv_handle_t*)t, NULL); }
int main(void) {
  uv_loop_t loop;
  uv_timer_t timer;
  if (uv_loop_init(&loop) || uv_timer_init(&loop, &timer) || uv_timer_start(&timer, fired, 0, 0)) return 1;
  uv_run(&loop, UV_RUN_DEFAULT);
  return uv_loop_close(&loop);
}
EOF
cc -I"$tmp/sysroot/usr/include" "$tmp/event.c" -L"$tmp/sysroot/usr/lib" -luv -o "$tmp/event"
LD_LIBRARY_PATH="$tmp/sysroot/usr/lib" "$tmp/event" | grep -Fx 1.51.0

printf corrupt > "$tmp/wrong.tar.gz"
if LIBUV_ARCHIVE="$tmp/wrong.tar.gz" ./run.sh "$tmp/corrupt-stage"; then
  echo "modified source archive was accepted" >&2
  exit 1
fi
test ! -e "$tmp/corrupt-stage"
