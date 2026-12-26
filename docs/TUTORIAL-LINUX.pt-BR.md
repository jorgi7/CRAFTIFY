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

> [!IMPORTANT]
> **Cavas paradas ou equalizador que não muda nada?** Era um defeito da 0.4.0 com o PipeWire, consertado na **0.4.1**. A janela transparente em placas NVIDIA também. Quando o Craftify mostrar o aviso de versão nova, clique em **Atualizar agora**. Se preferir, feche ele de vez com `~/.local/bin/craftify --quit` e rode o comando acima de novo. O login e os ajustes ficam.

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
2. **Cole a sua chave**: clique em **Abrir a página** (se não abrir, clique em **Copiar** ao lado do endereço e cole no navegador), entre com a sua conta, crie a chave, copie, cole no Craftify e clique em **Salvar**.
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

Instale a versão mais nova. Na 0.4.0, o Craftify não reconhecia a própria música no PipeWire; a 0.4.1 consertou. Feche ele de vez e instale por cima, sem `sudo`:

```sh
~/.local/bin/craftify --quit
```

```sh
curl -fsSL https://github.com/jorgi7/CRAFTIFY/releases/latest/download/Craftify-linux.tar.gz | tar xz -C /tmp && /tmp/craftify --install
```

Depois abra pelo menu de programas. O login e os ajustes ficam.

### Janela transparente ou pela metade (NVIDIA)

É o mesmo conserto: instale a versão mais nova com os dois comandos acima. Na 0.4.0, a janela dava conflito com o WebKitGTK 2.54 em placas NVIDIA.

Se na versão nova a janela ainda ficar em branco ou pela metade, me chame com o nome da sua placa e do seu sistema.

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
