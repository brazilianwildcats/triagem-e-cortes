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
3. **Exporte**: um corte por vídeo, todos os cortes juntos em um só vídeo, ou os dois. Se quiser, o programa também reforça o áudio. No fim, ele mostra o tamanho da pasta original, dos cortes e dos descartados, e quanto espaço você economiza.

- Os **originais nunca são alterados, movidos ou apagados**: tudo vai para a pasta nova *Registros*, dentro da pasta dos vídeos. Ao lado dos vídeos fica só um pequeno lembrete, o arquivo *TrailCam Cut - pasta feita.json*, para você saber que já fez aquela pasta.
- A imagem **não perde qualidade**: é copiada, não recodificada. A data e as etiquetas internas do original são mantidas.
- **Vídeos já editados ficam de fora**: montagens prontas guardadas na mesma pasta são reconhecidas e puladas. O programa mostra quais são, e você traz de volta com um clique.
- As escolhas ficam salvas: você pode fechar e continuar depois.
- Em português, inglês e alemão, com tema claro ou escuro.

### Detecção automática de animais (opcional)

Uma inteligência artificial olha os vídeos e **sugere o trecho** em que aparece um **animal, uma pessoa ou um veículo**, dizendo qual dos três. Você confirma com a tecla **C** ou ajusta as pontas.

