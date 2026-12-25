# CRAFTIFY

Um player leve do Spotify feito em Rust, para Windows, Mac e Linux.

> ⚠️ **Só funciona com Spotify Premium.** ⚠️

> 🧪 **O Craftify inteiro ainda está em beta, em todos os sistemas.** Achou um erro? Me chama no Discord: **@8ga6**

<h3 align="center">Escolha o seu sistema operacional</h3>
<p align="center">
<a href="https://github.com/jorgi7/CRAFTIFY/releases/latest/download/CRAFTIFY.zip"><img src="docs/os/windows.svg" width="200" alt="Baixar para Windows"></a>
<a href="#mac"><img src="docs/os/mac.svg" width="200" alt="Instalar no Mac"></a>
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

- Windows 11, um Mac (chip Apple ou Intel) ou um PC com Linux de 64 bits
- Spotify **Premium**
- Um Client ID gratuito do [painel de desenvolvedor do Spotify](https://developer.spotify.com/dashboard)

## Como instalar

### Windows

1. Baixe o `CRAFTIFY.zip` da [versão mais recente](https://github.com/jorgi7/CRAFTIFY/releases/latest).
2. Tire o `Craftify.exe` do zip e coloque em uma pasta sua.
3. Abra. O Windows pode avisar que o editor é desconhecido, porque o programa não tem assinatura paga. Se você baixou desta página, clique em **Mais informações** e depois em **Executar assim mesmo**.

### Mac

Existem duas versões. Para saber o seu chip, clique no menu  > **Sobre Este Mac**.

| O seu Mac | O que baixar |
| --- | --- |
| **Chip Apple** (M1, M2, M3, M4, M5) | [`Craftify-mac.zip`](https://github.com/jorgi7/CRAFTIFY/releases/download/v0.4.0-beta.1/Craftify-mac.zip) |
| **Intel** | [`Craftify-mac-intel.tar.gz`](https://github.com/jorgi7/CRAFTIFY/releases/download/v0.4.0-beta.1/Craftify-mac-intel.tar.gz) |

**Chip Apple** (macOS 13 ou mais novo)

1. Abra o `Craftify-mac.zip` e arraste o **Craftify** para **Aplicativos**.
2. Siga o [tutorial do Mac](docs/TUTORIAL-MAC.pt-BR.md) ou o [vídeo de 1 minuto](https://github.com/jorgi7/CRAFTIFY/releases/download/v0.4.0-beta.1/tutorial-mac.mp4). Ele mostra o aviso de segurança do Mac e como ligar o som.

**Intel** (macOS 11 ou mais novo)

O tocador do Spotify que a versão nova usa só existe para chip Apple. Por isso, no Intel o Craftify é a versão 0.3.0, que abre em uma janela do [Google Chrome](https://www.google.com/chrome/). Ela tem busca, playlists, letra, temas e o deck do Spotify, mas não tem equalizador, mesa com os seus arquivos, mini player nem atalhos globais. Com o Chrome instalado, abra o **Terminal** e cole:

```sh
curl -fsSL https://github.com/jorgi7/CRAFTIFY/releases/download/v0.4.0-beta.1/Craftify-mac-intel.tar.gz | tar xz -C /Applications && open /Applications/Craftify.app
```

O vídeo e o tutorial do Mac são da versão para chip Apple. No Intel, siga só a parte de [como entrar](#como-entrar).

### Linux

Para PCs Intel e AMD de 64 bits. Instale os pacotes que ele usa. No Arch:

```sh
sudo pacman -Syu --needed webkit2gtk-4.1 libpulse libayatana-appindicator
```

No Ubuntu ou Debian:

```sh
sudo apt install libwebkit2gtk-4.1-0 pulseaudio-utils libayatana-appindicator3-1
```

Depois, o Craftify, sem `sudo`:

```sh
curl -fsSL https://github.com/jorgi7/CRAFTIFY/releases/download/v0.4.0-beta.1/Craftify-linux.tar.gz | tar xz -C /tmp && /tmp/craftify --install
```

Ele aparece no menu de programas. O resto está no [tutorial do Linux](docs/TUTORIAL-LINUX.pt-BR.md) e no [vídeo de 1 minuto](https://github.com/jorgi7/CRAFTIFY/releases/download/v0.4.0-beta.1/tutorial-linux.mp4).

### O que muda no Mac com chip Apple e no Linux

É o mesmo Craftify, em um programa próprio, sem Chrome: equalizador, mesa de DJ completa, mini player, busca rápida, atalhos e modo desempenho. Duas coisas são diferentes:

- O som sai do **Soloist**, um tocador do próprio Spotify que o Craftify baixa para você. Na primeira vez, você cria uma chave gratuita e conecta pelo app do Spotify. Depois, tudo é escolhido no computador.
- No Linux com **Wayland**, os atalhos globais são criados nos ajustes do sistema, e o sistema decide onde as janelas ficam.

Os números de memória acima são do Windows.

## Atualizações

Quando sai uma versão nova, o Craftify mostra um aviso com o que mudou. Clique em **Atualizar agora**: ele baixa a versão nova, confere a assinatura e abre de novo sozinho. A versão 0.1.0 ainda não tem isso, então baixe a 0.2.0 na mão uma vez.

Para procurar atualizações, o Craftify consulta esta página do GitHub ao abrir e a cada 6 horas.

## Como entrar

1. Abra o painel acima e crie um app.
2. Na tela de entrada do CRAFTIFY, clique em **Português**, abra **Usar meu próprio Client ID** e siga os passos. Ela mostra o endereço exato para colar no seu app do Spotify.
3. Copie o **Client ID**, cole no CRAFTIFY e entre pela página do próprio Spotify.

Este vídeo mostra cada passo (50 segundos, com som):

https://github.com/user-attachments/assets/04dd3761-0586-498c-90fe-41ff104f127d

Se o vídeo não abrir aqui, como no aplicativo do GitHub, [baixe por este link](https://github.com/jorgi7/CRAFTIFY/releases/latest/download/como-entrar.mp4).

Nunca passe o seu **Client Secret** para ninguém. O CRAFTIFY não pede esse código, e a sua senha só é digitada na página do Spotify.

## Bom saber

- O programa abre em inglês. Para usar em português, clique em **Português** na tela de entrada ou vá em **Settings** > **Language / Idioma**.
- O código não está publicado aqui, só o programa pronto.
- O motor é em Rust, com [Tauri](https://tauri.app). A interface é HTML, CSS e JavaScript puros.

## Aviso

Projeto pessoal, sem ligação com o Spotify e sem apoio dele. Spotify é uma marca da Spotify AB.
