# NBFC Acer Predator G3-572

Configuração personalizada do **NoteBook FanControl (NBFC)** para o notebook **Acer Predator Helios 300 G3-572**.

## Recursos

* Curva personalizada de ventoinhas CPU e GPU.
* Ativação do controle EC (`ec_sys write_support=1`).
* Configuração automática do serviço NBFC no boot.
* Ajustes para melhorar refrigeração e controle térmico.

## Curva CPU

| Temperatura | Fan  |
| ----------- | ---- |
| 40°C        | 30%  |
| 50°C        | 40%  |
| 60°C        | 55%  |
| 68°C        | 65%  |
| 72°C        | 75%  |
| 78°C        | 90%  |
| 82°C        | 100% |

## Curva GPU

| Temperatura | Fan  |
| ----------- | ---- |
| 40°C        | 25%  |
| 50°C        | 35%  |
| 60°C        | 50%  |
| 68°C        | 60%  |
| 72°C        | 75%  |
| 78°C        | 90%  |
| 82°C        | 100% |

## Instalação

```bash
chmod +x instalar_nbfc_predator.sh
./instalar_nbfc_predator.sh
```

## Teste

Verificar status:

```bash
sudo nbfc status
```

Reiniciar serviço:

```bash
sudo systemctl restart nbfc_service
```

## Licença

Projeto distribuído sob licença MIT.