- **Vídeos vazios já vêm separados.** Quando ela não acha nada, o vídeo aparece como **descartado pela IA**. Você confere 6 fotos de cada um, os duvidosos primeiro, e confirma vários de uma vez. Viu um bicho? Clique em **Tem animal**.
- **Quem decide é você.** Ela não corta, não apaga e não muda o que você já marcou. Vídeo vazio que você não conferiu fica fora dos cortes e é copiado para uma pasta separada, nunca para a dos que podem ser excluídos.
- **Ela erra.** Pode perder um animal (pequeno, longe, camuflado ou à noite), confundir um galho com um bicho ou trocar os nomes (dizer animal onde há uma pessoa). Por isso, confira os vídeos em que ela não achou nada.
- **Não diz a espécie** e não reconhece quem é a pessoa.
- **Privacidade:** roda no seu computador, dentro do navegador, e funciona sem internet. Nenhum vídeo ou imagem é enviado.
- **Tempo:** com placa de vídeo, cerca de 3 segundos por vídeo de 20 segundos. Sem ela, de 15 segundos a 1 minuto, conforme o processador. O programa mede no seu computador e avisa antes de começar.
- **Precisa de** Chrome ou Edge atualizado. Quem disser não na instalação usa o programa normalmente e pode instalar depois, pelo próprio programa.
- **Licenças:** [MegaDetector v6](https://github.com/microsoft/MegaDetector) (modelo MDV6-apa-rtdetr-c, Microsoft AI for Good Lab, Apache-2.0) e [ONNX Runtime Web](https://github.com/microsoft/onnxruntime) (Microsoft, MIT). Os textos completos vêm com o programa. O TrailCam Cut não tem ligação com a Microsoft.

### O que será instalado no seu computador

Só o que faltar, tudo das páginas oficiais e sem precisar de administrador:

| Programa | Para que serve | Tamanho |
|---|---|---|
| **Python 3.13** | a linguagem em que o programa é escrito | 29,9 MB (instalador do Python 3.13.17) |
| **ffmpeg** (com ffprobe) | corta, junta e mede o áudio dos vídeos | 264,3 MB (ffmpeg 9.1, versão completa) |
| **TrailCam Cut** | o programa, em `C:\TrailCam Cut` | 216,7 KB (221.921 bytes) |
| **Detecção de animais** (opcional) | sugere o trecho com animal, pessoa ou veículo | 77,2 MB (81.001.329 bytes) |

Também são criados atalhos (**TrailCam Cut** na área de trabalho e no menu Iniciar, **Atualizar TrailCam Cut** no menu Iniciar) e uma anotação no registro do Windows com a pasta instalada. Espaço livre recomendado em disco: 1 GB. Tamanhos conferidos em 21/12/2026; o Python e o ffmpeg mudam quando saem versões novas.

### Como instalar

Abra o **PowerShell** (menu Iniciar, digite *PowerShell*) e cole a linha abaixo:

```powershell
irm https://raw.githubusercontent.com/brazilianwildcats/triagem-e-cortes/main/instalar.ps1 | iex
```

O instalador pergunta o idioma, explica cada passo e só continua quando você confirmar. Ao terminar, use o atalho **TrailCam Cut** na área de trabalho. O programa abre no navegador, junto com uma janela de terminal: fechar essa janela fecha o programa.

### Como atualizar

O programa avisa quando sai versão nova, com o botão **Atualizar**. Você também pode usar **Atualizar TrailCam Cut** no menu Iniciar ou colar a mesma linha de novo. O instalador mostra o que mudou e troca só os arquivos do programa. A detecção de animais só é baixada de novo se ela mudar.

### Como desinstalar

Apague a pasta `C:\TrailCam Cut` (ou `C:\Trailcut` ou `C:\Triagem e Cortes`, se você instalou antes de o nome mudar) e os atalhos. O Python e o ffmpeg saem em *Configurações > Aplicativos*. Para tirar só a detecção de animais, apague a pasta `ia` que está dentro da pasta do programa.

### Sugestões e problemas

[Escreva aqui](https://github.com/brazilianwildcats/triagem-e-cortes/issues/new), em qualquer idioma. Se for um erro, conte o que você estava fazendo, a mensagem que apareceu e a versão do programa (embaixo do nome TrailCam Cut). É preciso ter uma conta gratuita no GitHub. A mensagem é pública: não inclua dados pessoais nem o local das suas câmeras.

### Privacidade

Seus vídeos ficam no seu computador. O programa não os envia para lugar nenhum, nem para a detecção de animais. A internet é usada só para instalar, atualizar e ver se saiu versão nova (ao abrir e a cada 6 horas com o programa aberto).

---

## English

**TrailCam Cut** is a Windows program that sorts and cuts the videos from a trail camera (camera trap).

> **⚠ Beta version.** The program is under rapid development and changes often. Found a bug or have a suggestion? Please [report it here](https://github.com/brazilianwildcats/triagem-e-cortes/issues/new) so it can be fixed.

**Online demo (nothing to install):** https://brazilianwildcats.github.io/triagem-e-cortes-demo/

### What it does

1. **Open the folder** with the videos. The records appear in recording order.
2. **Choose** what to keep and what to discard, and mark the part where the animal appears.
3. **Export**: one cut per video, all the cuts joined into one video, or both. The program can also boost the audio. At the end, it shows the size of the original folder, the cuts and the discarded videos, and how much space you save.

- The **originals are never changed, moved or deleted**: everything goes into a new *Records* folder inside the videos folder. Next to the videos there is only a small reminder, the file *TrailCam Cut - folder done.json*, so you know you have already done that folder.
- The picture **loses no quality**: it is copied, not re-encoded. The original's date and internal tags are kept.
- **Already edited videos are left out**: finished edits kept in the same folder are recognized and skipped. The program shows which ones, and you bring them back with one click.
- Your choices are saved: you can close the program and continue later.
- In Portuguese, English and German, with a light or dark theme.

### Automatic animal detection (optional)

An artificial intelligence looks at the videos and **suggests the part** where an **animal, a person or a vehicle** appears, and says which. You confirm with the **C** key or adjust the ends.

- **Empty videos come already set aside.** When it finds nothing, the video appears as **discarded by the AI**. You check 6 photos of each one, the doubtful ones first, and confirm many at once. Saw an animal? Click **There is an animal**.
- **You decide.** It does not cut, does not delete and does not change what you have already marked. An empty video you have not checked stays out of the cuts and is copied to a separate folder, never to the one with the videos to delete.
- **It makes mistakes.** It can miss an animal (small, far away, camouflaged or at night), mistake a branch for one or mix up the names (say animal where there is a person). So do check the videos where it found nothing.
- **It does not name the species** and does not recognize who the person is.
- **Privacy:** it runs on your computer, inside the browser, and works without internet. No video or image is sent anywhere.
- **Time:** with a graphics card, about 3 seconds per 20-second video. Without one, from 15 seconds to 1 minute, depending on the processor. The program measures it on your computer and tells you before starting.
- **It needs** an up-to-date Chrome or Edge. If you say no during installation, the program works as usual and you can install it later, from the program itself.
- **Licenses:** [MegaDetector v6](https://github.com/microsoft/MegaDetector) (model MDV6-apa-rtdetr-c, Microsoft AI for Good Lab, Apache-2.0) and [ONNX Runtime Web](https://github.com/microsoft/onnxruntime) (Microsoft, MIT). The full texts come with the program. TrailCam Cut is not affiliated with Microsoft.

### What will be installed on your computer

Only what is missing, all from the official sources and without administrator rights:

| Program | What it is for | Size |
|---|---|---|
| **Python 3.13** | the language the program is written in | 29.9 MB (Python 3.13.17 installer) |
| **ffmpeg** (with ffprobe) | cuts, joins and measures the audio of the videos | 264.3 MB (ffmpeg 9.1, full build) |
| **TrailCam Cut** | the program, in `C:\TrailCam Cut` | 216.7 KB (221,921 bytes) |
| **Animal detection** (optional) | suggests the part with an animal, person or vehicle | 77.2 MB (81,001,329 bytes) |

It also creates shortcuts (**TrailCam Cut** on the desktop and in the Start menu, **Update TrailCam Cut** in the Start menu) and a Windows registry entry with the installed folder. Recommended free disk space: 1 GB. Sizes checked on 2026-12-21; Python and ffmpeg change when new versions come out.

### How to install

Open **PowerShell** (Start menu, type *PowerShell*) and paste the line below:

```powershell
irm https://raw.githubusercontent.com/brazilianwildcats/triagem-e-cortes/main/instalar.ps1 | iex
```

The installer asks for the language, explains each step and only continues when you confirm. When it finishes, use the **TrailCam Cut** shortcut on the desktop. The program opens in the browser, together with a terminal window: closing that window closes the program.

### How to update

The program tells you when a new version is out, with an **Update** button. You can also use **Update TrailCam Cut** in the Start menu or paste the same line again. The installer shows what changed and replaces only the program files. The animal detection is only downloaded again if it changes.

### How to uninstall

Delete the `C:\TrailCam Cut` folder (or `C:\Trailcut` or `C:\Triagem e Cortes`, if you installed before the name changed) and the shortcuts. Python and ffmpeg are removed in *Settings > Apps*. To remove only the animal detection, delete the `ia` folder inside the program folder.

### Suggestions and problems

[Write here](https://github.com/brazilianwildcats/triagem-e-cortes/issues/new), in any language. If it is a bug, tell what you were doing, the message that appeared and the program version (below the name TrailCam Cut). You need a free GitHub account. Messages are public: do not include personal data or the location of your cameras.

### Privacy

Your videos stay on your computer. The program does not send them anywhere, not even for the animal detection. The internet is used only to install, update and check for a new version (when it opens and every 6 hours while it is open).

---

## Deutsch

**TrailCam Cut** ist ein Windows-Programm, das die Videos einer Wildkamera (Fotofalle) sortiert und schneidet.

> **⚠ Beta-Version.** Das Programm wird gerade intensiv weiterentwickelt und ändert sich häufig. Haben Sie einen Fehler (Bug) gefunden oder einen Vorschlag? Bitte [melden Sie ihn hier](https://github.com/brazilianwildcats/triagem-e-cortes/issues/new), damit er behoben werden kann.

**Online-Demo (ohne Installation):** https://brazilianwildcats.github.io/triagem-e-cortes-demo/

### Was es macht

1. **Ordner öffnen** mit den Videos. Die Aufnahmen erscheinen in der Reihenfolge der Aufzeichnung.
2. **Auswählen**, was behalten und was verworfen wird, und den Abschnitt markieren, in dem das Tier zu sehen ist.
3. **Exportieren**: ein Schnitt pro Video, alle Schnitte in einem einzigen Video oder beides. Auf Wunsch verstärkt das Programm auch den Ton. Am Ende zeigt es die Größe des Originalordners, der Schnitte und der verworfenen Videos und wie viel Speicherplatz Sie sparen.

- Die **Originale werden nie verändert, verschoben oder gelöscht**: Alles landet in einem neuen Ordner *Aufnahmen* im Videoordner. Neben den Videos liegt nur eine kleine Erinnerung, die Datei *TrailCam Cut - Ordner fertig.json*, damit Sie wissen, dass der Ordner schon fertig ist.
- Das Bild **verliert keine Qualität**: Es wird kopiert, nicht neu kodiert. Datum und interne Tags des Originals bleiben erhalten.
- **Bereits bearbeitete Videos werden weggelassen**: Fertige Schnittvideos im selben Ordner werden erkannt und übersprungen. Das Programm zeigt, welche es sind, und Sie holen sie mit einem Klick zurück.
- Ihre Auswahl wird gespeichert: Sie können das Programm schließen und später weitermachen.
- Auf Portugiesisch, Englisch und Deutsch, mit hellem oder dunklem Design.

### Automatische Tiererkennung (optional)

Eine künstliche Intelligenz sieht sich die Videos an und **schlägt den Abschnitt** vor, in dem ein **Tier, eine Person oder ein Fahrzeug** zu sehen ist, und sagt, was es ist. Sie bestätigen mit der Taste **C** oder passen die Enden an.

- **Leere Videos sind schon aussortiert.** Findet sie nichts, gilt das Video als **von der KI verworfen**. Sie prüfen 6 Fotos pro Video, die unsicheren zuerst, und bestätigen viele auf einmal. Ein Tier gesehen? Klicken Sie auf **Da ist ein Tier**.
- **Sie entscheiden.** Die KI schneidet nicht, löscht nichts und ändert nichts, was Sie schon markiert haben. Ein leeres Video, das Sie nicht geprüft haben, bleibt aus den Schnitten heraus und wird in einen eigenen Ordner kopiert, nie in den Ordner mit den Videos zum Löschen.
- **Sie macht Fehler.** Sie kann ein Tier übersehen (klein, weit weg, getarnt oder nachts), einen Ast für ein Tier halten oder die Namen verwechseln (Tier statt Person). Prüfen Sie deshalb die Videos, in denen sie nichts gefunden hat.
- **Sie nennt nicht die Tierart** und erkennt nicht, wer die Person ist.
- **Datenschutz:** Sie läuft auf Ihrem Computer, im Browser, und funktioniert ohne Internet. Kein Video oder Bild wird gesendet.
- **Dauer:** mit Grafikkarte etwa 3 Sekunden pro 20-Sekunden-Video. Ohne Grafikkarte 15 Sekunden bis 1 Minute, je nach Prozessor. Das Programm misst es auf Ihrem Computer und sagt es Ihnen vor dem Start.
- **Voraussetzung:** ein aktueller Chrome oder Edge. Wenn Sie bei der Installation ablehnen, funktioniert das Programm wie gewohnt, und Sie können die Erkennung später im Programm installieren.
- **Lizenzen:** [MegaDetector v6](https://github.com/microsoft/MegaDetector) (Modell MDV6-apa-rtdetr-c, Microsoft AI for Good Lab, Apache-2.0) und [ONNX Runtime Web](https://github.com/microsoft/onnxruntime) (Microsoft, MIT). Die vollständigen Texte liegen dem Programm bei. TrailCam Cut steht in keiner Verbindung zu Microsoft.

### Was auf Ihrem Computer installiert wird

Nur, was fehlt, alles von den offiziellen Seiten und ohne Administratorrechte:

| Programm | Wofür | Größe |
|---|---|---|
| **Python 3.13** | die Sprache, in der das Programm geschrieben ist | 29,9 MB (Installer von Python 3.13.17) |
| **ffmpeg** (mit ffprobe) | schneidet, verbindet und misst den Ton der Videos | 264,3 MB (ffmpeg 9.1, Vollversion) |
| **TrailCam Cut** | das Programm, in `C:\TrailCam Cut` | 216,7 KB (221.921 Bytes) |
| **Tiererkennung** (optional) | schlägt den Abschnitt mit Tier, Person oder Fahrzeug vor | 77,2 MB (81.001.329 Bytes) |

Außerdem werden Verknüpfungen (**TrailCam Cut** auf dem Desktop und im Startmenü, **TrailCam Cut aktualisieren** im Startmenü) und ein Registry-Eintrag mit dem Installationsordner angelegt. Empfohlener freier Speicherplatz: 1 GB. Größen geprüft am 21.12.2026; Python und ffmpeg ändern sich, wenn neue Versionen erscheinen.

### So installieren Sie

Öffnen Sie **PowerShell** (Startmenü, *PowerShell* eingeben) und fügen Sie diese Zeile ein:

```powershell
irm https://raw.githubusercontent.com/brazilianwildcats/triagem-e-cortes/main/instalar.ps1 | iex
```

Das Installationsprogramm fragt nach der Sprache, erklärt jeden Schritt und macht erst nach Ihrer Bestätigung weiter. Danach starten Sie das Programm über die Verknüpfung **TrailCam Cut** auf dem Desktop. Es öffnet sich im Browser, zusammen mit einem Terminalfenster: Wird dieses Fenster geschlossen, endet das Programm.

### So aktualisieren Sie

Das Programm meldet neue Versionen mit der Schaltfläche **Aktualisieren**. Sie können auch im Startmenü **TrailCam Cut aktualisieren** nutzen oder dieselbe Zeile erneut einfügen. Das Installationsprogramm zeigt, was neu ist, und ersetzt nur die Programmdateien. Die Tiererkennung wird nur neu heruntergeladen, wenn sie sich ändert.

### So deinstallieren Sie

Löschen Sie den Ordner `C:\TrailCam Cut` (oder `C:\Trailcut` oder `C:\Triagem e Cortes`, wenn Sie vor der Namensänderung installiert haben) und die Verknüpfungen. Python und ffmpeg entfernen Sie unter *Einstellungen > Apps*. Um nur die Tiererkennung zu entfernen, löschen Sie den Ordner `ia` im Programmordner.

### Vorschläge und Probleme

[Hier schreiben](https://github.com/brazilianwildcats/triagem-e-cortes/issues/new), in jeder Sprache. Bei einem Fehler: Beschreiben Sie, was Sie gerade gemacht haben, welche Meldung erschien und welche Programmversion Sie nutzen (unter dem Namen TrailCam Cut). Sie brauchen ein kostenloses GitHub-Konto. Nachrichten sind öffentlich: Geben Sie keine persönlichen Daten und nicht den Standort Ihrer Kameras an.

### Datenschutz

Ihre Videos bleiben auf Ihrem Computer. Das Programm sendet sie nirgendwohin, auch nicht für die Tiererkennung. Das Internet wird nur zum Installieren, Aktualisieren und zur Suche nach einer neuen Version genutzt (beim Öffnen und alle 6 Stunden, solange das Programm offen ist).
