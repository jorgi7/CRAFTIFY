# Craftify no Linux

Versão de teste, para PCs Intel e AMD de 64 bits. É um programa próprio, com a janela dele.

## Antes de começar

- Uma conta Spotify **Premium**.
- O app do Spotify no celular ou em outro computador, na **mesma rede Wi-Fi**. Ele só é usado na primeira vez.
- Um sistema de 2022 para cá (Arch, Ubuntu 22.04, Fedora 36 ou mais novos), com PipeWire ou PulseAudio.
- Não precisa de Chrome.

## 1. Instalar

Se você usava a versão que abria no Chrome, feche ela antes.

### 1. Instale o que ele precisa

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

O `libpulse` (ou `pulseaudio-utils`) faz o equalizador e as cavas funcionarem. O `libayatana-appindicator` é o ícone na bandeja; no GNOME ele também precisa da extensão AppIndicator.

### 2. Instale o Craftify

Sem `sudo`:

```sh
curl -fsSL https://github.com/jorgi7/CRAFTIFY/releases/latest/download/Craftify-linux.tar.gz | tar xz -C /tmp && /tmp/craftify --install
```

### 3. Ligue as cavas e o equalizador

> [!IMPORTANT]
> Na versão 0.4.0, quem usa **PipeWire** (Arch, Fedora e Ubuntu novos) precisa deste passo. Sem ele, a música toca, mas as cavas ficam paradas e o equalizador não muda nada.

```sh
curl -fsSL https://github.com/jorgi7/CRAFTIFY/raw/main/linux/corrigir-som.sh | bash
```

Também sem `sudo`, e não mexe no som do sistema. Se o Craftify já estava aberto, feche ele de vez com `~/.local/bin/craftify --quit`. Se um dia você instalar o Craftify de novo, repita este passo.

Ele aparece no menu de programas como **Craftify**. O `sudo` é só para os pacotes, o Craftify não precisa dele.

## 2. Entrar com a sua conta

O Craftify abre em inglês. Clique em **Português** na tela de entrada.

