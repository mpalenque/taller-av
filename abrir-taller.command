#!/bin/bash
# ---------------------------------------------------------------
#  Taller AV — abrir la presentación
#
#  Doble clic en este archivo. Levanta un servidor local en esta
#  carpeta y abre el navegador. Sirve la presentación por http,
#  que es como los embeds de YouTube esperan ser cargados: así se
#  evitan los bloqueos que a veces aparecen al abrir el HTML como
#  archivo suelto (file://).
#
#  Dejá esta ventana abierta mientras dure el taller.
# ---------------------------------------------------------------

cd "$(dirname "$0")" || exit 1

PY=""
command -v python3 >/dev/null 2>&1 && PY="python3"
if [ -z "$PY" ]; then
  echo "No encontré python3. Abro el archivo directamente."
  open "taller-av.html"
  exit 0
fi

PORT=8321
while lsof -i :"$PORT" >/dev/null 2>&1; do PORT=$((PORT+1)); done

"$PY" - "$PORT" >/dev/null 2>&1 <<'PYEOF' &
import os, re, sys, shutil
from http.server import ThreadingHTTPServer, SimpleHTTPRequestHandler

class RangeHandler(SimpleHTTPRequestHandler):
    protocol_version = "HTTP/1.1"
    def log_message(self, *args):
        pass

    def send_head(self):
        path = self.translate_path(self.path)
        if os.path.isdir(path):
            return super().send_head()
        ctype = self.guess_type(path)
        if path.lower().endswith(".mov"):
            ctype = "video/mp4"
        try:
            f = open(path, "rb")
        except OSError:
            self.send_error(404, "File not found")
            return None
        try:
            fs = os.fstat(f.fileno())
            size = fs.st_size
            rng = self.headers.get("Range")
            self._rem = None
            if rng:
                m = re.match(r"bytes=(\d*)-(\d*)", rng)
                if m:
                    g1, g2 = m.groups()
                    if g1 == "" and g2 != "":
                        start = max(0, size - int(g2))
                        end = size - 1
                    else:
                        start = int(g1) if g1 else 0
                        end = int(g2) if g2 else size - 1
                    if start >= size or start > end:
                        self.send_response(416)
                        self.send_header("Content-Range", f"bytes */{size}")
                        self.send_header("Content-Length", "0")
                        self.end_headers()
                        f.close()
                        return None
                    end = min(end, size - 1)
                    length = end - start + 1
                    f.seek(start)
                    self._rem = length
                    self.send_response(206)
                    self.send_header("Content-Type", ctype)
                    self.send_header("Accept-Ranges", "bytes")
                    self.send_header("Content-Range", f"bytes {start}-{end}/{size}")
                    self.send_header("Content-Length", str(length))
                    self.send_header("Last-Modified", self.date_time_string(fs.st_mtime))
                    self.end_headers()
                    return f
            self._rem = size
            self.send_response(200)
            self.send_header("Content-Type", ctype)
            self.send_header("Accept-Ranges", "bytes")
            self.send_header("Content-Length", str(size))
            self.send_header("Last-Modified", self.date_time_string(fs.st_mtime))
            self.end_headers()
            return f
        except Exception:
            f.close()
            raise

    def copyfile(self, source, outputfile):
        rem = getattr(self, "_rem", None)
        try:
            if rem is None:
                shutil.copyfileobj(source, outputfile)
                return
            while rem > 0:
                buf = source.read(min(65536, rem))
                if not buf:
                    break
                outputfile.write(buf)
                rem -= len(buf)
        except (BrokenPipeError, ConnectionResetError):
            pass

ThreadingHTTPServer(("127.0.0.1", int(sys.argv[1])), RangeHandler).serve_forever()
PYEOF
PID=$!
trap 'kill $PID 2>/dev/null' EXIT
sleep 1

open "http://localhost:$PORT/taller-av.html"

echo
echo "  Taller AV — servidor local en http://localhost:$PORT"
echo "  Dejá esta ventana abierta mientras dure el taller."
echo "  Para terminar: Ctrl-C, o cerrá la ventana."
echo

wait $PID
