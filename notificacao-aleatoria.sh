#!/bin/bash
# Caminho para o arquivo de frases (ajuste se necessário)
FRASES_FILE="$HOME/Documentos/scripts/frase-do-dia/frases.txt"

# Aguarda 5 segundos para garantir que o ambiente GNOME esteja pronto
sleep 5

# Seleciona uma frase aleatória do arquivo
FRASE=$(shuf -n 1 "$FRASES_FILE")

# Exibe a notificação persistente
# -u critical: prioridade crítica, mantém a notificação no painel
# -t 0: sem timeout (fica até ser dispensada manualmente)
/usr/bin/notify-send -u critical -t 0 "Frase do Dia" "$FRASE"
