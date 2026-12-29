# =====================================================================================================
#  TrailCam Cut — instalador e atualizador        TrailCam Cut — installer and updater       TrailCam Cut — Installer
#
#  Para instalar OU atualizar, cole no PowerShell:         To install OR update, paste into PowerShell:
#     irm https://raw.githubusercontent.com/brazilianwildcats/triagem-e-cortes/main/instalar.ps1 | iex
#
#  Instala em C:\TrailCam Cut (sem administrador). Na atualização, troca só os arquivos do programa.
#  A pasta do programa fica só para o seu usuário do Windows (os outros usuários do PC podem ler, não mudar).
#  Precisa de: Python 3.13 e ffmpeg (o ffprobe vem junto). O instalador baixa o que faltar, das páginas oficiais.
#  Opcional: a detecção automática de animais (pasta ia). O instalador pergunta; quem disser não pode instalar depois.
# =====================================================================================================
$ErrorActionPreference = 'Stop'
$ProgressPreference = 'SilentlyContinue'
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
try { [Console]::OutputEncoding = [Text.Encoding]::UTF8 } catch {}

$REPO = 'brazilianwildcats/triagem-e-cortes'
$URL_VERSAO = "https://raw.githubusercontent.com/$REPO/main/versao.json"
$COMANDO = "irm https://raw.githubusercontent.com/$REPO/main/instalar.ps1 | iex"

# para testar sem a internet / noutra pasta (uso do autor):
#   $env:TEC_PASTA = pasta de instalação   $env:TEC_ZIP = zip local   $env:TEC_IDIOMA = pt | en | de | es | fr
#   $env:TEC_SEM_PROGRAMAS = 1 (não instala Python/ffmpeg)   $env:TEC_SEM_PERGUNTAS = 1   $env:TEC_SEM_ATALHOS = 1
#   $env:TEC_IA = 1 | 0 (instala ou não a detecção de animais, sem perguntar; o botão do programa usa 1)   $env:TEC_IA_ZIP = zip local dela
$SEM_PERGUNTAS = [bool]$env:TEC_SEM_PERGUNTAS
$REG = 'HKCU:\Software\Triagem e Cortes'     # onde ficou instalado (a atualização acha por aqui)
$NOME = 'TrailCam Cut'

