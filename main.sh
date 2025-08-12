NOMBRE="JuanEcheverry"
CARPETA="/JuanEcheverry-2928490"

mkdir -p "$CARPETA"
for i in $(seq 1 100); do
  touch "${CARPETA}/${NOMBRE}-archivo${i}.txt"
done