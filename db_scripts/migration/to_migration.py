import glob
import os

# Pegar o diretorio atual
script_dir = os.path.dirname(os.path.abspath(__file__))
output_file = os.path.join(script_dir, "migration.sql")

# Verifica se arquivo ja existe, se existir, deleta
if os.path.exists(output_file):
    os.remove(output_file)

# Pega conteudo dos arquivos e ordena
sql_files = sorted(glob.glob(os.path.join(script_dir, "*.sql")))

# Concatena arquivos
with open(output_file, 'a', encoding='utf-8') as outfile:
    for file in sql_files:
        if os.path.abspath(file) == os.path.abspath(output_file):
            continue
        with open(file, 'r', encoding='utf-8') as infile:
            content = infile.read()
            if content:
                outfile.write(content)
                if not content.endswith('\n'):
                    outfile.write('\n')
                outfile.write('GO\n\n')

print(f"Arquivos combinados em {output_file}")
