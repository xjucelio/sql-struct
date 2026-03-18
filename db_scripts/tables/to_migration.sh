#!/bin/bash

# Pegar o diretorio atual
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
OUTPUT_FILE="$SCRIPT_DIR/migration.sql"

# Verifica se arquivo ja existe, se existir, deleta
if [ -f "$OUTPUT_FILE" ]; then
    rm "$OUTPUT_FILE"
fi

# Pega conteudo dos arquivos e concatena
# Encontra arquivos .sql, ordena e faz loop
for file in $(ls -1 "$SCRIPT_DIR"/*.sql 2>/dev/null | sort); do
    if [ "$file" != "$OUTPUT_FILE" ]; then
        cat "$file" >> "$OUTPUT_FILE"
        # Adiciona quebra de linha por garantia
        echo "" >> "$OUTPUT_FILE"
        echo "GO" >> "$OUTPUT_FILE"
    fi
done

echo "Arquivos combinados em $OUTPUT_FILE"
