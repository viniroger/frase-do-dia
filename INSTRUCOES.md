# Frase do Dia — Notificação Aleatória no GNOME

Este sistema exibe automaticamente uma frase aleatória como **notificação persistente** no GNOME a cada login. A notificação fica visível no painel de notificações (acessível clicando na data/hora na barra superior) até que você a dispense manualmente.

---

## Arquivos Inclusos

| Arquivo | Descrição |
|---|---|
| `frases.txt` | Arquivo de texto com as frases (uma por linha). Edite à vontade. |
| `notificacao-aleatoria.sh` | Script que sorteia a frase e dispara a notificação. |
| `notificacao-aleatoria.desktop` | Atalho de autostart que executa o script a cada login. |

---

## Instalação (passo a passo)

### 1. Crie o diretório para os scripts

Abra um terminal (`Ctrl+Alt+T`) e execute:

```bash
mkdir -p ~/Documentos/scripts/frase-do-dia
```

### 2. Copie os arquivos para o lugar certo

```bash
cp frases.txt ~/Documentos/scripts/frase-do-dia/
cp notificacao-aleatoria.sh ~/Documentos/scripts/frase-do-dia/
chmod +x ~/Documentos/scripts/frase-do-dia/notificacao-aleatoria.sh
```

### 3. Instale o autostart

```bash
mkdir -p ~/.config/autostart
cp notificacao-aleatoria.desktop ~/.config/autostart/
```

Pronto. Na próxima vez que você fizer login, a notificação aparecerá automaticamente.

---

## Como funciona

A cada login no GNOME, o arquivo `~/.config/autostart/notificacao-aleatoria.desktop` é lido pelo sistema. Ele executa o script `notificacao-aleatoria.sh`, que:

1. Aguarda 5 segundos para que o ambiente gráfico esteja completamente carregado.
2. Sorteia aleatoriamente uma linha do arquivo `~/Documentos/scripts/frase-do-dia/frases.txt`.
3. Dispara a notificação com o comando `notify-send`, usando prioridade **critical** e **timeout zero**, o que faz com que ela permaneça no painel de notificações até ser dispensada manualmente.

Para ver a notificação, clique na **data e hora** na barra superior central do GNOME — ela estará listada no painel de notificações.

---

## Personalização

Para adicionar, remover ou editar frases, abra o arquivo `~/Documentos/scripts/frase-do-dia/frases.txt` com qualquer editor de texto. Cada frase deve estar em uma linha separada. Exemplo:

```
A vida é o que acontece enquanto você está ocupado fazendo outros planos.
Seja a mudança que você quer ver no mundo.
A jornada de mil milhas começa com um único passo.
```

---

## Verificação manual

Para testar sem reiniciar, execute diretamente no terminal:

```bash
~/Documentos/scripts/frase-do-dia/notificacao-aleatoria.sh
```

A notificação deverá aparecer em alguns segundos.

---

## Observações técnicas

- O comando `notify-send` requer o pacote `libnotify-bin`. No Debian, instale com: `sudo apt install libnotify-bin`
- O parâmetro `-u critical` define prioridade máxima, o que faz a notificação permanecer no painel mesmo após o banner inicial desaparecer.
- O parâmetro `-t 0` instrui o servidor de notificações a não expirar automaticamente a mensagem.
- O `sleep 5` no início do script evita falhas de disparo quando o ambiente D-Bus ainda não está completamente inicializado.
