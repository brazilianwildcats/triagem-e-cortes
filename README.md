<p align="center"><img src="icone.png" alt="Trailcut" width="96" height="96"></p>

<h1 align="center">Trailcut</h1>

<p align="center">
  <b>Português</b> · <a href="#english">English</a> · <a href="#deutsch">Deutsch</a>
</p>

---

## Português

**Trailcut** é um programa para Windows que organiza e corta os vídeos de uma câmera de trilha (armadilha fotográfica). Você abre a pasta de uma retirada, vê todos os registros em ordem de gravação, decide o que aproveitar e o que descartar, marca o trecho em que o animal aparece e o programa gera os cortes.

**Demonstração online (sem instalar nada):** https://brazilianwildcats.github.io/triagem-e-cortes-demo/

### O que ele faz

- Mostra os registros da pasta em cartões com miniatura e um player para assistir e marcar o início e o fim do animal.
- Para cada registro: **Aproveitar** ou **Descartar** (com o motivo). Sem trecho marcado, o vídeo inteiro é aproveitado.
- **Cortes individuais**, um arquivo por vídeo, com o nome original. Dois trechos do mesmo vídeo saem em um só arquivo.
- **Sequência única**: todos os cortes juntos em um só vídeo. Registros em que você aparece podem ficar de fora da sequência e seguir só nos cortes.
- **Manter o áudio original**: só recorta, sem recodificar. Vídeo e áudio ficam idênticos aos do original (mesmo codec, bitrate e especificações).
- **Reforçar o áudio**: mede cada vídeo e ajusta o volume pelo mesmo cálculo do Editor Trail Cam (alvo de −30 LUFS, um ganho fixo por vídeo, sem compressor). O vídeo é copiado direto e só o áudio é refeito.
- Os arquivos cortados mantêm as **etiquetas internas e a data do arquivo original**.
- **Descartados** copiados para uma pasta, com uma lista.
- O andamento fica salvo em `triagem.json` dentro da pasta Registros: você pode fechar e continuar depois.
- Os **originais nunca são alterados, movidos ou apagados**. Tudo vai para a pasta *Registros*, dentro da pasta dos vídeos.
- Em português, inglês e alemão (a pasta Registros e os nomes dos arquivos seguem o idioma da tela).

### O que será instalado no seu computador

Só o que faltar, tudo das páginas oficiais e sem precisar de administrador:

| Programa | Para que serve | Tamanho |
|---|---|---|
| **Python 3.13** | a linguagem em que o programa é escrito | 29,9 MB (instalador do Python 3.13.17) |
| **ffmpeg** (com ffprobe) | corta, junta e mede o áudio dos vídeos | 264,3 MB (ffmpeg 9.1, versão completa) |
| **Trailcut** | o programa, em `C:\Trailcut` | 105,3 KB (107.787 bytes) |

Também são criados atalhos na área de trabalho e no menu Iniciar, e uma anotação no registro do Windows com a pasta instalada. Espaço livre recomendado em disco: 1 GB. Tamanhos conferidos em 21/12/2026; o Python e o ffmpeg mudam quando saem versões novas.

### Como instalar

Abra o **PowerShell** (menu Iniciar, digite *PowerShell*) e cole a linha abaixo:

```powershell
irm https://raw.githubusercontent.com/brazilianwildcats/triagem-e-cortes/main/instalar.ps1 | iex
```

O instalador pergunta o idioma, explica cada passo e só continua quando você confirmar. Ao terminar, use o atalho **Trailcut** na área de trabalho.

### Como atualizar

Cole a mesma linha de novo, ou use **Atualizar Trailcut** no menu Iniciar. O instalador mostra o que mudou e troca só os arquivos do programa.

### Como desinstalar

Apague a pasta `C:\Trailcut` (ou `C:\Triagem e Cortes`, se você instalou antes de o nome mudar) e os atalhos. O Python e o ffmpeg saem em *Configurações > Aplicativos*.

