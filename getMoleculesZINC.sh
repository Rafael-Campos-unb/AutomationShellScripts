#!/bin/bash

# Número total de páginas (atualizado)
total_paginas=36630
# Número de moléculas por página
mol_por_pagina=100

# Arquivo de sessão (onde o progresso será salvo)
session_file="aria2.session"

# Verifica se o arquivo de sessão existe; se existir, ele tenta retomar os downloads
if [[ -f $session_file ]]; then
    echo "Retomando downloads a partir do arquivo de sessão ($session_file)."
else
    echo "Nenhum arquivo de sessão encontrado. Iniciando novos downloads."
fi

# Itera sobre todas as páginas
for ((i=1; i<=total_paginas; i++))
do
  # Gera a URL para a página específica
  url="https://zinc15.docking.org/genes/ACHE/predictions.smi?page=$i"
  
  # Baixa o arquivo com a opção de continuar de onde parou e salvar o progresso no arquivo de sessão
  aria2c -c --save-session=$session_file -o "predictions_page_$i.smi" "$url"
  
  echo "Página $i baixada."
done