# ----------------------------------------------------------------------------------------------- textos
$script:IDIOMA = 'pt'   # pt | en | de | es | fr
function T([string]$pt, [string]$en, [string]$de = '', [string]$es = '', [string]$fr = '') {
    if ($script:IDIOMA -eq 'en') { return $en }
    if ($script:IDIOMA -eq 'de') { if ($de) { return $de } else { return $en } }
    if ($script:IDIOMA -eq 'es') { if ($es) { return $es } else { return $en } }
    if ($script:IDIOMA -eq 'fr') { if ($fr) { return $fr } else { return $en } }
    return $pt
}
function Linha { Write-Host ('=' * 72) -ForegroundColor DarkYellow }
function Titulo([string]$pt, [string]$en, [string]$de = '', [string]$es = '', [string]$fr = '') { Write-Host ''; Write-Host ('>> ' + (T $pt $en $de $es $fr)) -ForegroundColor Yellow }
function Diz([string]$pt, [string]$en, [string]$de = '', [string]$es = '', [string]$fr = '') { Write-Host ('   ' + (T $pt $en $de $es $fr)) }
function Ok([string]$pt, [string]$en, [string]$de = '', [string]$es = '', [string]$fr = '') { Write-Host ('   OK  ' + (T $pt $en $de $es $fr)) -ForegroundColor Green }
function Aviso([string]$pt, [string]$en, [string]$de = '', [string]$es = '', [string]$fr = '') { Write-Host ('   !   ' + (T $pt $en $de $es $fr)) -ForegroundColor DarkYellow }
function Para([string]$pt, [string]$en, [string]$de = '', [string]$es = '', [string]$fr = '') {
    Write-Host ''; Write-Host ('   X   ' + (T $pt $en $de $es $fr)) -ForegroundColor Red
    Write-Host ''; Write-Host ('   ' + (T 'A instalação parou. Nada do que você já tinha foi apagado. Para tentar de novo, cole o mesmo comando:' 'Installation stopped. Nothing you already had was deleted. To try again, paste the same command:' 'Die Installation wurde angehalten. Es wurde nichts gelöscht. Zum erneuten Versuch denselben Befehl einfügen:' 'La instalación se detuvo. No se borró nada de lo que ya tenías. Para intentarlo de nuevo, pega el mismo comando:' 'L''installation s''est arrêtée. Rien de ce que vous aviez déjà n''a été supprimé. Pour réessayer, collez la même commande :')) -ForegroundColor DarkYellow
    Write-Host ('   ' + $COMANDO) -ForegroundColor Cyan
    throw 'parou'
}
function Pergunta([string]$pt, [string]$en, [string]$de = '', [string]$es = '', [string]$fr = '', [bool]$padraoSim = $true) {
    if ($SEM_PERGUNTAS) { return $padraoSim }
    $op = if ($padraoSim) { T '[S/n]' '[Y/n]' '[J/n]' '[S/n]' '[O/n]' } else { T '[s/N]' '[y/N]' '[j/N]' '[s/N]' '[o/N]' }
    $r = Read-Host ('   ' + (T $pt $en $de $es $fr) + ' ' + $op)
    if ([string]::IsNullOrWhiteSpace($r)) { return $padraoSim }
    return $r.Trim().ToLower().StartsWith((T 's' 'y' 'j' 's' 'o'))
}
function AtualizaPath {
    $m = [Environment]::GetEnvironmentVariable('Path', 'Machine'); $u = [Environment]::GetEnvironmentVariable('Path', 'User')
    $env:Path = "$m;$u;$env:LOCALAPPDATA\Microsoft\WinGet\Links"
}
function Roda([string]$exe, [string[]]$argumentos) {
    $linha = ($argumentos | ForEach-Object { if ($_ -match '[\s"]') { '"' + ($_ -replace '"', '\"') + '"' } else { $_ } }) -join ' '
    $pr = Start-Process -FilePath $exe -ArgumentList $linha -NoNewWindow -Wait -PassThru
    $pr.ExitCode
}
function Tem([string]$cmd) { [bool](Get-Command $cmd -ErrorAction SilentlyContinue) }
function OutraInstalacao {
    try { $m = [System.Threading.Mutex]::OpenExisting('Global\_MSIExecute'); $m.Dispose(); $true }
    catch [System.Threading.WaitHandleCannotBeOpenedException] { $false }
    catch { $true }
}
function EsperaOutraInstalacao {
    if (-not (OutraInstalacao)) { return }
    Aviso 'O Windows está terminando outra instalação. Esperando ela acabar…' 'Windows is finishing another installation. Waiting for it to end…' 'Windows beendet eine andere Installation. Warte darauf…' 'Windows está terminando otra instalación. Esperando a que acabe…' 'Windows termine une autre installation. Attente de la fin…'
    $fim = (Get-Date).AddMinutes(15)
    while ((OutraInstalacao) -and (Get-Date) -lt $fim) { Write-Host '.' -NoNewline; Start-Sleep -Seconds 10 }
    Write-Host ''
}
function InstalaComWinget([string]$id, [string]$nome, [string]$extra = '', [scriptblock]$pronto = { $true }) {
    if (-not (Get-Command 'winget.exe' -CommandType Application -ErrorAction SilentlyContinue)) {
        Para "O Windows deste computador não tem o 'winget' (Instalador de Aplicativos), que baixa o $nome. Instale o 'Instalador de Aplicativos' pela Microsoft Store e cole o comando de novo." "This Windows has no 'winget' (App Installer), which downloads $nome. Install 'App Installer' from the Microsoft Store and paste the command again." "Dieses Windows hat kein 'winget' (App-Installer), das $nome herunterlädt. Installieren Sie den 'App-Installer' aus dem Microsoft Store und fügen Sie den Befehl erneut ein." "Este Windows no tiene 'winget' (Instalador de aplicación), que descarga $nome. Instala 'Instalador de aplicación' desde Microsoft Store y pega el comando de nuevo." "Ce Windows n'a pas 'winget' (Programme d'installation d'application), qui télécharge $nome. Installez 'Programme d'installation d'application' depuis le Microsoft Store et collez de nouveau la commande."
    }
    $a = @('install', '--id', $id, '-e', '--source', 'winget', '--accept-package-agreements', '--accept-source-agreements', '--silent')
    if ($extra) { $a += $extra.Split(' ') }
    for ($tentativa = 1; $tentativa -le 3; $tentativa++) {
        EsperaOutraInstalacao
        [void](Roda 'winget.exe' $a)
        AtualizaPath
        if (& $pronto) { return }
        if ($tentativa -lt 3) {
            Aviso "O $nome ainda não ficou pronto. Tentando de novo em 30 segundos ($($tentativa + 1) de 3)…" "$nome is not ready yet. Trying again in 30 seconds ($($tentativa + 1) of 3)…" "$nome ist noch nicht bereit. Neuer Versuch in 30 Sekunden ($($tentativa + 1) von 3)…" "$nome todavía no está listo. Nuevo intento en 30 segundos ($($tentativa + 1) de 3)…" "$nome n'est pas encore prêt. Nouvel essai dans 30 secondes ($($tentativa + 1) sur 3)…"
            Start-Sleep -Seconds 30
        }
    }
}
function PastaInstalada {
    if ($env:TEC_PASTA) { if (Test-Path (Join-Path $env:TEC_PASTA 'versao.json')) { return $env:TEC_PASTA } else { return $null } }
    try { $p = (Get-ItemProperty -Path $REG -Name 'Pasta' -ErrorAction Stop).Pasta } catch { $p = $null }
    if ($p -and (Test-Path (Join-Path $p 'versao.json'))) { return $p }
    return $null
}
function EscolhePasta {
    if ($env:TEC_PASTA) { New-Item -ItemType Directory -Force $env:TEC_PASTA | Out-Null; return $env:TEC_PASTA }
    $pasta = 'C:\TrailCam Cut'
    try {   # confere se dá para gravar ali (sem administrador); senão usa a pasta do usuário
        New-Item -ItemType Directory -Force $pasta | Out-Null
        $t = Join-Path $pasta '.teste'; Set-Content -LiteralPath $t -Value 'ok'; Remove-Item -LiteralPath $t -Force
    } catch { $pasta = Join-Path $env:LOCALAPPDATA 'TrailCam Cut'; New-Item -ItemType Directory -Force $pasta | Out-Null }
    return $pasta
}
# pasta criada direto no C:\ nasce aberta para os outros usuários do PC mudarem os arquivos: fica só para quem instalou
function ProtegePasta([string]$pasta) {
    try {
        $eu = [Security.Principal.WindowsIdentity]::GetCurrent().User.Value
        [void](& icacls.exe $pasta /grant "*${eu}:(OI)(CI)F" /Q 2>&1)
        if ($LASTEXITCODE -eq 0) { [void](& icacls.exe $pasta /inheritance:d /Q 2>&1); [void](& icacls.exe $pasta /remove:g '*S-1-5-11' /Q 2>&1) }
    } catch {}
}
function VersaoPy { try { (& py -3.13 --version 2>$null) -join '' } catch { '' } }
# ----- detecção automática de animais (opcional): um pacote à parte, na pasta "ia", que só é baixado de novo quando muda
function Tamanho([double]$n) {
    $c = [Globalization.CultureInfo]::GetCultureInfo((T 'pt-BR' 'en-US' 'de-DE' 'es-ES' 'fr-FR'))
    return [string]::Format($c, '{0:N1} ' + (T 'MB' 'MB' 'MB' 'MB' 'Mo') + ' ({1:N0} ', ($n / 1048576), $n) + (T 'bytes)' 'bytes)' 'Bytes)' 'bytes)' 'octets)')
}
function InfoIA($j) {   # só aceita endereço e números no formato certo, do repositório deste programa
    if ($j -and $j.ia -and "$($j.ia.versao)" -match '^\d{1,4}$' -and "$($j.ia.sha256)" -match '^[0-9a-fA-F]{64}$' -and "$($j.ia.bytes)" -match '^\d{1,12}$' `
        -and "$($j.ia.url)".StartsWith("https://github.com/$REPO/releases/download/", [StringComparison]::Ordinal)) { return $j.ia }
    return $null
}
function VersaoIA([string]$pasta) { try { return "$((Get-Content -LiteralPath (Join-Path $pasta 'ia\versao.json') -Raw -Encoding UTF8 -ErrorAction Stop | ConvertFrom-Json).versao)" } catch { return '' } }
function QuerIA($ia, [string]$pasta) {   # precisa baixar a detecção?
    if (-not $ia) { return $false }
    $tenho = VersaoIA $pasta
    if ($tenho -eq "$($ia.versao)") { Ok 'detecção de animais já instalada (não baixa de novo)' 'animal detection already installed (no new download)' 'Tiererkennung schon installiert (kein neuer Download)' 'detección de animales ya instalada (no se descarga de nuevo)' 'détection des animaux déjà installée (pas de nouveau téléchargement)'; return $false }
    if ($env:TEC_IA -eq '0') { return $false }
    if ($tenho) { Diz "Saiu uma versão nova da detecção de animais: $(Tamanho $ia.bytes)." "There is a new version of the animal detection: $(Tamanho $ia.bytes)." "Es gibt eine neue Version der Tiererkennung: $(Tamanho $ia.bytes)." "Hay una versión nueva de la detección de animales: $(Tamanho $ia.bytes)." "Une nouvelle version de la détection des animaux est sortie : $(Tamanho $ia.bytes)."; return $true }
    if ($env:TEC_IA -eq '1') { return $true }
    if ($SEM_PERGUNTAS) { return $false }   # atualização pelo botão: não baixa nada a mais sem a pessoa pedir; o programa oferece na tela
    $jaDisseNao = $false; try { $jaDisseNao = (Get-ItemProperty -Path $REG -Name 'IA' -ErrorAction Stop).IA -eq 'nao' } catch {}
    Write-Host ''
    Write-Host ('   ' + (T 'Detecção automática de animais (opcional)' 'Automatic animal detection (optional)' 'Automatische Tiererkennung (optional)' 'Detección automática de animales (opcional)' 'Détection automatique des animaux (facultatif)')) -ForegroundColor Yellow
    Diz 'Uma inteligência artificial olha os vídeos e sugere o trecho em que aparece um animal, uma pessoa ou um veículo, e separa os vídeos vazios. Você confere e ajusta.' 'An artificial intelligence looks at the videos and suggests the part where an animal, a person or a vehicle appears, and sets the empty videos aside. You check and adjust.' 'Eine künstliche Intelligenz sieht sich die Videos an und schlägt den Abschnitt vor, in dem ein Tier, eine Person oder ein Fahrzeug zu sehen ist, und legt leere Videos beiseite. Sie prüfen und passen an.' 'Una inteligencia artificial mira los videos, sugiere el tramo en que aparece un animal, una persona o un vehículo, y separa los videos vacíos. Tú revisas y ajustas.' 'Une intelligence artificielle regarde les vidéos, suggère le passage où apparaît un animal, une personne ou un véhicule, et met de côté les vidéos vides. Vous vérifiez et ajustez.'
    Diz 'Ela roda no seu computador (nenhum vídeo é enviado) e pode errar. Sem ela, o programa funciona igual.' 'It runs on your computer (no video is sent anywhere) and can make mistakes. Without it, the program works just the same.' 'Sie läuft auf Ihrem Computer (kein Video wird gesendet) und kann sich irren. Ohne sie funktioniert das Programm genauso.' 'Funciona en tu equipo (no se envía ningún video) y puede equivocarse. Sin ella, el programa funciona igual.' 'Elle fonctionne sur votre ordinateur (aucune vidéo n''est envoyée) et peut se tromper. Sans elle, le programme marche tout aussi bien.'
    Diz "Download: $(Tamanho $ia.bytes). Ocupa uns 105 MB no disco. MegaDetector v6 e ONNX Runtime, da Microsoft (Apache-2.0 e MIT)." "Download: $(Tamanho $ia.bytes). Takes about 105 MB on disk. MegaDetector v6 and ONNX Runtime, by Microsoft (Apache-2.0 and MIT)." "Download: $(Tamanho $ia.bytes). Belegt etwa 105 MB. MegaDetector v6 und ONNX Runtime von Microsoft (Apache-2.0 und MIT)." "Descarga: $(Tamanho $ia.bytes). Ocupa unos 105 MB en el disco. MegaDetector v6 y ONNX Runtime, de Microsoft (Apache-2.0 y MIT)." "Téléchargement : $(Tamanho $ia.bytes). Occupe environ 105 Mo sur le disque. MegaDetector v6 et ONNX Runtime, de Microsoft (Apache-2.0 et MIT)."
    $sim = Pergunta 'Instalar a detecção de animais? Se disser não, dá para instalar depois.' 'Install the animal detection? If you say no, you can install it later.' 'Die Tiererkennung installieren? Wenn nicht, geht es auch später.' '¿Instalar la detección de animales? Si dices que no, se puede instalar después.' 'Installer la détection des animaux ? Si vous répondez non, vous pourrez l''installer plus tard.' (-not $jaDisseNao)
    if (-not $sim -and -not $env:TEC_PASTA) { try { if (-not (Test-Path $REG)) { New-Item -Path $REG -Force | Out-Null }; Set-ItemProperty -Path $REG -Name 'IA' -Value 'nao' } catch {} }
    return $sim
}
# Baixa, confere e troca a pasta "ia" inteira de uma vez. Se algo falhar, o programa continua instalado e a detecção antiga (se houver) fica como estava.
function InstalaIA($ia, [string]$pasta) {
    $tmp = Join-Path $env:TEMP ('trailcam-cut-ia-' + [guid]::NewGuid().ToString('N').Substring(0, 8))
    $destino = Join-Path $pasta 'ia'; $novo = Join-Path $pasta 'ia.novo'; $velho = Join-Path $pasta 'ia.velho'
    try {
        New-Item -ItemType Directory -Force $tmp | Out-Null
        $zip = Join-Path $tmp 'ia.zip'
        if ($env:TEC_IA_ZIP) { Copy-Item -LiteralPath $env:TEC_IA_ZIP $zip }
        else {
            Diz "Baixando a detecção de animais: $(Tamanho $ia.bytes)…" "Downloading the animal detection: $(Tamanho $ia.bytes)…" "Die Tiererkennung wird heruntergeladen: $(Tamanho $ia.bytes)…" "Descargando la detección de animales: $(Tamanho $ia.bytes)…" "Téléchargement de la détection des animaux : $(Tamanho $ia.bytes)…"
            $curl = Join-Path $env:SystemRoot 'System32\curl.exe'; $feito = $false   # mostra o andamento; Windows antigo não tem
            if (Test-Path $curl) { $feito = (Roda $curl @('-L', '--fail', '--proto', '=https', '--retry', '3', '-#', '-o', $zip, "$($ia.url)")) -eq 0 }
            if (-not $feito) { Invoke-WebRequest $ia.url -OutFile $zip -UseBasicParsing }
        }
        if ((Get-FileHash -LiteralPath $zip -Algorithm SHA256).Hash -ne "$($ia.sha256)") { throw (T 'o arquivo baixado não confere com a impressão digital publicada' 'the downloaded file does not match the published fingerprint' 'die heruntergeladene Datei stimmt nicht mit dem veröffentlichten Fingerabdruck überein' 'el archivo descargado no coincide con la huella digital publicada' 'le fichier téléchargé ne correspond pas à l''empreinte publiée') }
        foreach ($d in $novo, $velho) { if (Test-Path -LiteralPath $d) { Remove-Item -LiteralPath $d -Recurse -Force } }
        Add-Type -AssemblyName System.IO.Compression.FileSystem
        [IO.Compression.ZipFile]::ExtractToDirectory($zip, $novo)
        if ((VersaoIA $pasta) -or (Test-Path -LiteralPath $destino)) { Rename-Item -LiteralPath $destino -NewName 'ia.velho' }
        try { Rename-Item -LiteralPath $novo -NewName 'ia' } catch { if (Test-Path -LiteralPath $velho) { Rename-Item -LiteralPath $velho -NewName 'ia' }; throw }
        if (-not $env:TEC_PASTA) { Remove-ItemProperty -Path $REG -Name 'IA' -ErrorAction SilentlyContinue }
        Ok 'detecção de animais instalada e conferida' 'animal detection installed and checked' 'Tiererkennung installiert und geprüft' 'detección de animales instalada y comprobada' 'détection des animaux installée et vérifiée'
    } catch {
        Aviso "A detecção de animais não foi instalada: $($_.Exception.Message)" "The animal detection was not installed: $($_.Exception.Message)" "Die Tiererkennung wurde nicht installiert: $($_.Exception.Message)" "La detección de animales no se instaló: $($_.Exception.Message)" "La détection des animaux n'a pas été installée : $($_.Exception.Message)"
        Diz 'O programa funciona sem ela. Para tentar de novo, use o botão "Instalar a detecção" ao abrir uma pasta no programa.' 'The program works without it. To try again, use the "Install detection" button after opening a folder in the program.' 'Das Programm funktioniert auch ohne sie. Für einen neuen Versuch die Schaltfläche "Erkennung installieren" nach dem Öffnen eines Ordners im Programm nutzen.' 'El programa funciona sin ella. Para intentarlo de nuevo, usa el botón "Instalar la detección" al abrir una carpeta en el programa.' 'Le programme fonctionne sans elle. Pour réessayer, utilisez le bouton "Installer la détection" après avoir ouvert un dossier dans le programme.'
    }
    foreach ($d in $tmp, $novo, $velho) { if (Test-Path -LiteralPath $d) { Remove-Item -LiteralPath $d -Recurse -Force -ErrorAction SilentlyContinue } }
}
# há uma exportação em andamento? (atualizar no meio trocaria os arquivos que ela está usando)
function ExportandoAgora {
    # 8766 é a porta de sempre; se outro programa a usava, o TrailCam Cut abriu em outra e anotou qual
    $portas = @('8766'); try { $portas += (Get-Content -LiteralPath (Join-Path $env:TEMP 'trailcut_porta.txt') -TotalCount 1 -ErrorAction Stop) -replace '\D' } catch { }
    foreach ($p in ($portas | Where-Object { $_ } | Select-Object -Unique)) {
        try { if ((Invoke-RestMethod "http://127.0.0.1:$p/api/andamento" -UseBasicParsing -TimeoutSec 2).status -eq 'rodando') { return $true } } catch { }
    }
    return $false
}

# ----------------------------------------------------------------------------------------------- 0. idioma
Clear-Host
Linha
Write-Host '   TrailCam Cut' -ForegroundColor Yellow
Linha
if ($env:TEC_IDIOMA -in @('pt', 'en', 'de', 'es', 'fr')) { $script:IDIOMA = $env:TEC_IDIOMA }
else {
    Write-Host ''
    Write-Host '   1 = Português'
    Write-Host '   2 = English'
    Write-Host '   3 = Deutsch'
    Write-Host '   4 = Español'
    Write-Host '   5 = Français'
    $r = Read-Host '   Idioma / Language / Sprache / Langue [1]'
    $script:IDIOMA = switch ($r.Trim()) { '2' { 'en' } '3' { 'de' } '4' { 'es' } '5' { 'fr' } default { 'pt' } }
}

try {
    # ------------------------------------------------------------------------------------------- 1. o que vai acontecer
    $PASTA = PastaInstalada
    if ($PASTA -and (ExportandoAgora)) {
        Aviso 'Há uma exportação em andamento. O programa não foi alterado. Quando ela terminar, rode o atualizador de novo.' 'An export is in progress. The program was not changed. When it finishes, run the updater again.' 'Ein Export läuft gerade. Das Programm wurde nicht geändert. Starten Sie das Update erneut, wenn er fertig ist.' 'Hay una exportación en curso. El programa no se cambió. Cuando termine, vuelve a ejecutar el actualizador.' 'Un export est en cours. Le programme n''a pas été modifié. Quand il sera terminé, relancez la mise à jour.'
        return
    }
    $atual = $null   # '?' = instalado, mas o versao.json não abre (disco com defeito, atualização interrompida): instala por cima e conserta
    if ($PASTA) { try { $atual = "$((Get-Content (Join-Path $PASTA 'versao.json') -Raw -Encoding UTF8 | ConvertFrom-Json).versao)" } catch {}; if (-not $atual) { $atual = '?' } }
    if ($env:TEC_ZIP) {
        $nova = $null
        Add-Type -AssemblyName System.IO.Compression.FileSystem
        $z = [IO.Compression.ZipFile]::OpenRead($env:TEC_ZIP)
        try { $r = New-Object IO.StreamReader($z.GetEntry('versao.json').Open(), [Text.Encoding]::UTF8); $ia = InfoIA ($r.ReadToEnd() | ConvertFrom-Json); $r.Dispose() } catch { $ia = $null } finally { $z.Dispose() }
    } else {
        try { $nova = Invoke-RestMethod $URL_VERSAO -UseBasicParsing }
        catch { Para 'Não consegui falar com o GitHub. Confira a internet e tente de novo.' "I couldn't reach GitHub. Check the internet connection and try again." 'GitHub ist nicht erreichbar. Prüfen Sie die Internetverbindung und versuchen Sie es erneut.' 'No se pudo conectar con GitHub. Revisa la conexión a internet e inténtalo de nuevo.' 'Impossible de joindre GitHub. Vérifiez la connexion internet et réessayez.' }
        if ("$($nova.versao)" -notmatch '^\d+(\.\d+){1,3}$') { Para 'O GitHub respondeu algo inesperado. Tente de novo mais tarde.' 'GitHub gave an unexpected answer. Try again later.' 'GitHub hat unerwartet geantwortet. Versuchen Sie es später erneut.' 'GitHub dio una respuesta inesperada. Inténtalo de nuevo más tarde.' 'GitHub a donné une réponse inattendue. Réessayez plus tard.' }
        $URL_ZIP = "https://github.com/$REPO/releases/download/v$($nova.versao)/triagem-e-cortes.zip"   # o zip desta versão: nunca o de outra
        $ia = InfoIA $nova
    }
    Write-Host ''
    if ($atual) {
        Diz "TrailCam Cut já instalado nesta pasta (versão $atual):" "TrailCam Cut is already installed in this folder (version $atual):" "TrailCam Cut ist in diesem Ordner schon installiert (Version $atual):" "TrailCam Cut ya está instalado en esta carpeta (versión $atual):" "TrailCam Cut est déjà installé dans ce dossier (version $atual) :"
        Diz "   $PASTA" "   $PASTA" "   $PASTA" "   $PASTA" "   $PASTA"
        if ($nova) {
            Diz "Versão no GitHub: $($nova.versao)  ($($nova.data))" "Version on GitHub: $($nova.versao)  ($($nova.data))" "Version auf GitHub: $($nova.versao)  ($($nova.data))" "Versión en GitHub: $($nova.versao)  ($($nova.data))" "Version sur GitHub : $($nova.versao)  ($($nova.data))"
            Write-Host ''
            Write-Host ('   ' + (T 'O que mudou:' "What's new:" 'Was ist neu:' 'Qué cambió:' 'Ce qui a changé :')) -ForegroundColor Yellow
            Write-Host ('   ' + (T $nova.novidades.pt $nova.novidades.en $nova.novidades.de $nova.novidades.es $nova.novidades.fr))
            if ($nova.versao -eq $atual -and $env:TEC_IA -ne '1' -and -not (Pergunta 'Você já tem esta versão. Instalar de novo mesmo assim (conserta arquivos faltando)?' 'You already have this version. Install it again anyway (repairs missing files)?' 'Sie haben diese Version schon. Trotzdem neu installieren (repariert fehlende Dateien)?' 'Ya tienes esta versión. ¿Instalarla de nuevo de todos modos (repara archivos que falten)?' 'Vous avez déjà cette version. L''installer quand même de nouveau (répare les fichiers manquants) ?' $false)) {
                if (QuerIA $ia $PASTA) { InstalaIA $ia $PASTA; return }
                Write-Host ''; Ok 'Nada a fazer: o programa já está na versão mais nova.' 'Nothing to do: the program is already up to date.' 'Nichts zu tun: Das Programm ist schon auf dem neuesten Stand.' 'Nada que hacer: el programa ya está en la versión más nueva.' 'Rien à faire : le programme est déjà à jour.'
                return
            }
        }
    } else {
        Diz 'Este instalador vai preparar o TrailCam Cut neste computador. Ele explica cada passo.' 'This installer will set up TrailCam Cut on this computer. It explains every step.' 'Dieses Installationsprogramm richtet TrailCam Cut auf diesem Computer ein. Es erklärt jeden Schritt.' 'Este instalador va a preparar TrailCam Cut en este equipo. Explica cada paso.' 'Ce programme d''installation va préparer TrailCam Cut sur cet ordinateur. Il explique chaque étape.'
        if ($nova) { Diz "Versão: $($nova.versao)  ($($nova.data))" "Version: $($nova.versao)  ($($nova.data))" "Version: $($nova.versao)  ($($nova.data))" "Versión: $($nova.versao)  ($($nova.data))" "Version : $($nova.versao)  ($($nova.data))" }
        $PASTA = EscolhePasta
        Diz "Pasta do programa: $PASTA" "Program folder: $PASTA" "Programmordner: $PASTA" "Carpeta del programa: $PASTA" "Dossier du programme : $PASTA"
        Write-Host ''
        Diz 'O que é: você abre a pasta de vídeos da câmera de trilha, escolhe o que aproveitar, marca onde o animal' 'What it is: you open the folder of trail camera videos, choose what to keep, mark where the animal' 'Was es ist: Sie öffnen den Ordner mit den Wildkamera-Videos, wählen aus, was bleibt, markieren, wo das Tier' 'Qué es: abres la carpeta con los videos de la cámara trampa, eliges qué conservar, marcas dónde aparece' 'Ce que c''est : vous ouvrez le dossier des vidéos du piège photo, choisissez quoi garder, marquez où l''animal'
        Diz 'aparece, e o TrailCam Cut gera os cortes. Os vídeos originais não são alterados.' 'appears, and TrailCam Cut makes the cuts. The original videos are not changed.' 'zu sehen ist, und TrailCam Cut erstellt die Schnitte. Die Originalvideos werden nicht verändert.' 'el animal, y TrailCam Cut crea los cortes. Los videos originales no se modifican.' 'apparaît, et TrailCam Cut crée les coupes. Les vidéos d''origine ne sont pas modifiées.'
    }
    Write-Host ''
    AtualizaPath
    $temPy = [bool](VersaoPy); $temFf = (Tem 'ffmpeg') -and (Tem 'ffprobe')
    function Estado([bool]$tem) { if ($tem) { T '[já instalado, não baixa]' '[already installed, no download]' '[schon installiert, kein Download]' '[ya instalado, no se descarga]' '[déjà installé, pas de téléchargement]' } else { T '[será baixado]' '[will be downloaded]' '[wird heruntergeladen]' '[se descargará]' '[sera téléchargé]' } }
    Diz 'O que será instalado (só o que faltar; tudo gratuito, das páginas oficiais):' 'What will be installed (only what is missing; all free, from the official sources):' 'Was installiert wird (nur was fehlt; alles kostenlos, von den offiziellen Seiten):' 'Qué se instalará (solo lo que falte; todo gratuito, de las páginas oficiales):' 'Ce qui sera installé (seulement ce qui manque ; tout est gratuit, depuis les sites officiels) :'
    Diz "  • Python 3.13 ............ a linguagem em que o programa é escrito (29,9 MB) $(Estado $temPy)" "  • Python 3.13 ............ the language the program is written in (29.9 MB) $(Estado $temPy)" "  • Python 3.13 ............ die Sprache, in der das Programm geschrieben ist (29,9 MB) $(Estado $temPy)" "  • Python 3.13 ............ el lenguaje en que está escrito el programa (29,9 MB) $(Estado $temPy)" "  • Python 3.13 ............ le langage dans lequel le programme est écrit (29,9 Mo) $(Estado $temPy)"
    Diz "  • ffmpeg (com ffprobe) ... corta e junta os vídeos e mede o áudio (264,3 MB) $(Estado $temFf)" "  • ffmpeg (with ffprobe) .. cuts and joins the videos and measures the audio (264.3 MB) $(Estado $temFf)" "  • ffmpeg (mit ffprobe) ... schneidet und verbindet die Videos und misst den Ton (264,3 MB) $(Estado $temFf)" "  • ffmpeg (con ffprobe) ... corta y une los videos y mide el audio (264,3 MB) $(Estado $temFf)" "  • ffmpeg (avec ffprobe) .. coupe et réunit les vidéos et mesure le son (264,3 Mo) $(Estado $temFf)"
    Diz '  • O programa ............. TrailCam Cut (279,4 KB (286.066 bytes))' '  • The program ............ TrailCam Cut (279.4 KB (286,066 bytes))' '  • Das Programm ........... TrailCam Cut (279,4 KB (286.066 Bytes))' '  • El programa ............ TrailCam Cut (279,4 KB (286.066 bytes))' '  • Le programme ........... TrailCam Cut (279,4 Ko (286 066 octets))'
    if ($ia) {
        $temIA = (VersaoIA $PASTA) -eq "$($ia.versao)"; $q = if ($temIA) { Estado $true } else { T '[opcional: pergunto a seguir]' '[optional: I will ask next]' '[optional: Frage folgt]' '[opcional: te pregunto enseguida]' '[facultatif : question juste après]' }
        if ($SEM_PERGUNTAS -and -not $temIA) { $q = if ($env:TEC_IA -eq '1' -or (VersaoIA $PASTA)) { Estado $false } else { T '[opcional: dá para instalar pelo programa]' '[optional: can be installed from the program]' '[optional: im Programm installierbar]' '[opcional: se puede instalar desde el programa]' '[facultatif : installable depuis le programme]' } }
        Diz "  • Detecção de animais .... sugere onde há animal, pessoa ou veículo ($(Tamanho $ia.bytes)) $q" "  • Animal detection ....... suggests where there is an animal, person or vehicle ($(Tamanho $ia.bytes)) $q" "  • Tiererkennung .......... schlägt vor, wo Tier, Person oder Fahrzeug zu sehen ist ($(Tamanho $ia.bytes)) $q" "  • Detección de animales .. sugiere dónde hay un animal, una persona o un vehículo ($(Tamanho $ia.bytes)) $q" "  • Détection des animaux .. suggère où il y a un animal, une personne ou un véhicule ($(Tamanho $ia.bytes)) $q"
    }
    Write-Host ''
    Diz 'Antes de continuar, saiba que:' 'Before you continue, please note:' 'Bevor Sie fortfahren:' 'Antes de continuar, ten en cuenta:' 'Avant de continuer, sachez que :'
    Diz '  • Leva poucos minutos, conforme a internet. Espaço livre recomendado em disco: 1 GB.' '  • It takes a few minutes, depending on the internet. Recommended free disk space: 1 GB.' '  • Es dauert einige Minuten, je nach Internet. Speicherplatz: 1 GB frei.' '  • Tarda pocos minutos, según la conexión. Espacio libre recomendado en el disco: 1 GB.' '  • Cela prend quelques minutes, selon la connexion. Espace libre conseillé sur le disque : 1 Go.'
    Diz '  • Ao continuar, você aceita os termos de uso do Python e do ffmpeg (o instalador aceita por você).' '  • By continuing you accept the licence terms of Python and ffmpeg (the installer accepts them for you).' '  • Mit dem Fortfahren akzeptieren Sie die Lizenzbedingungen von Python und ffmpeg (das Installationsprogramm akzeptiert sie für Sie).' '  • Al continuar, aceptas las condiciones de uso de Python y ffmpeg (el instalador las acepta por ti).' '  • En continuant, vous acceptez les conditions d''utilisation de Python et de ffmpeg (le programme d''installation les accepte pour vous).'
    Diz '  • Atalhos: "TrailCam Cut" na área de trabalho e no menu Iniciar, e "Atualizar TrailCam Cut" no menu Iniciar.' '  • Shortcuts: "TrailCam Cut" on the desktop and in the Start menu, and "Update TrailCam Cut" in the Start menu.' '  • Verknüpfungen: "TrailCam Cut" auf dem Desktop und im Startmenü sowie "TrailCam Cut aktualisieren" im Startmenü.' '  • Accesos directos: "TrailCam Cut" en el escritorio y en el menú Inicio, y "Actualizar TrailCam Cut" en el menú Inicio.' '  • Raccourcis : "TrailCam Cut" sur le bureau et dans le menu Démarrer, et "Mettre à jour TrailCam Cut" dans le menu Démarrer.'
    Diz '  • Uma anotação no registro do Windows com a pasta instalada (HKCU\Software\Triagem e Cortes, o nome antigo do programa).' '  • An entry in the Windows registry with the installed folder (HKCU\Software\Triagem e Cortes, the program''s old name).' '  • Ein Eintrag in der Windows-Registry mit dem Installationsordner (HKCU\Software\Triagem e Cortes, der alte Programmname).' '  • Una anotación en el registro de Windows con la carpeta instalada (HKCU\Software\Triagem e Cortes, el nombre antiguo del programa).' '  • Une entrée dans le registre de Windows avec le dossier installé (HKCU\Software\Triagem e Cortes, l''ancien nom du programme).'
    Diz '  • Seus vídeos ficam no seu computador, o programa não os envia. A internet só é usada para instalar, atualizar e ver se saiu versão nova.' '  • Your videos stay on your computer; the program does not send them anywhere. The internet is only used to install, update and check for a new version.' '  • Ihre Videos bleiben auf Ihrem Computer, das Programm sendet sie nicht. Das Internet wird nur zum Installieren, Aktualisieren und zur Suche nach einer neuen Version genutzt.' '  • Tus videos se quedan en tu equipo, el programa no los envía. Internet solo se usa para instalar, actualizar y ver si hay una versión nueva.' '  • Vos vidéos restent sur votre ordinateur, le programme ne les envoie pas. Internet sert seulement à installer, à mettre à jour et à voir si une nouvelle version est sortie.'
    Diz '  • Os originais nunca são alterados: tudo vai para uma pasta nova (Registros), dentro da pasta dos vídeos.' '  • The originals are never changed: everything goes into a new folder (Records) inside the videos folder.' '  • Die Originale werden nie verändert: Alles landet in einem neuen Ordner (Aufnahmen) im Videoordner.' '  • Los originales nunca se modifican: todo va a una carpeta nueva (Registros), dentro de la carpeta de los videos.' '  • Les originaux ne sont jamais modifiés : tout va dans un nouveau dossier (Enregistrements), à l''intérieur du dossier des vidéos.'
    Diz '  • Para desinstalar: apague a pasta do programa e os atalhos. Python e ffmpeg saem em Configurações > Aplicativos.' '  • To uninstall: delete the program folder and the shortcuts. Python and ffmpeg are removed in Settings > Apps.' '  • Zum Deinstallieren: Programmordner und Verknüpfungen löschen. Python und ffmpeg entfernen Sie unter Einstellungen > Apps.' '  • Para desinstalar: borra la carpeta del programa y los accesos directos. Python y ffmpeg se quitan en Configuración > Aplicaciones.' '  • Pour désinstaller : supprimez le dossier du programme et les raccourcis. Python et ffmpeg se retirent dans Paramètres > Applications.'
    Write-Host ''
    if (-not (Pergunta 'Continuar?' 'Continue?' 'Fortfahren?' '¿Continuar?' 'Continuer ?')) { Diz 'Cancelado. Nada foi instalado.' 'Cancelled. Nothing was installed.' 'Abgebrochen. Es wurde nichts installiert.' 'Cancelado. No se instaló nada.' 'Annulé. Rien n''a été installé.'; return }
    $querIA = QuerIA $ia $PASTA   # pergunta agora, para o resto correr sem esperar ninguém

    # ------------------------------------------------------------------------------------------- 2. programas de apoio
    AtualizaPath
    if (-not $env:TEC_SEM_PROGRAMAS) {
        Titulo '1/3  Python 3.13 — a linguagem do programa' '1/3  Python 3.13 — the program language' '1/3  Python 3.13 — die Sprache des Programms' '1/3  Python 3.13 — el lenguaje del programa' '1/3  Python 3.13 — le langage du programme'
        if (VersaoPy) { Ok "já instalado ($(VersaoPy))" "already installed ($(VersaoPy))" "schon installiert ($(VersaoPy))" "ya instalado ($(VersaoPy))" "déjà installé ($(VersaoPy))" }
        else {
            Diz 'Baixando e instalando o Python 3.13 (python.org)…' 'Downloading and installing Python 3.13 (python.org)…' 'Python 3.13 wird heruntergeladen und installiert (python.org)…' 'Descargando e instalando Python 3.13 (python.org)…' 'Téléchargement et installation de Python 3.13 (python.org)…'
            InstalaComWinget 'Python.Python.3.13' 'Python 3.13' '--scope user' { [bool](VersaoPy) }
            if (-not (VersaoPy)) { Para 'O Python 3.13 não ficou disponível. Feche esta janela, abra outra e cole o comando de novo.' 'Python 3.13 is not available yet. Close this window, open a new one and paste the command again.' 'Python 3.13 ist noch nicht verfügbar. Schließen Sie dieses Fenster, öffnen Sie ein neues und fügen Sie den Befehl erneut ein.' 'Python 3.13 todavía no está disponible. Cierra esta ventana, abre otra y pega el comando de nuevo.' 'Python 3.13 n''est pas encore disponible. Fermez cette fenêtre, ouvrez-en une autre et collez de nouveau la commande.' }
            Ok "instalado ($(VersaoPy))" "installed ($(VersaoPy))" "installiert ($(VersaoPy))" "instalado ($(VersaoPy))" "installé ($(VersaoPy))"
        }

        Titulo '2/3  ffmpeg — corta, junta e mede o áudio' '2/3  ffmpeg — cuts, joins and measures the audio' '2/3  ffmpeg — schneidet, verbindet und misst den Ton' '2/3  ffmpeg — corta, une y mide el audio' '2/3  ffmpeg — coupe, réunit et mesure le son'
        if ((Tem 'ffmpeg') -and (Tem 'ffprobe')) { Ok 'já instalado' 'already installed' 'schon installiert' 'ya instalado' 'déjà installé' }
        else {
            Diz 'Baixando e instalando o ffmpeg (gyan.dev)…' 'Downloading and installing ffmpeg (gyan.dev)…' 'ffmpeg wird heruntergeladen und installiert (gyan.dev)…' 'Descargando e instalando ffmpeg (gyan.dev)…' 'Téléchargement et installation de ffmpeg (gyan.dev)…'
            InstalaComWinget 'Gyan.FFmpeg' 'ffmpeg' '' { (Tem 'ffmpeg') -and (Tem 'ffprobe') }
            if (-not ((Tem 'ffmpeg') -and (Tem 'ffprobe'))) { Para 'O ffmpeg não ficou disponível. Feche esta janela, abra outra e cole o comando de novo.' 'ffmpeg is not available yet. Close this window, open a new one and paste the command again.' 'ffmpeg ist noch nicht verfügbar. Schließen Sie dieses Fenster, öffnen Sie ein neues und fügen Sie den Befehl erneut ein.' 'ffmpeg todavía no está disponible. Cierra esta ventana, abre otra y pega el comando de nuevo.' 'ffmpeg n''est pas encore disponible. Fermez cette fenêtre, ouvrez-en une autre et collez de nouveau la commande.' }
            Ok 'instalado' 'installed' 'installiert' 'instalado' 'installé'
        }
    }

    # ------------------------------------------------------------------------------------------- 3. o programa
    Titulo '3/3  TrailCam Cut — o programa' '3/3  TrailCam Cut — the program' '3/3  TrailCam Cut — das Programm' '3/3  TrailCam Cut — el programa' '3/3  TrailCam Cut — le programme'
    $tmp = Join-Path $env:TEMP ('triagem-e-cortes-' + [guid]::NewGuid().ToString('N').Substring(0, 8))
    New-Item -ItemType Directory -Force $tmp | Out-Null
    $zip = Join-Path $tmp 'triagem-e-cortes.zip'
    if ($env:TEC_ZIP) { Copy-Item $env:TEC_ZIP $zip }
    else {
        Diz 'Baixando do GitHub…' 'Downloading from GitHub…' 'Download von GitHub…' 'Descargando de GitHub…' 'Téléchargement depuis GitHub…'
        try { Invoke-WebRequest $URL_ZIP -OutFile $zip -UseBasicParsing }
        catch { Para 'Não consegui baixar o programa. Confira a internet e tente de novo.' "I couldn't download the program. Check the internet connection and try again." 'Das Programm konnte nicht heruntergeladen werden. Prüfen Sie die Internetverbindung und versuchen Sie es erneut.' 'No se pudo descargar el programa. Revisa la conexión a internet e inténtalo de nuevo.' 'Impossible de télécharger le programme. Vérifiez la connexion internet et réessayez.' }
    }
    if (-not $env:TEC_ZIP) {   # o zip baixado precisa ter a impressão digital (SHA-256) que o versao.json anuncia
        $esperado = ([string]$nova.zip_sha256).Trim().ToLower()
        $real = (Get-FileHash -LiteralPath $zip -Algorithm SHA256).Hash.ToLower()
        if ($esperado -notmatch '^[0-9a-f]{64}$' -or $esperado -ne $real) { Para 'O pacote baixado não confere com a impressão digital publicada. Nada foi instalado. Tente de novo mais tarde.' 'The downloaded package does not match the published fingerprint. Nothing was installed. Try again later.' 'Das heruntergeladene Paket stimmt nicht mit dem veröffentlichten Fingerabdruck überein. Es wurde nichts installiert. Versuchen Sie es später erneut.' 'El paquete descargado no coincide con la huella digital publicada. No se instaló nada. Inténtalo de nuevo más tarde.' 'Le paquet téléchargé ne correspond pas à l''empreinte publiée. Rien n''a été installé. Réessayez plus tard.' }
    }
    $novoDir = Join-Path $tmp 'novo'
    Diz 'Abrindo o pacote…' 'Unpacking…' 'Entpacken…' 'Abriendo el paquete…' 'Ouverture du paquet…'
    Add-Type -AssemblyName System.IO.Compression.FileSystem
    [IO.Compression.ZipFile]::ExtractToDirectory($zip, $novoDir)
    $manNovo = Get-Content (Join-Path $novoDir 'manifesto.json') -Raw -Encoding UTF8 | ConvertFrom-Json
    $arqNovos = @($manNovo.arquivos.PSObject.Properties.Name)
    # os nomes do manifesto precisam ficar DENTRO da pasta do programa (nada de "..", caminho absoluto ou unidade)
    function CaminhoSeguro($base, $rel) {
        if (-not $rel -or [IO.Path]::IsPathRooted($rel) -or $rel -match '(^|[\\/])\.\.([\\/]|$)' -or $rel -match '[:*?"<>|]') { return $false }
        $b = [IO.Path]::GetFullPath($base).TrimEnd('\') + '\'
        return [IO.Path]::GetFullPath((Join-Path $base $rel)).StartsWith($b, [StringComparison]::OrdinalIgnoreCase)
    }
    foreach ($f in $arqNovos) {
        if (-not (CaminhoSeguro $novoDir $f) -or -not (CaminhoSeguro $PASTA $f)) { Para "Pacote com nome de arquivo inválido ($f). Nada foi instalado." "Package with an invalid file name ($f). Nothing was installed." "Paket mit ungültigem Dateinamen ($f). Es wurde nichts installiert." "Paquete con un nombre de archivo no válido ($f). No se instaló nada." "Paquet avec un nom de fichier non valide ($f). Rien n'a été installé." }
    }
    # confere a impressão digital de cada arquivo (download incompleto ou estragado = para antes de mexer em algo)
    $sha = [Security.Cryptography.SHA256]::Create()
    foreach ($f in $arqNovos) {
        if ($f -eq 'manifesto.json') { continue }
        $p = Join-Path $novoDir $f
        if (-not (Test-Path -LiteralPath $p)) { Para "Pacote incompleto (falta $f). Tente de novo." "Incomplete package ($f is missing). Try again." "Unvollständiges Paket ($f fehlt). Versuchen Sie es erneut." "Paquete incompleto (falta $f). Inténtalo de nuevo." "Paquet incomplet ($f manque). Réessayez." }
        $h = -join ($sha.ComputeHash([IO.File]::ReadAllBytes($p)) | ForEach-Object { $_.ToString('x2') })
        if ($h -ne $manNovo.arquivos.$f) { Para "Pacote estragado ($f). Tente de novo." "Damaged package ($f). Try again." "Beschädigtes Paket ($f). Versuchen Sie es erneut." "Paquete dañado ($f). Inténtalo de nuevo." "Paquet abîmé ($f). Réessayez." }
    }
    Ok "pacote conferido ($($arqNovos.Count) arquivos, versão $($manNovo.versao))" "package checked ($($arqNovos.Count) files, version $($manNovo.versao))" "Paket geprüft ($($arqNovos.Count) Dateien, Version $($manNovo.versao))" "paquete comprobado ($($arqNovos.Count) archivos, versión $($manNovo.versao))" "paquet vérifié ($($arqNovos.Count) fichiers, version $($manNovo.versao))"

    New-Item -ItemType Directory -Force $PASTA | Out-Null
    $manVelhoP = Join-Path $PASTA 'manifesto.json'
    $arqVelhos = @()
    if (Test-Path $manVelhoP) { try { $arqVelhos = @((Get-Content $manVelhoP -Raw -Encoding UTF8 | ConvertFrom-Json).arquivos.PSObject.Properties.Name) } catch {} }
    # (o Python já leu os arquivos ao ligar: trocar enquanto o programa está aberto é seguro; a versão nova vale na próxima abertura)
    Diz 'Copiando os arquivos do programa…' 'Copying the program files…' 'Programmdateien werden kopiert…' 'Copiando los archivos del programa…' 'Copie des fichiers du programme…'
    # Guarda antes uma cópia dos arquivos em uso: se um deles não puder ser trocado (preso por outro programa, disco cheio), tudo volta ao que era. O versao.json
    # é o último: se faltar energia no meio, o programa continua se dizendo na versão antiga, e atualizar de novo conserta. Só cópias simples, de propósito:
    # renomear os arquivos um a um fez um antivírus (Kaspersky) barrar o instalador.
    $ordem = @($arqNovos | Where-Object { $_ -notin 'manifesto.json', 'versao.json' }) + 'manifesto.json' + @($arqNovos | Where-Object { $_ -eq 'versao.json' })
    $antes = Join-Path $tmp 'antes'; $trocados = New-Object 'System.Collections.Generic.List[string]'
    function Copia([string]$de, [string]$para) { New-Item -ItemType Directory -Force (Split-Path $para) | Out-Null; Copy-Item -LiteralPath $de -Destination $para -Force -ErrorAction Stop }
    try {
        foreach ($f in $ordem) { $dst = Join-Path $PASTA $f; if (Test-Path -LiteralPath $dst) { Copia $dst (Join-Path $antes $f) } }
        foreach ($f in $ordem) { $trocados.Add($f); Copia (Join-Path $novoDir $f) (Join-Path $PASTA $f) }
    } catch {
        $porque = $_.Exception.Message
        foreach ($f in $trocados) {
            $dst = Join-Path $PASTA $f; $a = Join-Path $antes $f
            try { if (Test-Path -LiteralPath $a) { Copia $a $dst } elseif (Test-Path -LiteralPath $dst) { Remove-Item -LiteralPath $dst -Force -ErrorAction Stop } } catch {}
        }
        Write-Host "   $porque" -ForegroundColor DarkGray
        Para 'Não consegui trocar os arquivos do programa. O que você já tinha continua como estava. Feche o TrailCam Cut e tente de novo.' 'I couldn''t replace the program files. What you already had is unchanged. Close TrailCam Cut and try again.' 'Die Programmdateien konnten nicht ersetzt werden. Was Sie schon hatten, ist unverändert. Schließen Sie TrailCam Cut und versuchen Sie es erneut.' 'No se pudieron reemplazar los archivos del programa. Lo que ya tenías sigue igual. Cierra TrailCam Cut e inténtalo de nuevo.' 'Impossible de remplacer les fichiers du programme. Ce que vous aviez déjà n''a pas changé. Fermez TrailCam Cut et réessayez.'
    }
    # arquivos que a versão nova não tem mais (só os que vieram com o programa)
    $setNovos = New-Object 'System.Collections.Generic.HashSet[string]' (, [string[]]$arqNovos)
    foreach ($f in $arqVelhos) {
        if (-not $setNovos.Contains($f) -and (CaminhoSeguro $PASTA $f)) {
            $p = Join-Path $PASTA $f
            if (Test-Path -LiteralPath $p) { Remove-Item -LiteralPath $p -Force }
        }
    }
    ProtegePasta $PASTA
    if (-not $env:TEC_PASTA) { if (-not (Test-Path $REG)) { New-Item -Path $REG -Force | Out-Null }; Set-ItemProperty -Path $REG -Name 'Pasta' -Value $PASTA }   # recriar a chave apagaria o "não" à detecção de animais
    Remove-Item -Recurse -Force $tmp -ErrorAction SilentlyContinue
    Ok "programa na pasta $PASTA" "program in $PASTA" "Programm im Ordner $PASTA" "programa en la carpeta $PASTA" "programme dans le dossier $PASTA"

    if ($querIA) {
        Titulo 'Detecção de animais (opcional)' 'Animal detection (optional)' 'Tiererkennung (optional)' 'Detección de animales (opcional)' 'Détection des animaux (facultatif)'
        InstalaIA $ia $PASTA
    }

    # ------------------------------------------------------------------------------------------- 4. atalhos
    $abrir = Join-Path $PASTA 'Abrir TrailCam Cut.bat'
    $icone = Join-Path $PASTA 'static\trailcut.ico'
    $atualizar = Join-Path $PASTA 'Atualizar TrailCam Cut.bat'
    Set-Content -LiteralPath $atualizar -Encoding ASCII -Value @(
        '@echo off', 'title Atualizar TrailCam Cut',
        "powershell -NoProfile -ExecutionPolicy Bypass -Command `"$COMANDO`"", 'pause')
    if (-not $env:TEC_SEM_ATALHOS) {
        $sh = New-Object -ComObject WScript.Shell
        # nomes que o programa já teve: tira os atalhos e o arquivo de atualizar com o nome antigo
        foreach ($velho in 'Triagem e Cortes', 'Trailcut') {
            Remove-Item -LiteralPath (Join-Path ([Environment]::GetFolderPath('Desktop')) ($velho + '.lnk')) -Force -ErrorAction SilentlyContinue
            Remove-Item -LiteralPath (Join-Path ([Environment]::GetFolderPath('Programs')) $velho) -Recurse -Force -ErrorAction SilentlyContinue
            Remove-Item -LiteralPath (Join-Path $PASTA ('Atualizar ' + $velho + '.bat')) -Force -ErrorAction SilentlyContinue
        }
        $menu = Join-Path ([Environment]::GetFolderPath('Programs')) $NOME
        New-Item -ItemType Directory -Force $menu | Out-Null
        # trocou de idioma: o atalho de atualizar no idioma antigo sai, para não ficarem dois
        foreach ($velho in 'Atualizar TrailCam Cut', 'Update TrailCam Cut', 'TrailCam Cut aktualisieren', 'Actualizar TrailCam Cut', 'Mettre à jour TrailCam Cut') {
            Remove-Item -LiteralPath (Join-Path $menu ($velho + '.lnk')) -Force -ErrorAction SilentlyContinue
        }
        $pyw = (Get-Command 'pyw.exe' -ErrorAction SilentlyContinue | Select-Object -First 1).Source
        foreach ($l in @(@([Environment]::GetFolderPath('Desktop'), $NOME, $true),
                         @($menu, $NOME, $true),
                         @($menu, (T 'Atualizar TrailCam Cut' 'Update TrailCam Cut' 'TrailCam Cut aktualisieren' 'Actualizar TrailCam Cut' 'Mettre à jour TrailCam Cut'), $false))) {
            $k = $sh.CreateShortcut((Join-Path $l[0] ($l[1] + '.lnk')))
            if ($l[2] -and $pyw) {   # abre o programa com o terminal à vista (fechar o terminal fecha o programa)
                $k.TargetPath = $pyw; $k.Arguments = '-3.13 "abrir.pyw"'
            } elseif ($l[2]) { $k.TargetPath = $abrir } else { $k.TargetPath = $atualizar }
            $k.WorkingDirectory = $PASTA; $k.IconLocation = $icone; $k.Save()
        }
        Ok 'atalho "TrailCam Cut" na área de trabalho e no menu Iniciar' '"TrailCam Cut" shortcut on the desktop and in the Start menu' 'Verknüpfung "TrailCam Cut" auf dem Desktop und im Startmenü' 'acceso directo "TrailCam Cut" en el escritorio y en el menú Inicio' 'raccourci "TrailCam Cut" sur le bureau et dans le menu Démarrer'
    }

    # ------------------------------------------------------------------------------------------- pronto
    Write-Host ''
    Linha
    Write-Host ('   ' + (T "PRONTO! TrailCam Cut $($manNovo.versao) instalado." "DONE! TrailCam Cut $($manNovo.versao) installed." "FERTIG! TrailCam Cut $($manNovo.versao) ist installiert." "¡LISTO! TrailCam Cut $($manNovo.versao) instalado." "TERMINÉ ! TrailCam Cut $($manNovo.versao) est installé.")) -ForegroundColor Green
    Linha
    Diz 'Para abrir: dois cliques em "TrailCam Cut" na área de trabalho.' 'To open: double-click "TrailCam Cut" on the desktop.' 'Zum Öffnen: Doppelklick auf "TrailCam Cut" auf dem Desktop.' 'Para abrirlo: doble clic en "TrailCam Cut" en el escritorio.' 'Pour l''ouvrir : double-cliquez sur "TrailCam Cut" sur le bureau.'
    Diz 'Junto abre uma janela de terminal: deixe-a aberta enquanto usa. Fechar essa janela fecha o programa.' 'A terminal window opens with it: keep it open while you use the program. Closing that window closes the program.' 'Dabei öffnet sich ein Terminalfenster: Lassen Sie es offen, solange Sie das Programm benutzen. Wird es geschlossen, endet das Programm.' 'También se abre una ventana de terminal: déjala abierta mientras lo usas. Si la cierras, se cierra el programa.' 'Une fenêtre de terminal s''ouvre en même temps : laissez-la ouverte pendant l''utilisation. La fermer ferme le programme.'
    Diz 'Para atualizar: quando sair versão nova, o próprio programa avisa e mostra o botão "Atualizar".' 'To update: when a new version comes out, the program itself tells you and shows the "Update" button.' 'Zum Aktualisieren: Erscheint eine neue Version, meldet es das Programm selbst und zeigt die Schaltfläche "Aktualisieren".' 'Para actualizar: cuando salga una versión nueva, el propio programa te avisa y muestra el botón "Actualizar".' 'Pour mettre à jour : quand une nouvelle version sort, le programme vous prévient et affiche le bouton "Mettre à jour".'
    if (-not $SEM_PERGUNTAS -and (Pergunta 'Abrir o programa agora?' 'Open the program now?' 'Programm jetzt öffnen?' '¿Abrir el programa ahora?' 'Ouvrir le programme maintenant ?')) { Start-Process $abrir -WorkingDirectory $PASTA }
}
catch {
    if ($_.Exception.Message -ne 'parou') {
        Write-Host ''
        Write-Host ('   X   ' + (T 'Erro inesperado: ' 'Unexpected error: ' 'Unerwarteter Fehler: ' 'Error inesperado: ' 'Erreur inattendue : ') + $_.Exception.Message) -ForegroundColor Red
        Write-Host ('   ' + (T 'Nada do que você já tinha foi apagado. Mande uma foto desta tela para quem te passou o programa.' 'Nothing you already had was deleted. Send a picture of this screen to whoever gave you the program.' 'Es wurde nichts gelöscht. Senden Sie ein Foto dieses Bildschirms an die Person, die Ihnen das Programm gegeben hat.' 'No se borró nada de lo que ya tenías. Envía una foto de esta pantalla a quien te pasó el programa.' 'Rien de ce que vous aviez déjà n''a été supprimé. Envoyez une photo de cet écran à la personne qui vous a donné le programme.')) -ForegroundColor DarkYellow
    }
}
