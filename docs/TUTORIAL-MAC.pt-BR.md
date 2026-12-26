# Craftify no Mac

Versão de teste, para Macs com chip Apple (M1 até M5). É um programa próprio, com a janela dele. Se o seu Mac é **Intel**, use a [outra versão](https://github.com/jorgi7/CRAFTIFY/blob/main/README.pt-BR.md#macos-com-intel).

## Antes de começar

- Uma conta Spotify **Premium**.
- O app do Spotify no celular ou em outro computador, na **mesma rede Wi-Fi**. Ele só é usado na primeira vez.
- macOS 13 ou mais novo. O equalizador e as cavas precisam do macOS 14.2 ou mais novo.
- Não precisa de Chrome.

## 1. Instalar

1. Se você usava a versão que abria no Chrome, feche ela antes.
2. Abra o `Craftify-mac.zip` com dois cliques e arraste o **Craftify** para a pasta **Aplicativos**.
3. Abra o Craftify. O Mac vai avisar que não conseguiu verificar o programa, porque ele não tem a assinatura paga da Apple. Feche o aviso, sem mandar para o Lixo.
4. Vá em **Ajustes do Sistema** > **Privacidade e Segurança**, desça até a parte de segurança e clique em **Abrir Mesmo Assim**. O Mac pede a sua senha ou o Touch ID. Só faça isso se o arquivo veio de quem você confia.

Isso é só na primeira vez.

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
2. **Cole a sua chave**: clique em **Abrir a página**, entre com a sua conta, crie a chave, copie, cole no Craftify e clique em **Salvar**.
3. **Conecte uma vez pelo app do Spotify**: no celular (ou no app do Spotify do próprio computador), toque uma música, abra a lista de aparelhos e escolha **Craftify (Mac)**. A janela fecha sozinha quando der certo.

Os passos 2 e 3 são só da primeira vez. **Depois disso você não precisa mais do celular**: busca, playlists, fila, próxima e volume, tudo é escolhido no computador.

O Spotify faz cada versão do tocador durar 90 dias; quando vencer, o Craftify avisa e você clica em **Baixar a versão nova**.

> A chave do Soloist e o Client Secret são só seus. Não mande para ninguém, nem em print.

## 4. Fechar e segundo plano

Fechar a janela não para a música. Para voltar, clique no Craftify no Dock ou no ícone dele na barra de cima. Depois de 1 minuto fechado, ele libera a memória da janela.

Para fechar de vez, clique no ícone da barra de cima e escolha **Sair**.

## Permissões que o Mac pede

- **Rede local**: para o app do Spotify achar o Craftify no passo 3. Permita.
- **Gravação de áudio do sistema**: para o equalizador e as cavas. O Craftify só escuta a própria música e não grava nada. Se você negar, a música toca igual, só sem os dois.

## Se der problema

- **O Craftify não aparece na lista do Spotify:** confira se os dois estão na mesma rede, desligue a VPN e veja em **Ajustes do Sistema** > **Privacidade e Segurança** > **Rede Local** se o Craftify está ligado.
- **As cavas não mexem ou o equalizador desliga sozinho:** em **Privacidade e Segurança**, procure a parte de gravação de tela e áudio do sistema e ligue o Craftify. Depois feche de vez e abra.
- **"Craftify couldn't open", porta 8750:** a versão antiga ainda está aberta. Feche ela e abra de novo.
- **A chave não funciona:** em **Configurações** > **Tocador do Spotify**, clique em **Trocar a chave**.

## Desinstalar

Os comandos para tirar o Craftify, guardando ou não o login e os ajustes, estão em [Como desinstalar](../README.pt-BR.md#como-desinstalar).

## O que tem dentro

Tudo que tem no Windows:

- **Equalizador**, em **Configurações**: predefinições, modo Pro, efeitos e um ajuste para cada fone ou caixa.
- **Mesa de DJ completa**: o deck do Spotify e a aba **Meus arquivos**, com dois decks, mixagem e gravação das suas músicas.
- **Mini player**, **modo desempenho** (só uma barrinha na tela), letra animada e temas.
- **Atalhos em qualquer lugar**, que dá para trocar em **Configurações**:

| Atalho | O que faz |
| --- | --- |
| `⌃ ⌥ B` | Busca rápida |
| `⌃ ⌥ P` | Tocar ou pausar |
| `⌃ ⌥ →` e `⌃ ⌥ ←` | Próxima e anterior |
| `⌃ ⌥ ↑` e `⌃ ⌥ ↓` | Volume |
| `⌃ ⌥ L` | Curtir |
| `⌃ ⌥ J` | Mini player |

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
- [ ] Memória no Monitor de Atividade, com a janela aberta e fechada

O Craftify inteiro está em beta. Se algo der errado, me chama no Discord, **@8ga6**, com um print da tela, mas **sem a chave aparecendo**.
