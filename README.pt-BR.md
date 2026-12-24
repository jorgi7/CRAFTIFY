# CRAFTIFY

Um player leve do Spotify para Windows, feito em Rust.

> ⚠️ **Só funciona com Spotify Premium.** ⚠️

**[Baixar para Windows](https://github.com/jorgi7/CRAFTIFY/releases/latest)** · [Read in English](README.md)

![Tela inicial](docs/home.png)

## O que ele faz

- **Toca o seu Spotify:** busca, playlists, curtidas, fila e troca de aparelho.
- **Letra sincronizada:** acompanha a música e acende enquanto ela toca. As letras vêm do [LRCLIB](https://lrclib.net).
- **Equalizador por aparelho:** um ajuste para o fone, outro para a caixa. Ele troca sozinho.
- **Busca rápida:** aperte `Ctrl` `Alt` `B` em qualquer programa, digite, dê `Enter` e a música toca.
- **Ferramentas de playlist:** busque dentro da playlist, ordene, arraste músicas e ache as repetidas.
- **Mesa de DJ:** dois discos para mixar e gravar os arquivos de música do seu PC.
- **Mini player e modo desempenho:** o modo desempenho fecha a janela principal e deixa só uma barrinha, para liberar memória enquanto você joga.
- **13 temas:** ou monte o seu, com as suas cores e a sua foto.

| Letra sincronizada | Temas |
| --- | --- |
| ![Letra sincronizada](docs/lyrics.png) | ![Temas](docs/themes.png) |

![Mesa de DJ com dois discos](docs/dj.png)

As imagens usam músicas e artistas inventados.

## O que você precisa

- Windows 11 (a única versão testada até agora)
- Spotify **Premium**
- Um Client ID gratuito do [painel de desenvolvedor do Spotify](https://developer.spotify.com/dashboard)

## Como instalar

1. Baixe o `CRAFTIFY.zip` da [versão mais recente](https://github.com/jorgi7/CRAFTIFY/releases/latest).
2. Tire o `Vitrola.exe` do zip e coloque em uma pasta sua.
3. Abra. O Windows pode avisar que o editor é desconhecido, porque o programa não tem assinatura paga. Se você baixou desta página, clique em **Mais informações** e depois em **Executar assim mesmo**.

## Como entrar

1. Abra o painel acima e crie um app.
2. Na tela de entrada do CRAFTIFY, abra **Usar meu próprio Client ID** e siga os passos. Ela mostra o endereço exato para colar no seu app do Spotify.
3. Copie o **Client ID**, cole no CRAFTIFY e entre pela página do próprio Spotify.

Também há um [vídeo curto](https://github.com/jorgi7/CRAFTIFY/releases/latest) com cada passo, o `como-entrar.mp4`.

Nunca passe o seu **Client Secret** para ninguém. O CRAFTIFY não pede esse código, e a sua senha só é digitada na página do Spotify.

## Bom saber

- O código não está publicado aqui, só o programa pronto.
- A janela do programa ainda mostra o primeiro nome dele, **Vitrola**.
- O motor é em Rust, com [Tauri](https://tauri.app). A interface é HTML, CSS e JavaScript puros.

## Aviso

Projeto pessoal, sem ligação com o Spotify e sem apoio dele. Spotify é uma marca da Spotify AB.
