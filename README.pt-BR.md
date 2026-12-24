# CRAFTIFY

Um player leve do Spotify feito em Rust, para Windows, Mac e Linux.

> ⚠️ **Só funciona com Spotify Premium.** ⚠️

<h3 align="center">Escolha o seu sistema operacional</h3>
<p align="center">
<a href="https://github.com/jorgi7/CRAFTIFY/releases/latest/download/CRAFTIFY.zip"><picture><source media="(prefers-color-scheme: dark)" srcset="docs/os/windows-dark.svg"><img src="docs/os/windows-light.svg" width="200" alt="Baixar para Windows"></picture></a>
<a href="#mac"><picture><source media="(prefers-color-scheme: dark)" srcset="docs/os/mac-dark.svg"><img src="docs/os/mac-light.svg" width="200" alt="Instalar no Mac"></picture></a>
<a href="#linux"><picture><source media="(prefers-color-scheme: dark)" srcset="docs/os/linux-dark.svg"><img src="docs/os/linux-light.svg" width="200" alt="Instalar no Linux"></picture></a>
</p>

Mac e Linux estão em beta. · [Read in English](README.md)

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

- Windows 11, ou um Mac ou PC com Linux e o Google Chrome (beta)
- Spotify **Premium**
- Um Client ID gratuito do [painel de desenvolvedor do Spotify](https://developer.spotify.com/dashboard)

## Como instalar

### Windows

1. Baixe o `CRAFTIFY.zip` da [versão mais recente](https://github.com/jorgi7/CRAFTIFY/releases/latest).
2. Tire o `Craftify.exe` do zip e coloque em uma pasta sua.
3. Abra. O Windows pode avisar que o editor é desconhecido, porque o programa não tem assinatura paga. Se você baixou desta página, clique em **Mais informações** e depois em **Executar assim mesmo**.

### Mac

Beta. Precisa do macOS 11 ou mais novo e do [Google Chrome](https://www.google.com/chrome/). Abra o **Terminal** e cole:

```sh
curl -fsSL https://github.com/jorgi7/CRAFTIFY/releases/latest/download/Craftify-mac.tar.gz | tar xz -C /Applications && open /Applications/Craftify.app
```

Ele vai para a pasta Aplicativos. O programa não tem a assinatura paga da Apple, então uma cópia baixada pelo navegador pode ser bloqueada. O comando acima evita isso.

### Linux

Beta, para PCs Intel e AMD de 64 bits. Precisa do `curl` e do Google Chrome (no Arch é o `google-chrome`, no AUR). Cole no terminal:

```sh
curl -fsSL https://github.com/jorgi7/CRAFTIFY/releases/latest/download/Craftify-linux.tar.gz | tar xz -C /tmp && /tmp/craftify --install
```

Ele aparece no menu de programas. Não precisa de root.

### O que muda no Mac e no Linux

O Craftify abre em uma janela própria do Chrome, com perfil separado, porque o som protegido do Spotify não toca nas outras opções. Tem busca, playlists, letra, temas e o deck do Spotify. O equalizador, o modo desempenho, o mini player, os atalhos globais e a mixagem dos seus arquivos só existem no Windows por enquanto. Os números de memória acima são do Windows.

## Atualizações

Quando sai uma versão nova, o Craftify mostra um aviso com o que mudou. Clique em **Atualizar agora**: ele baixa a versão nova, confere a assinatura e abre de novo sozinho. A versão 0.1.0 ainda não tem isso, então baixe a 0.2.0 na mão uma vez.

Para procurar atualizações, o Craftify consulta esta página do GitHub ao abrir e a cada 6 horas.

## Como entrar

1. Abra o painel acima e crie um app.
2. Na tela de entrada do CRAFTIFY, clique em **Português**, abra **Usar meu próprio Client ID** e siga os passos. Ela mostra o endereço exato para colar no seu app do Spotify.
3. Copie o **Client ID**, cole no CRAFTIFY e entre pela página do próprio Spotify.

Este vídeo mostra cada passo (50 segundos, com som):

https://github.com/user-attachments/assets/04dd3761-0586-498c-90fe-41ff104f127d

Nunca passe o seu **Client Secret** para ninguém. O CRAFTIFY não pede esse código, e a sua senha só é digitada na página do Spotify.

## Bom saber

- O programa abre em inglês. Para usar em português, clique em **Português** na tela de entrada ou vá em **Settings** > **Language / Idioma**.
- O código não está publicado aqui, só o programa pronto.
- O motor é em Rust, com [Tauri](https://tauri.app). A interface é HTML, CSS e JavaScript puros.

## Aviso

Projeto pessoal, sem ligação com o Spotify e sem apoio dele. Spotify é uma marca da Spotify AB.
