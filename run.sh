#!/usr/bin/env bash
set -euo pipefail
out=$(realpath -m "${1:?new install tree}")
[[ ! -e $out ]]
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
if [[ -n ${LIBUV_ARCHIVE:-} ]]; then
  cp -- "$LIBUV_ARCHIVE" "$tmp/libuv.tar.gz"
else
  curl -fsSL --retry 3 -o "$tmp/libuv.tar.gz" https://github.com/libuv/libuv/archive/refs/tags/v1.51.0.tar.gz
fi
cd "$tmp"
echo '27e55cf7083913bfb6826ca78cde9de7647cded648d35f24163f2d31bb9f51cd  libuv.tar.gz' | sha256sum -c -
tar -xf libuv.tar.gz
cd libuv-1.51.0
unset ACLOCAL
sh autogen.sh
./configure --prefix=/usr --disable-static
make -j"$(nproc)"
make DESTDIR="$out" install
install -Dm644 LICENSE "$out/usr/share/licenses/libuv/LICENSE"
