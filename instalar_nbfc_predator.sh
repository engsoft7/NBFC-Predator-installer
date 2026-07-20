#!/bin/bash

set -e

echo "=== Instalação NBFC Acer Predator G3-572 ==="

# Atualizar sistema
sudo apt update

# Dependências
sudo apt install -y \
git \
build-essential \
pkg-config \
lua5.4 \
liblua5.4-dev \
libxml2-dev \
libcurl4-openssl-dev \
jq \
python3

# Baixar NBFC
cd ~

if [ ! -d "nbfc-linux" ]; then
    git clone https://github.com/nbfc-linux/nbfc-linux.git
fi

cd nbfc-linux

# Compilar
make -j$(nproc)
make

sudo make install

# Ativar EC write support
echo "ec_sys write_support=1" | sudo tee /etc/modprobe.d/ec_sys.conf

sudo modprobe ec_sys write_support=1 || true

# Recarregar systemd
sudo systemctl daemon-reload

# Escolher perfil
sudo nbfc config --set "Acer Predator G3-572"

# Backup da configuração
sudo cp \
"/usr/share/nbfc/configs/Acer Predator G3-572.json" \
"/usr/share/nbfc/configs/Acer Predator G3-572.backup.json"

echo "Aplicando curva personalizada..."

python3 <<'PY'

import json

file="/usr/share/nbfc/configs/Acer Predator G3-572.json"

with open(file) as f:
    data=json.load(f)

cpu=[
{"UpThreshold":0,"DownThreshold":0,"FanSpeed":0},
{"UpThreshold":40,"DownThreshold":40,"FanSpeed":30},
{"UpThreshold":50,"DownThreshold":48,"FanSpeed":40},
{"UpThreshold":60,"DownThreshold":58,"FanSpeed":55},
{"UpThreshold":68,"DownThreshold":66,"FanSpeed":65},
{"UpThreshold":72,"DownThreshold":70,"FanSpeed":75},
{"UpThreshold":78,"DownThreshold":76,"FanSpeed":90},
{"UpThreshold":82,"DownThreshold":80,"FanSpeed":100}
]

gpu=[
{"UpThreshold":0,"DownThreshold":0,"FanSpeed":0},
{"UpThreshold":40,"DownThreshold":40,"FanSpeed":25},
{"UpThreshold":50,"DownThreshold":48,"FanSpeed":35},
{"UpThreshold":60,"DownThreshold":58,"FanSpeed":50},
{"UpThreshold":68,"DownThreshold":66,"FanSpeed":60},
{"UpThreshold":72,"DownThreshold":70,"FanSpeed":75},
{"UpThreshold":78,"DownThreshold":76,"FanSpeed":90},
{"UpThreshold":82,"DownThreshold":80,"FanSpeed":100}
]

data["FanConfigurations"][0]["TemperatureThresholds"]=cpu
data["FanConfigurations"][1]["TemperatureThresholds"]=gpu

with open("/tmp/Acer Predator G3-572.json","w") as f:
    json.dump(data,f,indent=2)

PY
sudo cp "/tmp/Acer Predator G3-572.json" "/usr/share/nbfc/configs/Acer Predator G3-572.json"


# Ativar serviço
sudo systemctl enable nbfc_service
sudo cp ~/NBFC-Predator-backup/"Acer Predator G3-572.json" "/usr/share/nbfc/configs/"
sudo systemctl restart nbfc_service


echo
echo "=== CONCLUIDO ==="
echo
sudo nbfc status
