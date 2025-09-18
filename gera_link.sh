#!/bin/bash

# Caminho do diretório raiz onde estão os subdiretórios
root_dir="."

# Função para criar links simbólicos
criar_links() {
  wrk_dir=`pwd`	  
  cd $1  
  for file in *.lua; do
    # Verifica se o arquivo corresponde ao padrão
    if [[ "$file" =~ ([0-9]+\.[0-9]+\.[0-9]+)-[^/]+\.lua$ ]]; then
      # Extrai o nome da versão
      versao="${BASH_REMATCH[1]}"
      # Caminho completo do novo link
      novo_link="$versao.lua"
      # Cria o link simbólico
      echo "cd $1; ln -sf "$file" "$novo_link" ; cd .."
      # echo "Link criado: $novo_link -> $file"
    fi
  done
  cd $wrk_dir
}
export -f criar_links

# Percorre todos os subdiretórios e cria links
find "$root_dir" -type d -exec bash -c 'criar_links "$0"' {} \;


