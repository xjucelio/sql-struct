# Pegar o diretorio atual
$scriptDirectory = Split-Path -Path $MyInvocation.MyCommand.Definition -Parent

#Arquivo saida com todos sql
$outputFile = Join-Path -Path $scriptDirectory -ChildPath "migration.sql"

#Verifica se arquivo ja existe, se existir, deleta
if (Test-Path $outputFile){Remove-Item $outputFile}

#Pega conteudo dos arquivos
$sqlFiles = Get-ChildItem -Path $scriptDirectory -Filter *.sql -File | Sort-Object Name

#Concatena arquivos
foreach($file in $sqlFiles){
    if ($file.FullName -ne $outputFile) {
        Get-Content $file.FullName | Out-File -Append -FilePath $outputFile
        "GO" |Out-File -Append -FilePath $outputFile
    }
}
Write-Host "Arquivos combinados em $outputFile"