### Privacidade

Seus vídeos ficam no seu computador. O programa não os envia para lugar nenhum. A internet é usada só para instalar e para ver se saiu versão nova.

---

## English

**Trailcut** is a Windows program that sorts and cuts the videos from a trail camera (camera trap). Open the folder of a camera pickup, see every record in recording order, decide what to keep and what to discard, mark the part where the animal appears and the program makes the cuts.

**Online demo (nothing to install):** https://brazilianwildcats.github.io/triagem-e-cortes-demo/

### What it does

- Shows the folder's records as cards with a thumbnail and a player to watch and mark where the animal starts and ends.
- For each record: **Keep** or **Discard** (with a reason). With no part marked, the whole video is kept.
- **Individual cuts**, one file per video, with the original name. Two parts of the same video come out as one file.
- **Single sequence**: all the cuts joined into one video. Records where you appear can be left out of the sequence and go only into the cuts.
- **Keep the original audio**: it only trims, without re-encoding. Video and audio stay identical to the original (same codec, bitrate and specifications).
- **Boost the audio**: measures each video and adjusts the volume with the same calculation as Editor Trail Cam (target −30 LUFS, one fixed gain per video, no compressor). The video is copied directly and only the audio is rebuilt.
- Cut files keep the **internal tags and the date of the original file**.
- **Discarded** videos are copied to a folder, with a list.
- Your progress is saved in `triage.json` inside the Records folder, so you can close the program and continue later.
- The **originals are never changed, moved or deleted**. Everything goes into the *Records* folder inside the videos folder.
- In Portuguese, English and German (the Records folder and file names follow the screen language).

### What will be installed on your computer

Only what is missing, all from the official sources and without administrator rights:

| Program | What it is for | Size |
|---|---|---|
| **Python 3.13** | the language the program is written in | 29.9 MB (Python 3.13.17 installer) |
| **ffmpeg** (with ffprobe) | cuts, joins and measures the audio of the videos | 264.3 MB (ffmpeg 9.1, full build) |
| **Trailcut** | the program, in `C:\Trailcut` | 105.3 KB (107,787 bytes) |

Shortcuts are created on the desktop and in the Start menu, and a registry entry records the installed folder. Recommended free disk space: 1 GB. Sizes checked on 2026-12-21; Python and ffmpeg change when new versions come out.

### How to install

Open **PowerShell** (Start menu, type *PowerShell*) and paste the line below:

```powershell
irm https://raw.githubusercontent.com/brazilianwildcats/triagem-e-cortes/main/instalar.ps1 | iex
```

The installer asks for the language, explains each step and only continues when you confirm. When it finishes, use the **Trailcut** shortcut on the desktop.

### How to update

Paste the same line again, or use **Update Trailcut** in the Start menu. The installer shows what changed and replaces only the program files.

### How to uninstall

Delete the `C:\Trailcut` folder (or `C:\Triagem e Cortes`, if you installed before the name changed) and the shortcuts. Python and ffmpeg are removed in *Settings > Apps*.

### Privacy

Your videos stay on your computer. The program does not send them anywhere. The internet is used only to install and to check for a new version.

---

## Deutsch

**Trailcut** ist ein Windows-Programm, das die Videos einer Wildkamera (Fotofalle) sortiert und schneidet. Sie öffnen den Ordner einer Kameraabholung, sehen alle Aufnahmen in Aufnahmereihenfolge, entscheiden, was behalten und was verworfen wird, markieren den Abschnitt, in dem das Tier zu sehen ist, und das Programm erstellt die Schnitte.

**Online-Demo (ohne Installation):** https://brazilianwildcats.github.io/triagem-e-cortes-demo/

### Was es macht

