#!/bin/bash
# Descarga los videos e imágenes del taller a la carpeta media/, con los nombres
# exactos que la presentación busca. El archivo local siempre tiene prioridad
# sobre el embed de YouTube: una vez descargado, el reproductor deja de depender de internet.
#
# Uso: doble clic en este archivo. Requiere yt-dlp.
#   Instalar:  brew install yt-dlp        (o)   pip3 install -U yt-dlp

cd "$(dirname "$0")" || exit 1
mkdir -p media

if ! command -v yt-dlp >/dev/null 2>&1; then
  echo "yt-dlp no está instalado."
  echo "Instalalo con:   brew install yt-dlp    (o)    pip3 install -U yt-dlp"
  echo
  read -n 1 -s -r -p "Enter para cerrar"
  exit 1
fi

# H.264 + AAC en mp4: es lo que reproducen Safari y Chrome sin plugins.
FMT='bv*[vcodec^=avc1][height<=1080]+ba[ext=m4a]/b[ext=mp4]/b'

bajar () {  # bajar <archivo-destino> <url>
  if [ -f "media/$1" ]; then
    echo "· $1 ya está, lo salteo"
    return
  fi
  echo "↓ $1"
  yt-dlp --no-playlist -f "$FMT" --merge-output-format mp4 -o "media/$1" "$2" \
    || echo "  ✗ falló $1"
}

echo "=== Videos ==="
# akira.mov, oreily.mov, bronie.mov, mcurk.mov, AVANT.mov y KOREA.mov ya están en la carpeta.
bajar v1-01-foley.mp4       "https://www.youtube.com/watch?v=OC7WSENO9H8"
bajar v1-06-ronan.mp4       "https://www.youtube.com/watch?v=s4nBevZJMvk"
bajar v1-06b-mit-genus.mp4  "https://www.youtube.com/watch?v=2W4ZdXOSXiI"
bajar v1-06-entrainment.mp4 "https://www.youtube.com/watch?v=5v5eBf2KwF8"

# A Corny Concerto (1943) está en dominio público en archive.org.
if [ ! -f media/v2-01-looney.mp4 ]; then
  echo "↓ v2-01-looney.mp4"
  ITEM=a-corny-concerto-1943_202304
  FILE=$(curl -sL "https://archive.org/metadata/$ITEM" \
    | python3 -c 'import sys,json,urllib.parse;d=json.load(sys.stdin);n=next((f["name"] for f in d.get("files",[]) if f["name"].lower().endswith((".mp4",".m4v"))),"");print(urllib.parse.quote(n))')
  if [ -n "$FILE" ]; then
    curl -L --fail -o media/v2-01-looney.mp4 "https://archive.org/download/$ITEM/$FILE" \
      || echo "  ✗ falló v2-01-looney.mp4"
  else
    echo "  ✗ no encontré el mp4 en el ítem de archive.org"
  fi
else
  echo "· v2-01-looney.mp4 ya está, lo salteo"
fi

echo
echo "=== Imágenes ==="
[ -f media/img-bouba-kiki.svg ] || curl -L --fail -o media/img-bouba-kiki.svg \
  "https://commons.wikimedia.org/wiki/Special:FilePath/Booba-Kiki.svg" || echo "  ✗ falló img-bouba-kiki.svg"

echo
echo "Listo. Contenido de media/:"
ls -lh media/
echo
echo "Abrí la presentación con abrir-taller.command."
read -n 1 -s -r -p "Enter para cerrar"
