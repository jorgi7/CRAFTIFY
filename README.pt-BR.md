# CRAFTIFY

Um player leve do Spotify feito em Rust, para Windows, Mac e Linux.

> ⚠️ **Só funciona com Spotify Premium.** ⚠️

> 🧪 **O Craftify inteiro ainda está em beta, em todos os sistemas.** Achou um erro? Me chama no Discord: **@8ga6**

<h3 align="center">Escolha o seu sistema operacional</h3>
<p align="center">
<a href="https://github.com/jorgi7/CRAFTIFY/releases/latest/download/CRAFTIFY.zip"><img src="docs/os/windows.svg" width="200" alt="Baixar para Windows"></a>
<a href="#macos-com-chip-apple"><img src="docs/os/mac.svg" width="200" alt="Instalar no Mac"></a>
<a href="#linux"><img src="docs/os/linux.svg" width="200" alt="Instalar no Linux"></a>
</p>

[Read in English](README.md)

![Tela inicial](docs/home.png)

## O que ele faz

- **Toca o seu Spotify:** busca, playlists, curtidas, fila e troca de aparelho.
- **Letra sincronizada:** acompanha a música e acende enquanto ela toca. As letras vêm do [LRCLIB](https://lrclib.net).
- **Equalizador por aparelho:** um ajuste para o fone, outro para a caixa. Ele troca sozinho.
- **Busca rápida:** aperte `Ctrl` `Alt` `B` em qualquer programa, digite, dê `Enter` e a música toca.
- **Ferramentas de playlist:** busque dentro da playlist, ordene, arraste músicas e ache as repetidas.
- **Mesa de DJ:** dois discos para mixar e gravar os arquivos de música do seu PC.
- **Modo desempenho:** fecha a janela principal e deixa só uma barrinha, com a música tocando. No teste de demonstração, caiu para cerca de 11 MB de RAM em uso.
- **Mini player:** uma janelinha que fica por cima das outras.
- **13 temas:** ou monte o seu, com as suas cores e a sua foto.

| Letra sincronizada | Temas |
| --- | --- |
| ![Letra sincronizada](docs/lyrics.png) | ![Temas](docs/themes.png) |

![Mesa de DJ com dois discos](docs/dj.png)

As imagens usam músicas e artistas inventados.

## Leve na RAM

Feito para quem ouve música enquanto joga. Ligue o modo desempenho e o CRAFTIFY devolve quase toda a memória para o seu jogo.

| | RAM em uso |
| --- | --- |
| Janela principal aberta | cerca de 290 MB |
| Modo desempenho, logo depois de ligar | 40 a 60 MB |
| Modo desempenho, depois de 35 segundos | **cerca de 11 MB** |

Medido no Windows 11, no modo demonstração, somando todos os processos do programa. "Em uso" é a memória física ocupada naquele momento. O Windows ainda guarda cerca de 400 MB reservados para ele, que podem ir para o arquivo de paginação. A demonstração não toca músicas de verdade, então no dia a dia o uso deve ser um pouco maior.

Também há um modo jogo: com um jogo em tela cheia na frente, as animações param e o uso de CPU cai para cerca de 1%.

## O que você precisa

- Windows 11, um Mac (chip Apple ou Intel) ou um PC com Linux de 64 bits. No Windows 10 deve abrir, mas ninguém testou ainda, e o equalizador e as barrinhas podem não funcionar
- Spotify **Premium**
- Um Client ID gratuito do [painel de desenvolvedor do Spotify](https://developer.spotify.com/dashboard)

## Como instalar

Escolha o seu sistema. Cada um tem o download, o passo a passo e o vídeo.

| Sistema | Baixar | Passo a passo e vídeo |
| --- | --- | --- |
| **Windows 11** (Windows 10: não testado) | [`CRAFTIFY.zip`](https://github.com/jorgi7/CRAFTIFY/releases/latest/download/CRAFTIFY.zip) | [Ver](#windows) |
| **macOS, chip Apple** (M1 a M5) | [`Craftify-mac.zip`](https://github.com/jorgi7/CRAFTIFY/releases/latest/download/Craftify-mac.zip) | [Ver](#macos-com-chip-apple) |
| **macOS, Intel** | [`Craftify-mac-intel.tar.gz`](https://github.com/jorgi7/CRAFTIFY/releases/latest/download/Craftify-mac-intel.tar.gz) | [Ver](#macos-com-intel) |
| **Linux**, 64 bits | [`Craftify-linux.tar.gz`](https://github.com/jorgi7/CRAFTIFY/releases/latest/download/Craftify-linux.tar.gz) | [Ver](#linux) |

Não sabe qual é o chip do seu Mac? Clique na maçã, no canto da tela, e em **Sobre Este Mac**.

---

### Windows

1. Baixe o [`CRAFTIFY.zip`](https://github.com/jorgi7/CRAFTIFY/releases/latest/download/CRAFTIFY.zip).
2. Tire o `Craftify.exe` do zip e coloque em uma pasta sua.
3. Abra. O Windows pode avisar que o editor é desconhecido, porque o programa não tem assinatura paga. Se você baixou desta página, clique em **Mais informações** e depois em **Executar assim mesmo**.
4. Entre com o seu Spotify, como no vídeo ou em [Como entrar](#como-entrar).

**🎬 Vídeo do Windows: como entrar** (50 segundos, com som)

https://github.com/user-attachments/assets/c438e876-04fb-41e8-8ce0-633f99724226

O vídeo não abriu? [Baixe aqui](https://github.com/jorgi7/CRAFTIFY/releases/latest/download/como-entrar.mp4).

---

### macOS com chip Apple

Para M1, M2, M3, M4 e M5, com macOS 13 ou mais novo.

1. Baixe e abra o [`Craftify-mac.zip`](https://github.com/jorgi7/CRAFTIFY/releases/latest/download/Craftify-mac.zip).
2. Arraste o **Craftify** para **Aplicativos** e abra.
3. Siga o vídeo ou o [tutorial escrito](docs/TUTORIAL-MAC.pt-BR.md). Eles mostram o aviso de segurança do Mac e como ligar o som.

**🎬 Vídeo do Mac: da instalação à primeira música** (1 minuto, com som)

https://github.com/user-attachments/assets/0c666d0c-097d-4dc6-baec-38f2167b8076

O vídeo não abriu? [Baixe aqui](https://github.com/jorgi7/CRAFTIFY/releases/latest/download/tutorial-mac.mp4).

---

### macOS com Intel

Para macOS 11 ou mais novo. O tocador do Spotify que a versão nova usa só existe para chip Apple, então aqui o Craftify é a 0.3.0, que abre em uma janela do [Google Chrome](https://www.google.com/chrome/). Ela tem busca, playlists, letra, temas e o deck do Spotify, mas não tem equalizador, mesa com os seus arquivos, mini player nem atalhos globais.

1. Instale o [Google Chrome](https://www.google.com/chrome/).
2. Abra o **Terminal** e cole:

```sh
curl -fsSL https://github.com/jorgi7/CRAFTIFY/releases/latest/download/Craftify-mac-intel.tar.gz | tar xz -C /Applications && open /Applications/Craftify.app
```

3. Entre com o seu Spotify, como em [Como entrar](#como-entrar). O [vídeo do Windows](#windows) serve para você: a tela de entrada é a mesma.

---

### Linux

Para PCs Intel e AMD de 64 bits.

#### 1. Instale o que ele precisa

No **Arch**:

```sh
sudo pacman -S --needed webkit2gtk-4.1 libpulse libayatana-appindicator
```

> [!WARNING]
> **No Arch, não use `pacman -Syu` só para instalar o Craftify.** Ele atualiza o sistema inteiro. Um PC ficou com as letras da barra trocadas e, depois de reiniciar, com a tela preta, porque o Hyprland 0.57 parou de ler o `hyprland.conf`. O comando daqui instala **só o que falta**. Se o `pacman` mostrar uma lista enorme, responda `n`.
>
> Se der erro 404, a sua lista de pacotes está velha: atualize o sistema outro dia, com calma e com uma cópia das suas configurações, e depois volte aqui. Não use `pacman -Sy` com nome de pacote, porque isso mistura versões.

No **Ubuntu** ou **Debian**:

```sh
sudo apt install libwebkit2gtk-4.1-0 pulseaudio-utils libayatana-appindicator3-1
```

#### 2. Instale o Craftify

Sem `sudo`:

```sh
curl -fsSL https://github.com/jorgi7/CRAFTIFY/releases/latest/download/Craftify-linux.tar.gz | tar xz -C /tmp && /tmp/craftify --install
```

> [!IMPORTANT]
> **Cavas paradas ou equalizador que não muda nada?** Era um defeito da 0.4.0 com o PipeWire, consertado na **0.4.1**. A janela transparente em placas NVIDIA também. Quando o Craftify mostrar o aviso de versão nova, clique em **Atualizar agora**. Se preferir, feche ele de vez com `~/.local/bin/craftify --quit` e rode o comando acima de novo. O login e os ajustes ficam.

#### 3. Abra e entre

Abra o **Craftify** pelo menu de programas e siga o vídeo ou o [tutorial escrito](docs/TUTORIAL-LINUX.pt-BR.md).

> **Tem placa NVIDIA e a janela ficou transparente ou pela metade?** [Veja o conserto](docs/TUTORIAL-LINUX.pt-BR.md#janela-transparente-ou-pela-metade-nvidia).

**🎬 Vídeo do Linux: da instalação à primeira música** (1 minuto, com som)

https://github.com/user-attachments/assets/83693ec0-b90e-4854-a110-2ce37f90be61

O vídeo não abriu? [Baixe aqui](https://github.com/jorgi7/CRAFTIFY/releases/latest/download/tutorial-linux.mp4).

---

### O que muda no Mac com chip Apple e no Linux

É o mesmo Craftify, em um programa próprio, sem Chrome: equalizador, mesa de DJ completa, mini player, busca rápida, atalhos e modo desempenho. Duas coisas são diferentes:

- O som sai do **Soloist**, um tocador do próprio Spotify que o Craftify baixa para você. Na primeira vez, você cria uma chave gratuita e conecta pelo app do Spotify. Depois, tudo é escolhido no computador.
- No Linux com **Wayland**, os atalhos globais são criados nos ajustes do sistema, e o sistema decide onde as janelas ficam.

Os números de memória acima são do Windows.

## Atualizações

Quando sai uma versão nova, o Craftify mostra um aviso com o que mudou. Clique em **Atualizar agora**: ele baixa a versão nova, confere a assinatura e abre de novo sozinho.

Vale para o Windows, o Linux e o Mac com chip Apple. No Mac, o sistema pode pedir de novo a permissão de som depois de atualizar. O Mac com Intel continua na 0.3.0 e não recebe o aviso, e quem tem a 0.1.0 do Windows precisa baixar a versão nova na mão uma vez.

Para procurar atualizações, o Craftify consulta esta página do GitHub ao abrir e a cada 6 horas.

## Como entrar

1. Abra o painel acima e crie um app.
2. Na tela de entrada do CRAFTIFY, clique em **Português**, abra **Usar meu próprio Client ID** e siga os passos. Ela mostra o endereço exato para colar no seu app do Spotify.
3. Copie o **Client ID**, cole no CRAFTIFY e entre pela página do próprio Spotify.

O [vídeo do Windows](#windows) mostra cada um destes passos.

Nunca passe o seu **Client Secret** para ninguém. O CRAFTIFY não pede esse código, e a sua senha só é digitada na página do Spotify.

## Como desinstalar

Em todos os sistemas, suas músicas e seus mixes da mesa de DJ ficam, e você escolhe se guarda o login e os ajustes.

<details>
<summary><b>Windows</b></summary>

1. Baixe o [`Desinstalar-Craftify.exe`](https://github.com/jorgi7/CRAFTIFY/raw/main/windows/Desinstalar-Craftify.exe) e abra.
2. Confira o que vai sair, escolha se quer apagar o login e os ajustes, e clique em **Desinstalar**.

O Windows pode dar o mesmo aviso de editor desconhecido da instalação.

</details>

<details>
<summary><b>macOS</b> (chip Apple e Intel)</summary>

Abra o **Terminal** e cole. Para **guardar** o login e os ajustes:

```sh
curl -fsSL https://github.com/jorgi7/CRAFTIFY/raw/main/mac/desinstalar.sh | bash
```

Para tirar **tudo**, com login, chave e ajustes:

```sh
curl -fsSL https://github.com/jorgi7/CRAFTIFY/raw/main/mac/desinstalar.sh | bash -s tudo
```

</details>

<details>
<summary><b>Linux</b></summary>

Abra o terminal e cole. Para **guardar** o login e os ajustes:

```sh
curl -fsSL https://github.com/jorgi7/CRAFTIFY/raw/main/linux/desinstalar.sh | bash
```

Para tirar **tudo**, com login, chave e ajustes:

```sh
curl -fsSL https://github.com/jorgi7/CRAFTIFY/raw/main/linux/desinstalar.sh | bash -s tudo
```

Os pacotes do sistema ficam, porque outros programas podem usar os mesmos.

</details>

## Bom saber

- O programa abre em inglês. Para usar em português, clique em **Português** na tela de entrada ou vá em **Settings** > **Language / Idioma**.
- O código não está publicado aqui, só o programa pronto.
- O motor é em Rust, com [Tauri](https://tauri.app). A interface é HTML, CSS e JavaScript puros.

## Aviso

Projeto pessoal, sem ligação com o Spotify e sem apoio dele. Spotify é uma marca da Spotify AB.