- Zeigt die Aufnahmen des Ordners als Karten mit Vorschaubild und einem Player, um Anfang und Ende des Tieres anzusehen und zu markieren.
- Für jede Aufnahme: **Behalten** oder **Verwerfen** (mit Grund). Ohne markierten Abschnitt wird das ganze Video behalten.
- **Einzelne Schnitte**, eine Datei pro Video, mit dem Originalnamen. Zwei Abschnitte desselben Videos werden zu einer Datei.
- **Einzelne Sequenz**: alle Schnitte in einem Video zusammengefügt. Aufnahmen, in denen Sie selbst zu sehen sind, können aus der Sequenz herausbleiben und nur in den Schnitten landen.
- **Originalton behalten**: es wird nur geschnitten, ohne Neukodierung. Video und Ton bleiben identisch mit dem Original (gleicher Codec, gleiche Bitrate und Spezifikationen).
- **Ton verstärken**: misst jedes Video und passt die Lautstärke mit derselben Berechnung wie Editor Trail Cam an (Ziel −30 LUFS, ein fester Gewinn pro Video, ohne Kompressor). Das Video wird direkt kopiert, nur der Ton wird neu erzeugt.
- Die geschnittenen Dateien behalten die **internen Tags und das Datum der Originaldatei**.
- **Verworfene** Videos werden in einen Ordner kopiert, mit einer Liste.
- Der Fortschritt wird in `Triage.json` im Ordner Aufnahmen gespeichert, sodass Sie später weitermachen können.
- Die **Originale werden nie verändert, verschoben oder gelöscht**. Alles landet im Ordner *Aufnahmen* im Videoordner.
- Auf Portugiesisch, Englisch und Deutsch (der Ordner Aufnahmen und die Dateinamen folgen der Sprache der Oberfläche).

### Was auf Ihrem Computer installiert wird

Nur, was fehlt, alles von den offiziellen Seiten und ohne Administratorrechte:

| Programm | Wofür | Größe |
|---|---|---|
| **Python 3.13** | die Sprache, in der das Programm geschrieben ist | 29,9 MB (Installer von Python 3.13.17) |
| **ffmpeg** (mit ffprobe) | schneidet, verbindet und misst den Ton der Videos | 264,3 MB (ffmpeg 9.1, Vollversion) |
| **Trailcut** | das Programm, in `C:\Trailcut` | 105,3 KB (107.787 Bytes) |

Es werden Verknüpfungen auf dem Desktop und im Startmenü angelegt, und ein Registry-Eintrag merkt sich den Installationsordner. Empfohlener freier Speicherplatz: 1 GB. Größen geprüft am 21.12.2026; Python und ffmpeg ändern sich, wenn neue Versionen erscheinen.

### So installieren Sie

Öffnen Sie **PowerShell** (Startmenü, *PowerShell* eingeben) und fügen Sie diese Zeile ein:

```powershell
irm https://raw.githubusercontent.com/brazilianwildcats/triagem-e-cortes/main/instalar.ps1 | iex
```

Das Installationsprogramm fragt nach der Sprache, erklärt jeden Schritt und macht erst nach Ihrer Bestätigung weiter. Danach starten Sie das Programm über die Verknüpfung **Trailcut** auf dem Desktop.

### So aktualisieren Sie

Fügen Sie dieselbe Zeile erneut ein oder nutzen Sie im Startmenü **Trailcut aktualisieren**. Das Installationsprogramm zeigt, was neu ist, und ersetzt nur die Programmdateien.

### So deinstallieren Sie

Löschen Sie den Ordner `C:\Trailcut` (oder `C:\Triagem e Cortes`, wenn Sie vor der Namensänderung installiert haben) und die Verknüpfungen. Python und ffmpeg entfernen Sie unter *Einstellungen > Apps*.

### Datenschutz

Ihre Videos bleiben auf Ihrem Computer. Das Programm sendet sie nirgendwohin. Das Internet wird nur zur Installation und zur Suche nach einer neuen Version genutzt.
