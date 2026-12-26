<p align="center"><img src="icone.png" alt="TrailCam Cut" width="96" height="96"></p>

<h1 align="center">TrailCam Cut</h1>

<p align="center">
  <b>Português</b> · <a href="#english">English</a> · <a href="#deutsch">Deutsch</a>
</p>

<p align="center">
  Feito por · Made by · Entwickelt von <b>@brazilianwildcats</b><br>
  <a href="https://www.youtube.com/@brazilianwildcats">YouTube</a> · <a href="https://www.instagram.com/brazilianwildcats/">Instagram</a>
</p>

---

## Português

**TrailCam Cut** é um programa para Windows que organiza e corta os vídeos de uma câmera de trilha (armadilha fotográfica).

> **⚠ Versão beta.** O programa está em fase de desenvolvimento acelerado e muda com frequência. Encontrou um erro (bug) ou tem uma sugestão? Por favor, [avise aqui](https://github.com/brazilianwildcats/triagem-e-cortes/issues/new) para que seja corrigido.

**Demonstração online (sem instalar nada):** https://brazilianwildcats.github.io/triagem-e-cortes-demo/

### O que ele faz

1. **Abra a pasta** com os vídeos. Os registros aparecem em ordem de gravação.
2. **Escolha** o que aproveitar e o que descartar, e marque o trecho em que o animal aparece.
3. **Exporte**: um corte por vídeo, todos os cortes juntos em um só vídeo, ou os dois. Se quiser, o programa também reforça o áudio.

- Os **originais nunca são alterados, movidos ou apagados**: tudo vai para a pasta nova *Registros*, dentro da pasta dos vídeos.
- A imagem **não perde qualidade**: é copiada, não recodificada. A data e as etiquetas internas do original são mantidas.
- As escolhas ficam salvas: você pode fechar e continuar depois.
- Em português, inglês e alemão, com tema claro ou escuro.

### O que será instalado no seu computador

Só o que faltar, tudo das páginas oficiais e sem precisar de administrador:

| Programa | Para que serve | Tamanho |
|---|---|---|
| **Python 3.13** | a linguagem em que o programa é escrito | 29,9 MB (instalador do Python 3.13.17) |
| **ffmpeg** (com ffprobe) | corta, junta e mede o áudio dos vídeos | 264,3 MB (ffmpeg 9.1, versão completa) |
| **TrailCam Cut** | o programa, em `C:\TrailCam Cut` | 170,7 KB (174.827 bytes) |

Também são criados atalhos (**TrailCam Cut** na área de trabalho e no menu Iniciar, **Atualizar TrailCam Cut** no menu Iniciar) e uma anotação no registro do Windows com a pasta instalada. Espaço livre recomendado em disco: 1 GB. Tamanhos conferidos em 21/12/2026; o Python e o ffmpeg mudam quando saem versões novas.

### Como instalar

Abra o **PowerShell** (menu Iniciar, digite *PowerShell*) e cole a linha abaixo:

```powershell
irm https://raw.githubusercontent.com/brazilianwildcats/triagem-e-cortes/main/instalar.ps1 | iex
```

O instalador pergunta o idioma, explica cada passo e só continua quando você confirmar. Ao terminar, use o atalho **TrailCam Cut** na área de trabalho. O programa abre no navegador, junto com uma janela de terminal: fechar essa janela fecha o programa.

### Como atualizar

O programa avisa quando sai versão nova, com o botão **Atualizar**. Você também pode usar **Atualizar TrailCam Cut** no menu Iniciar ou colar a mesma linha de novo. O instalador mostra o que mudou e troca só os arquivos do programa.

### Como desinstalar

Apague a pasta `C:\TrailCam Cut` (ou `C:\Trailcut` ou `C:\Triagem e Cortes`, se você instalou antes de o nome mudar) e os atalhos. O Python e o ffmpeg saem em *Configurações > Aplicativos*.

### Sugestões e problemas

[Escreva aqui](https://github.com/brazilianwildcats/triagem-e-cortes/issues/new), em qualquer idioma. Se for um erro, conte o que você estava fazendo, a mensagem que apareceu e a versão do programa (embaixo do nome TrailCam Cut). É preciso ter uma conta gratuita no GitHub. A mensagem é pública: não inclua dados pessoais nem o local das suas câmeras.

### Privacidade

Seus vídeos ficam no seu computador. O programa não os envia para lugar nenhum. A internet é usada só para instalar, atualizar e ver se saiu versão nova (ao abrir e a cada 6 horas com o programa aberto).

---

## English

**TrailCam Cut** is a Windows program that sorts and cuts the videos from a trail camera (camera trap).

> **⚠ Beta version.** The program is under rapid development and changes often. Found a bug or have a suggestion? Please [report it here](https://github.com/brazilianwildcats/triagem-e-cortes/issues/new) so it can be fixed.

**Online demo (nothing to install):** https://brazilianwildcats.github.io/triagem-e-cortes-demo/

### What it does

1. **Open the folder** with the videos. The records appear in recording order.
2. **Choose** what to keep and what to discard, and mark the part where the animal appears.
3. **Export**: one cut per video, all the cuts joined into one video, or both. The program can also boost the audio.

- The **originals are never changed, moved or deleted**: everything goes into a new *Records* folder inside the videos folder.
- The picture **loses no quality**: it is copied, not re-encoded. The original's date and internal tags are kept.
- Your choices are saved: you can close the program and continue later.
- In Portuguese, English and German, with a light or dark theme.

### What will be installed on your computer

Only what is missing, all from the official sources and without administrator rights:

| Program | What it is for | Size |
|---|---|---|
| **Python 3.13** | the language the program is written in | 29.9 MB (Python 3.13.17 installer) |
| **ffmpeg** (with ffprobe) | cuts, joins and measures the audio of the videos | 264.3 MB (ffmpeg 9.1, full build) |
| **TrailCam Cut** | the program, in `C:\TrailCam Cut` | 170.7 KB (174,827 bytes) |

It also creates shortcuts (**TrailCam Cut** on the desktop and in the Start menu, **Update TrailCam Cut** in the Start menu) and a Windows registry entry with the installed folder. Recommended free disk space: 1 GB. Sizes checked on 2026-12-21; Python and ffmpeg change when new versions come out.

### How to install

Open **PowerShell** (Start menu, type *PowerShell*) and paste the line below:

```powershell
irm https://raw.githubusercontent.com/brazilianwildcats/triagem-e-cortes/main/instalar.ps1 | iex
```

The installer asks for the language, explains each step and only continues when you confirm. When it finishes, use the **TrailCam Cut** shortcut on the desktop. The program opens in the browser, together with a terminal window: closing that window closes the program.

### How to update

The program tells you when a new version is out, with an **Update** button. You can also use **Update TrailCam Cut** in the Start menu or paste the same line again. The installer shows what changed and replaces only the program files.

### How to uninstall

Delete the `C:\TrailCam Cut` folder (or `C:\Trailcut` or `C:\Triagem e Cortes`, if you installed before the name changed) and the shortcuts. Python and ffmpeg are removed in *Settings > Apps*.

### Suggestions and problems

[Write here](https://github.com/brazilianwildcats/triagem-e-cortes/issues/new), in any language. If it is a bug, tell what you were doing, the message that appeared and the program version (below the name TrailCam Cut). You need a free GitHub account. Messages are public: do not include personal data or the location of your cameras.

### Privacy

Your videos stay on your computer. The program does not send them anywhere. The internet is used only to install, update and check for a new version (when it opens and every 6 hours while it is open).

---

## Deutsch

**TrailCam Cut** ist ein Windows-Programm, das die Videos einer Wildkamera (Fotofalle) sortiert und schneidet.

> **⚠ Beta-Version.** Das Programm wird gerade intensiv weiterentwickelt und ändert sich häufig. Haben Sie einen Fehler (Bug) gefunden oder einen Vorschlag? Bitte [melden Sie ihn hier](https://github.com/brazilianwildcats/triagem-e-cortes/issues/new), damit er behoben werden kann.

**Online-Demo (ohne Installation):** https://brazilianwildcats.github.io/triagem-e-cortes-demo/

### Was es macht

1. **Ordner öffnen** mit den Videos. Die Aufnahmen erscheinen in der Reihenfolge der Aufzeichnung.
2. **Auswählen**, was behalten und was verworfen wird, und den Abschnitt markieren, in dem das Tier zu sehen ist.
3. **Exportieren**: ein Schnitt pro Video, alle Schnitte in einem einzigen Video oder beides. Auf Wunsch verstärkt das Programm auch den Ton.

- Die **Originale werden nie verändert, verschoben oder gelöscht**: Alles landet in einem neuen Ordner *Aufnahmen* im Videoordner.
- Das Bild **verliert keine Qualität**: Es wird kopiert, nicht neu kodiert. Datum und interne Tags des Originals bleiben erhalten.
- Ihre Auswahl wird gespeichert: Sie können das Programm schließen und später weitermachen.
- Auf Portugiesisch, Englisch und Deutsch, mit hellem oder dunklem Design.

### Was auf Ihrem Computer installiert wird

Nur, was fehlt, alles von den offiziellen Seiten und ohne Administratorrechte:

| Programm | Wofür | Größe |
|---|---|---|
| **Python 3.13** | die Sprache, in der das Programm geschrieben ist | 29,9 MB (Installer von Python 3.13.17) |
| **ffmpeg** (mit ffprobe) | schneidet, verbindet und misst den Ton der Videos | 264,3 MB (ffmpeg 9.1, Vollversion) |
| **TrailCam Cut** | das Programm, in `C:\TrailCam Cut` | 170,7 KB (174.827 Bytes) |

Außerdem werden Verknüpfungen (**TrailCam Cut** auf dem Desktop und im Startmenü, **TrailCam Cut aktualisieren** im Startmenü) und ein Registry-Eintrag mit dem Installationsordner angelegt. Empfohlener freier Speicherplatz: 1 GB. Größen geprüft am 21.12.2026; Python und ffmpeg ändern sich, wenn neue Versionen erscheinen.

### So installieren Sie

Öffnen Sie **PowerShell** (Startmenü, *PowerShell* eingeben) und fügen Sie diese Zeile ein:

```powershell
irm https://raw.githubusercontent.com/brazilianwildcats/triagem-e-cortes/main/instalar.ps1 | iex
```

Das Installationsprogramm fragt nach der Sprache, erklärt jeden Schritt und macht erst nach Ihrer Bestätigung weiter. Danach starten Sie das Programm über die Verknüpfung **TrailCam Cut** auf dem Desktop. Es öffnet sich im Browser, zusammen mit einem Terminalfenster: Wird dieses Fenster geschlossen, endet das Programm.

### So aktualisieren Sie

Das Programm meldet neue Versionen mit der Schaltfläche **Aktualisieren**. Sie können auch im Startmenü **TrailCam Cut aktualisieren** nutzen oder dieselbe Zeile erneut einfügen. Das Installationsprogramm zeigt, was neu ist, und ersetzt nur die Programmdateien.

### So deinstallieren Sie

Löschen Sie den Ordner `C:\TrailCam Cut` (oder `C:\Trailcut` oder `C:\Triagem e Cortes`, wenn Sie vor der Namensänderung installiert haben) und die Verknüpfungen. Python und ffmpeg entfernen Sie unter *Einstellungen > Apps*.

### Vorschläge und Probleme

[Hier schreiben](https://github.com/brazilianwildcats/triagem-e-cortes/issues/new), in jeder Sprache. Bei einem Fehler: Beschreiben Sie, was Sie gerade gemacht haben, welche Meldung erschien und welche Programmversion Sie nutzen (unter dem Namen TrailCam Cut). Sie brauchen ein kostenloses GitHub-Konto. Nachrichten sind öffentlich: Geben Sie keine persönlichen Daten und nicht den Standort Ihrer Kameras an.

### Datenschutz

Ihre Videos bleiben auf Ihrem Computer. Das Programm sendet sie nirgendwohin. Das Internet wird nur zum Installieren, Aktualisieren und zur Suche nach einer neuen Version genutzt (beim Öffnen und alle 6 Stunden, solange das Programm offen ist).