1. Abra **Usar meu próprio Client ID**.
2. Abra o [painel do Spotify](https://developer.spotify.com/dashboard) e clique em **Create app**.
3. Dê um nome e uma descrição. Em **Redirect URI**, cole `http://127.0.0.1:8750/callback` e clique em **Add**.
4. Se ele perguntar quais APIs vai usar, marque **Web API**. Aceite os termos e salve.
5. Copie o **Client ID**, cole no Craftify e clique em **Entrar com Spotify**.

Se você já usa o Craftify em outro computador, pode usar o mesmo Client ID.

## 3. Ligar o som

O som vem do **Soloist**, um tocador pequeno feito pelo próprio Spotify. O Craftify mostra uma janela para cada passo:

1. **Baixar do Spotify**: são uns 15 MB, direto do Spotify.
2. **Cole a sua chave**: clique em **Abrir a página** (se não abrir, copie `https://developer.spotify.com/dashboard/soloist` no navegador), entre com a sua conta, crie a chave, copie, cole no Craftify e clique em **Salvar**.
3. **Conecte uma vez pelo app do Spotify**: no celular (ou no app do Spotify do próprio computador), toque uma música, abra a lista de aparelhos e escolha **Craftify (nome do seu PC)**. A janela fecha sozinha quando der certo.

Os passos 2 e 3 são só da primeira vez. **Depois disso você não precisa mais do celular**: busca, playlists, fila, próxima e volume, tudo é escolhido no computador.

O Spotify faz cada versão do tocador durar 90 dias; quando vencer, o Craftify avisa e você clica em **Baixar a versão nova**.

> A chave do Soloist e o Client Secret são só seus. Não mande para ninguém, nem em print.

## 4. Fechar e segundo plano

Fechar a janela não para a música. Para voltar, abra o Craftify de novo pelo menu ou pelo ícone da bandeja. Depois de 1 minuto fechado, ele libera a memória da janela.

Para fechar de vez, clique com o botão direito no Craftify no menu de programas e escolha **Sair**, use o ícone da bandeja, ou rode:

```sh
~/.local/bin/craftify --quit
```

## Se der problema

- **Não abre:** rode `~/.local/bin/craftify` no terminal e me mande o que aparecer. Se falar de `libwebkit2gtk-4.1`, falta o primeiro pacote.
- **O Craftify não aparece na lista do Spotify:** confira se os dois estão na mesma rede, desligue a VPN e veja se o firewall não bloqueia a rede local.
- **As cavas não mexem ou o equalizador não liga:** rode `pactl info`. Se der erro, falta o `libpulse`; no PipeWire, falta também o `pipewire-pulse`. Se não der erro, veja [o conserto do equalizador](#equalizador-e-cavas-parados-pipewire).
- **"Craftify couldn't open", porta 8750:** a versão antiga ainda está aberta. Feche ela e abra de novo.
- **A música ficou muda depois de um travamento com o equalizador ligado:** abra o Craftify de novo; ele devolve o som ao caminho normal.
- **A chave não funciona:** em **Configurações** > **Tocador do Spotify**, clique em **Trocar a chave**.

### Equalizador e cavas parados (PipeWire)

Se a música toca, mas o equalizador não muda nada e as cavas ficam paradas, é um defeito da versão 0.4.0: no PipeWire, ela não reconhece a própria música. Este comando conserta, sem `sudo` e sem mexer no som do sistema:

```sh
curl -fsSL https://github.com/jorgi7/CRAFTIFY/raw/main/linux/corrigir-som.sh | bash
```

Depois feche o Craftify de vez e abra pelo menu de programas:

```sh
~/.local/bin/craftify --quit
```

Para desfazer, rode o mesmo comando com `| bash -s desfazer` no final. Se você instalar o Craftify de novo, rode o conserto outra vez. O que ele faz está em [`linux/corrigir-som.sh`](../linux/corrigir-som.sh).

### Janela transparente ou pela metade (NVIDIA)

Se a janela do Craftify fica transparente e só aparece o pedaço por onde o mouse passa, é um conflito com o WebKitGTK 2.54 em placas NVIDIA. Feche o Craftify de vez e abra assim:

```sh
~/.local/bin/craftify --quit
env WEBKIT_DISABLE_DMABUF_RENDERER=0 WEBKIT_DMABUF_RENDERER_FORCE_SHM=1 ~/.local/bin/craftify
```

Se a janela ficou inteira, deixe fixo no menu de programas:

```sh
sed -i '/FORCE_SHM/!{s#^Exec="#Exec=env "#;s#^Exec=env #Exec=env WEBKIT_DISABLE_DMABUF_RENDERER=0 WEBKIT_DMABUF_RENDERER_FORCE_SHM=1 #}' ~/.local/share/applications/craftify.desktop
```

Se você instalar o Craftify de novo, pode ser preciso repetir o último comando.

## Desinstalar

Para tirar o Craftify e **guardar** o login e os ajustes:

```sh
curl -fsSL https://github.com/jorgi7/CRAFTIFY/raw/main/linux/desinstalar.sh | bash
```

Para tirar **tudo**, com login, chave e ajustes:

```sh
curl -fsSL https://github.com/jorgi7/CRAFTIFY/raw/main/linux/desinstalar.sh | bash -s tudo
```

Suas músicas e seus mixes ficam. Os pacotes do primeiro passo também ficam, porque outros programas podem usar os mesmos.

## O que tem dentro

Tudo que tem no Windows:

- **Equalizador**, em **Configurações**: predefinições, modo Pro, efeitos e um ajuste para cada fone ou caixa.
- **Mesa de DJ completa**: o deck do Spotify e a aba **Meus arquivos**, com dois decks, mixagem e gravação das suas músicas.
- **Mini player**, **modo desempenho** (só uma barrinha na tela), letra animada e temas.
- **Atalhos em qualquer lugar**, que dá para trocar em **Configurações** (alguns ambientes já usam `Ctrl Alt` com as setas):

| Atalho | O que faz |
| --- | --- |
| `Ctrl Alt B` | Busca rápida |
| `Ctrl Alt P` | Tocar ou pausar |
| `Ctrl Alt →` e `Ctrl Alt ←` | Próxima e anterior |
| `Ctrl Alt ↑` e `Ctrl Alt ↓` | Volume |
| `Ctrl Alt L` | Curtir |
| `Ctrl Alt J` | Mini player |

No **Wayland**, o sistema não deixa um programa criar atalhos globais, nem escolher o lugar da janela ou ficar sempre por cima. Para os atalhos, crie um atalho personalizado nos ajustes de teclado do seu sistema com um destes comandos:

```sh
sh -c "~/.local/bin/craftify --key toggle"
```

Troque `toggle` por `next`, `prev`, `up`, `down`, `like`, `mini` ou `quick` (busca rápida). O modo leve automático em tela cheia também só existe no X11.

Para a mesa abrir arquivos `wma` e `opus`, instale o `ffmpeg`. Os outros formatos já funcionam sem ele.

## O que testar e me contar

- [ ] Abriu e entrou na conta
- [ ] O som saiu
- [ ] As cavas dançam com a música
- [ ] Equalizador: ligou, o som mudou e não ficou picotando nem dobrado
- [ ] Trocou de fone ou caixa com o equalizador ligado e o som foi junto
- [ ] Mesa de DJ: abriu as suas músicas, mixou e gravou
- [ ] Atalhos, busca rápida, mini player e modo desempenho
- [ ] Fechou no X, a música continuou e passou para a próxima sozinha
- [ ] Depois de uns 2 minutos fechado, abriu de novo mostrando a música certa
- [ ] Animações lisas ou travando
- [ ] Memória no `htop` ou no monitor do sistema, com a janela aberta e fechada (some os processos `craftify`, `WebKit` e `soloist`)

O Craftify inteiro está em beta. Se algo der errado, me chama no Discord, **@8ga6**, com um print da tela, mas **sem a chave aparecendo**.
