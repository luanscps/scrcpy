# 📱 scrcpy — Câmera Android no PC via Wi-Fi

Guia completo para transmitir a câmera do seu Android (Samsung Galaxy Note 10+) para o PC usando o **Scrcpy**, de forma **gratuita**, via **Wi-Fi**, com suporte a alta resolução e até 60fps.

---

## ⚠️ Requisitos

- Android **12 ou superior** (necessário para o recurso de câmera do Scrcpy)
- PC com Windows 64-bit
- Celular e PC na **mesma rede Wi-Fi** (preferencialmente 5GHz)
- Samsung Galaxy Note 10+: use a **câmera traseira principal** para melhor compatibilidade com Camera2 API

---

## 📥 Passo 1 — Instalar o Scrcpy no PC

1. Acesse: https://github.com/Genymobile/scrcpy/releases
2. Baixe o arquivo `scrcpy-win64-vX.X.zip`
3. Extraia em um local fácil, ex: `C:\scrcpy`
4. Adicione ao **PATH** do Windows:
   - Pesquise **"Variáveis de Ambiente"** no menu iniciar
   - Vá em **Variáveis do sistema → Path → Editar → Novo**
   - Cole `C:\scrcpy` e clique em OK

---

## 🔧 Passo 2 — Ativar Depuração USB no Celular

1. Vá em **Configurações → Sobre o telefone → Informações do software**
2. Toque **7 vezes** em **"Número da versão"** para ativar as opções do desenvolvedor
3. Vá em **Configurações → Opções do desenvolvedor**
4. Ative **"Depuração USB"**

---

## 🔌 Passo 3 — Conexão Inicial por USB (obrigatória uma vez)

Conecte o cabo USB e abra o **Prompt de Comando (CMD)**:

```bash
adb devices
```

Aceite o aviso de depuração no celular. Depois ative o modo TCP/IP:

```bash
adb tcpip 5555
```

---

## 📡 Passo 4 — Conectar via Wi-Fi

1. Descubra o IP do celular: **Configurações → Gerenciamento geral → Status → Endereço IP**
2. **Desconecte o cabo USB**
3. No CMD:

```bash
adb connect 192.168.1.XXX:5555
```

> Substitua `192.168.1.XXX` pelo IP real do seu celular.

4. Confirme:

```bash
adb devices
```

O IP deve aparecer como `device`.

---

## 🎥 Passo 5 — Comandos da Câmera

### Listar câmeras disponíveis
```bash
scrcpy --list-cameras
```

### Listar resoluções suportadas
```bash
scrcpy --video-source=camera --camera-facing=back --list-camera-sizes
```

### Câmera traseira — Alta qualidade
```bash
scrcpy --video-source=camera --camera-facing=back --camera-ar=16:9 --video-bit-rate=16M --max-fps=60
```

### Câmera frontal
```bash
scrcpy --video-source=camera --camera-facing=front --camera-ar=16:9 --video-bit-rate=8M --max-fps=60
```

### Forçar resolução 1080p
```bash
scrcpy --video-source=camera --camera-facing=back -m1920 --video-bit-rate=16M --max-fps=60
```

> 💡 **Dica:** Se houver instabilidade no Wi-Fi, reduza para `--video-bit-rate=8M`.

---

## 🎬 Passo 6 — Usar como Webcam no OBS Studio

1. Com o Scrcpy aberto exibindo a câmera, abra o OBS
2. Em **Fontes**, clique em `+` → **Captura de Janela**
3. Selecione a janela do Scrcpy
4. Ajuste o tamanho conforme necessário

---

## 🔄 Voltar ao modo USB

```bash
adb usb
```

---

## 📋 Compatibilidade — Samsung Galaxy Note 10+

| Câmera | Camera2 API | Funciona no Scrcpy |
|---|---|---|
| Traseira principal | ✅ Completo | ✅ Sim |
| Ultra-wide | ⚠️ Parcial | ⚠️ Pode falhar |
| Teleobjetiva | ⚠️ Parcial | ⚠️ Pode falhar |
| Frontal | ✅ Completo | ✅ Sim |

---

## 🔗 Referências

- [Scrcpy oficial](https://github.com/Genymobile/scrcpy)
- [Documentação de câmera do Scrcpy](https://github.com/Genymobile/scrcpy/blob/master/doc/camera.md)
