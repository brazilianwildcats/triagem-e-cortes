<p align="center"><img src="icone.png" alt="TrailCam Cut" width="96" height="96"></p>

<h1 align="center">TrailCam Cut</h1>

<p align="center">
  <b>Português</b> · <a href="#english">English</a> · <a href="#deutsch">Deutsch</a> · <a href="#español">Español</a> · <a href="#français">Français</a>
</p>

<p align="center">
  Feito por · Made by · Entwickelt von · Hecho por · Créé par <b>@brazilianwildcats</b><br>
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
3. **Exporte**: um corte por vídeo, todos os cortes juntos em um só vídeo, ou os dois. Se quiser, o vídeo único escurece na passagem de um corte para o outro, e o programa também reforça o áudio. No fim, ele mostra o tamanho da pasta original, dos cortes e dos descartados, e quanto espaço você economiza.

- Os **originais nunca são alterados, movidos ou apagados**: tudo vai para a pasta nova *Registros*, dentro da pasta dos vídeos. Ao lado dos vídeos fica só um pequeno lembrete, o arquivo *TrailCam Cut - pasta feita.json*, para você saber que já fez aquela pasta.
- A imagem **não perde qualidade**: é copiada, não recodificada (só no escurecer opcional do vídeo único as pontas são convertidas). A data e as etiquetas internas do original são mantidas.
- **Vídeos já editados ficam de fora**: montagens prontas guardadas na mesma pasta são reconhecidas e puladas. O programa mostra quais são, e você traz de volta com um clique.
- As escolhas ficam salvas: você pode fechar e continuar depois.
- Em português, inglês, alemão, espanhol e francês, com tema claro ou escuro.

### Detecção automática de animais (opcional)

Uma inteligência artificial olha os vídeos e **sugere o trecho** em que aparece um **animal, uma pessoa ou um veículo**, dizendo qual dos três. Você confirma com a tecla **C** ou ajusta as pontas.

- **Vídeos vazios já vêm separados.** Quando ela não acha nada, o vídeo aparece como **descartado pela IA**. Você confere um de cada vez, na mesma janela dos outros vídeos. Não tem nada? **Descartar** (tecla **D**), e já vem o próximo. Viu um bicho? Guarde com a tecla **C**. As fotos embaixo do vídeo mostram também o momento em que a IA mais desconfiou de alguma coisa.
- **Quem decide é você.** Ela não corta, não apaga e não muda o que você já marcou. Vídeo vazio que você não conferiu fica fora dos cortes e é copiado para uma pasta separada, nunca para a dos que podem ser excluídos.
- **Pessoas e veículos à parte, se você quiser.** Com a caixa **Pessoas e veículos separados** marcada na tela Exportar, os vídeos com pessoa ou veículo, e sem animal, vão para as pastas *7 Pessoas* e *8 Veículos*, fora dos cortes. Sem marcar a caixa, nada muda.
- **No fim, você vê o quanto ela acertou.** O resumo mostra os acertos com animal, com pessoa, com veículo e nos vídeos vazios, quantos cortes usaram o trecho da IA sem mexer e quanto espaço você economizou. As mesmas contas vêm no começo do *relatorio.txt*. Ela errou? Na janela do vídeo, clique no que ela viu (**IA: animal**) e diga o que aparece.
- **Ela erra.** Pode perder um animal (pequeno, longe, camuflado ou à noite), confundir um galho com um bicho ou trocar os nomes (dizer animal onde há uma pessoa). Por isso, confira os vídeos em que ela não achou nada.
- **Não diz a espécie** e não reconhece quem é a pessoa.
- **Privacidade:** roda no seu computador, dentro do navegador, e funciona sem internet. Nenhum vídeo ou imagem é enviado.
- **Folhas e galhos que enganam sempre no mesmo lugar** da imagem, em muitos vídeos, deixam de virar sugestão. Esses vídeos vão para os descartados pela IA, e você confere. Em ceva ou ponto de água, onde os bichos param sempre no mesmo ponto, clique em **Não ignorar o que se repete**: vale só para aquela pasta.
- **Vem desligada.** Ela só começa quando você clica em **Ativar a IA**. Para ligar sozinha em toda pasta, marque **Ativar sempre que eu abrir uma pasta**, em **Ajustes da detecção**.
- **Placa de vídeo recomendada.** Com ela, cerca de 2 segundos por vídeo de 20 segundos. Sem ela, de 15 segundos a 1 minuto, conforme o processador. Durante a busca, o programa mostra quanto falta.
- **Precisa de** Chrome ou Edge atualizado. Quem disser não na instalação usa o programa normalmente e pode instalar depois, pelo próprio programa.
- **Licenças:** [MegaDetector v6](https://github.com/microsoft/MegaDetector) (modelo MDV6-apa-rtdetr-c, Microsoft AI for Good Lab, Apache-2.0) e [ONNX Runtime Web](https://github.com/microsoft/onnxruntime) (Microsoft, MIT). Os textos completos vêm com o programa. O TrailCam Cut não tem ligação com a Microsoft.

### O que será instalado no seu computador

Só o que faltar, tudo das páginas oficiais e sem precisar de administrador:

| Programa | Para que serve | Tamanho |
|---|---|---|
| **Python 3.13** | a linguagem em que o programa é escrito | 29,9 MB (instalador do Python 3.13.17) |
| **ffmpeg** (com ffprobe) | corta, junta e mede o áudio dos vídeos | 264,3 MB (ffmpeg 9.1, versão completa) |
| **TrailCam Cut** | o programa, em `C:\TrailCam Cut` | 309,9 KB (317.328 bytes) |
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
3. **Export**: one cut per video, all the cuts joined into one video, or both. If you want, the single video fades to black between one cut and the next, and the program can also boost the audio. At the end, it shows the size of the original folder, the cuts and the discarded videos, and how much space you save.

- The **originals are never changed, moved or deleted**: everything goes into a new *Records* folder inside the videos folder. Next to the videos there is only a small reminder, the file *TrailCam Cut - folder done.json*, so you know you have already done that folder.
- The picture **loses no quality**: it is copied, not re-encoded (only the optional fade in the single video converts the ends of each cut). The original's date and internal tags are kept.
- **Already edited videos are left out**: finished edits kept in the same folder are recognized and skipped. The program shows which ones, and you bring them back with one click.
- Your choices are saved: you can close the program and continue later.
- In Portuguese, English, German, Spanish and French, with a light or dark theme.

### Automatic animal detection (optional)

An artificial intelligence looks at the videos and **suggests the part** where an **animal, a person or a vehicle** appears, and says which. You confirm with the **C** key or adjust the ends.

- **Empty videos come already set aside.** When it finds nothing, the video appears as **discarded by the AI**. You check them one at a time, in the same window as the other videos. Nothing there? **Discard** (**D** key), and the next one opens right away. Saw an animal? Keep it with the **C** key. The photos below the video also show the moment when the AI was most suspicious.
- **You decide.** It does not cut, does not delete and does not change what you have already marked. An empty video you have not checked stays out of the cuts and is copied to a separate folder, never to the one with the videos to delete.
- **People and vehicles set apart, if you want.** With the box **People and vehicles set apart** ticked on the Export screen, videos with a person or a vehicle, and no animal, go to the folders *7 People* and *8 Vehicles*, outside the cuts. If you do not tick it, nothing changes.
- **At the end, you see how often it was right.** The summary shows the results for animals, people, vehicles and empty videos, how many cuts used the AI segment unchanged and how much space you saved. The same numbers come first in *report.txt*. Was it wrong? In the video window, click what it saw (**AI: animal**) and say what is there.
- **It makes mistakes.** It can miss an animal (small, far away, camouflaged or at night), mistake a branch for one or mix up the names (say animal where there is a person). So do check the videos where it found nothing.
- **It does not name the species** and does not recognize who the person is.
- **Privacy:** it runs on your computer, inside the browser, and works without internet. No video or image is sent anywhere.
- **Leaves and branches that fool it in the same spot** of the picture, in many videos, no longer become suggestions. Those videos go to the ones discarded by the AI, for you to check. At bait or water sites, where animals always stop at the same point, click **Turn off repeated spot**: it applies only to that folder.
- **It comes switched off.** It only starts when you click **Turn on the AI**. To have it start by itself in every folder, tick **Turn on every time I open a folder**.
- **Graphics card recommended.** With one, about 2 seconds per 20-second video. Without one, from 15 seconds to 1 minute, depending on the processor. During the search, the program shows how much time is left.
- **It needs** an up-to-date Chrome or Edge. If you say no during installation, the program works as usual and you can install it later, from the program itself.
- **Licenses:** [MegaDetector v6](https://github.com/microsoft/MegaDetector) (model MDV6-apa-rtdetr-c, Microsoft AI for Good Lab, Apache-2.0) and [ONNX Runtime Web](https://github.com/microsoft/onnxruntime) (Microsoft, MIT). The full texts come with the program. TrailCam Cut is not affiliated with Microsoft.

### What will be installed on your computer

Only what is missing, all from the official sources and without administrator rights:

| Program | What it is for | Size |
|---|---|---|
| **Python 3.13** | the language the program is written in | 29.9 MB (Python 3.13.17 installer) |
| **ffmpeg** (with ffprobe) | cuts, joins and measures the audio of the videos | 264.3 MB (ffmpeg 9.1, full build) |
| **TrailCam Cut** | the program, in `C:\TrailCam Cut` | 309.9 KB (317,328 bytes) |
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
3. **Exportieren**: ein Schnitt pro Video, alle Schnitte in einem einzigen Video oder beides. Auf Wunsch blendet das gemeinsame Video zwischen den Schnitten kurz ins Schwarze, und das Programm verstärkt auch den Ton. Am Ende zeigt es die Größe des Originalordners, der Schnitte und der verworfenen Videos und wie viel Speicherplatz Sie sparen.

- Die **Originale werden nie verändert, verschoben oder gelöscht**: Alles landet in einem neuen Ordner *Aufnahmen* im Videoordner. Neben den Videos liegt nur eine kleine Erinnerung, die Datei *TrailCam Cut - Ordner fertig.json*, damit Sie wissen, dass der Ordner schon fertig ist.
- Das Bild **verliert keine Qualität**: Es wird kopiert, nicht neu kodiert (nur bei der optionalen Schwarzblende im gemeinsamen Video werden die Enden umgewandelt). Datum und interne Tags des Originals bleiben erhalten.
- **Bereits bearbeitete Videos werden weggelassen**: Fertige Schnittvideos im selben Ordner werden erkannt und übersprungen. Das Programm zeigt, welche es sind, und Sie holen sie mit einem Klick zurück.
- Ihre Auswahl wird gespeichert: Sie können das Programm schließen und später weitermachen.
- Auf Portugiesisch, Englisch, Deutsch, Spanisch und Französisch, mit hellem oder dunklem Design.

### Automatische Tiererkennung (optional)

Eine künstliche Intelligenz sieht sich die Videos an und **schlägt den Abschnitt** vor, in dem ein **Tier, eine Person oder ein Fahrzeug** zu sehen ist, und sagt, was es ist. Sie bestätigen mit der Taste **C** oder passen die Enden an.

- **Leere Videos sind schon aussortiert.** Findet sie nichts, gilt das Video als **von der KI verworfen**. Sie prüfen eines nach dem anderen, im selben Fenster wie die anderen Videos. Nichts zu sehen? **Verwerfen** (Taste **D**), und schon kommt das nächste. Ein Tier gesehen? Behalten Sie es mit der Taste **C**. Die Fotos unter dem Video zeigen auch den Moment, in dem die KI am ehesten etwas vermutet hat.
- **Sie entscheiden.** Die KI schneidet nicht, löscht nichts und ändert nichts, was Sie schon markiert haben. Ein leeres Video, das Sie nicht geprüft haben, bleibt aus den Schnitten heraus und wird in einen eigenen Ordner kopiert, nie in den Ordner mit den Videos zum Löschen.
- **Personen und Fahrzeuge getrennt, wenn Sie möchten.** Ist auf der Seite Exportieren das Kästchen **Personen und Fahrzeuge getrennt** angekreuzt, kommen Videos mit Person oder Fahrzeug, aber ohne Tier, in die Ordner *7 Personen* und *8 Fahrzeuge*, außerhalb der Schnitte. Ohne das Kästchen ändert sich nichts.
- **Am Ende siehst du, wie oft sie richtig lag.** Die Übersicht zeigt die Treffer bei Tieren, Personen, Fahrzeugen und leeren Videos, wie viele Schnitte den KI-Abschnitt unverändert nutzen und wie viel Speicherplatz du sparst. Dieselben Zahlen stehen am Anfang von *Bericht.txt*. Lag sie falsch? Klicke im Videofenster auf das, was sie gesehen hat (**KI: Tier**), und sag, was zu sehen ist.
- **Sie macht Fehler.** Sie kann ein Tier übersehen (klein, weit weg, getarnt oder nachts), einen Ast für ein Tier halten oder die Namen verwechseln (Tier statt Person). Prüfen Sie deshalb die Videos, in denen sie nichts gefunden hat.
- **Sie nennt nicht die Tierart** und erkennt nicht, wer die Person ist.
- **Datenschutz:** Sie läuft auf Ihrem Computer, im Browser, und funktioniert ohne Internet. Kein Video oder Bild wird gesendet.
- **Blätter und Äste, die immer an derselben Stelle** des Bildes in vielen Videos täuschen, werden nicht mehr vorgeschlagen. Diese Videos gelten als von der KI verworfen, und Sie prüfen sie. An Futter- oder Wasserstellen, wo die Tiere immer am selben Punkt stehen bleiben, klicken Sie auf **Wiederholte Stelle ausschalten**: Das gilt nur für diesen Ordner.
- **Sie ist zunächst ausgeschaltet.** Sie startet erst, wenn Sie auf **KI einschalten** klicken. Soll sie in jedem Ordner von selbst starten, kreuzen Sie **Bei jedem Öffnen eines Ordners einschalten** an.
- **Grafikkarte empfohlen.** Mit ihr etwa 2 Sekunden pro 20-Sekunden-Video. Ohne sie 15 Sekunden bis 1 Minute, je nach Prozessor. Während der Suche zeigt das Programm, wie lange es noch dauert.
- **Voraussetzung:** ein aktueller Chrome oder Edge. Wenn Sie bei der Installation ablehnen, funktioniert das Programm wie gewohnt, und Sie können die Erkennung später im Programm installieren.
- **Lizenzen:** [MegaDetector v6](https://github.com/microsoft/MegaDetector) (Modell MDV6-apa-rtdetr-c, Microsoft AI for Good Lab, Apache-2.0) und [ONNX Runtime Web](https://github.com/microsoft/onnxruntime) (Microsoft, MIT). Die vollständigen Texte liegen dem Programm bei. TrailCam Cut steht in keiner Verbindung zu Microsoft.

### Was auf Ihrem Computer installiert wird

Nur, was fehlt, alles von den offiziellen Seiten und ohne Administratorrechte:

| Programm | Wofür | Größe |
|---|---|---|
| **Python 3.13** | die Sprache, in der das Programm geschrieben ist | 29,9 MB (Installer von Python 3.13.17) |
| **ffmpeg** (mit ffprobe) | schneidet, verbindet und misst den Ton der Videos | 264,3 MB (ffmpeg 9.1, Vollversion) |
| **TrailCam Cut** | das Programm, in `C:\TrailCam Cut` | 309,9 KB (317.328 Bytes) |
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

---

## Español

**TrailCam Cut** es un programa para Windows que organiza y corta los videos de una cámara trampa (fototrampeo).

> **⚠ Versión beta.** El programa está en pleno desarrollo y cambia con frecuencia. ¿Encontraste un error (bug) o tienes una sugerencia? Por favor, [avisa aquí](https://github.com/brazilianwildcats/triagem-e-cortes/issues/new) para que se corrija.

**Demostración en línea (sin instalar nada):** https://brazilianwildcats.github.io/triagem-e-cortes-demo/

### Qué hace

1. **Abre la carpeta** con los videos. Los registros aparecen en orden de grabación.
2. **Elige** qué conservar y qué descartar, y marca el tramo en que aparece el animal.
3. **Exporta**: un corte por video, todos los cortes juntos en un solo video, o las dos cosas. Si quieres, el video único se oscurece al pasar de un corte a otro, y el programa también refuerza el audio. Al final, muestra el tamaño de la carpeta original, de los cortes y de los descartados, y cuánto espacio ahorras.

- Los **originales nunca se modifican, mueven ni borran**: todo va a la carpeta nueva *Registros*, dentro de la carpeta de los videos. Junto a los videos queda solo un pequeño recordatorio, el archivo *TrailCam Cut - carpeta lista.json*, para que sepas que ya hiciste esa carpeta.
- La imagen **no pierde calidad**: se copia, no se recodifica (solo en el oscurecimiento opcional del video único se convierten los extremos). Se mantienen la fecha y las etiquetas internas del original.
- **Los videos ya editados quedan fuera**: los montajes terminados que estén en la misma carpeta se reconocen y se saltan. El programa muestra cuáles son, y los traes de vuelta con un clic.
- Tus decisiones quedan guardadas: puedes cerrar y continuar después.
- En portugués, inglés, alemán, español y francés, con tema claro u oscuro.

### Detección automática de animales (opcional)

Una inteligencia artificial mira los videos y **sugiere el tramo** en que aparece un **animal, una persona o un vehículo**, y dice cuál de los tres es. Tú confirmas con la tecla **C** o ajustas los extremos.

- **Los videos vacíos ya vienen separados.** Cuando no encuentra nada, el video aparece como **descartado por la IA**. Los revisas de uno en uno, en la misma ventana de los demás videos. ¿No hay nada? **Descartar** (tecla **D**), y ya viene el siguiente. ¿Viste un animal? Guárdalo con la tecla **C**. Las fotos debajo del video muestran también el momento en que la IA más sospechó de algo.
- **Quien decide eres tú.** No corta, no borra y no cambia lo que ya marcaste. Un video vacío que no revisaste queda fuera de los cortes y se copia a una carpeta aparte, nunca a la de los que se pueden borrar.
- **Personas y vehículos aparte, si quieres.** Con la casilla **Personas y vehículos aparte** marcada en la pantalla Exportar, los videos con persona o vehículo, y sin animal, van a las carpetas *7 Personas* y *8 Vehículos*, fuera de los cortes. Si no la marcas, nada cambia.
- **Al final, ves cuánto acertó.** El resumen muestra los aciertos con animales, personas, vehículos y videos vacíos, cuántos cortes usaron el tramo de la IA sin cambios y cuánto espacio ahorraste. Las mismas cuentas aparecen al comienzo de *informe.txt*. ¿Se equivocó? En la ventana del video, haz clic en lo que vio (**IA: animal**) y di qué aparece.
- **Se equivoca.** Puede no ver un animal (pequeño, lejano, camuflado o de noche), confundir una rama con uno o cambiar los nombres (decir animal donde hay una persona). Por eso, revisa los videos en los que no encontró nada.
- **No dice la especie** ni reconoce quién es la persona.
- **Privacidad:** funciona en tu equipo, dentro del navegador, y sin internet. No se envía ningún video ni imagen.
- **Las hojas y ramas que engañan siempre en el mismo lugar** de la imagen, en muchos videos, ya no se convierten en sugerencia. Esos videos van a los descartados por la IA, y tú los revisas. En cebaderos o puntos de agua, donde los animales paran siempre en el mismo punto, haz clic en **Desactivar lugar repetido**: vale solo para esa carpeta.
- **Viene desactivada.** Solo empieza cuando haces clic en **Activar la IA**. Para que empiece sola en cada carpeta, marca **Activar siempre que abra una carpeta**.
- **Tarjeta gráfica recomendada.** Con ella, unos 2 segundos por cada video de 20 segundos. Sin ella, de 15 segundos a 1 minuto, según el procesador. Durante la búsqueda, el programa muestra cuánto falta.
- **Necesita** Chrome o Edge actualizado. Si dices que no en la instalación, el programa funciona con normalidad y puedes instalarla después, desde el propio programa.
- **Licencias:** [MegaDetector v6](https://github.com/microsoft/MegaDetector) (modelo MDV6-apa-rtdetr-c, Microsoft AI for Good Lab, Apache-2.0) y [ONNX Runtime Web](https://github.com/microsoft/onnxruntime) (Microsoft, MIT). Los textos completos vienen con el programa. TrailCam Cut no tiene relación con Microsoft.

### Qué se instalará en tu equipo

Solo lo que falte, todo de las páginas oficiales y sin permisos de administrador:

| Programa | Para qué sirve | Tamaño |
|---|---|---|
| **Python 3.13** | el lenguaje en que está escrito el programa | 29,9 MB (instalador de Python 3.13.17) |
| **ffmpeg** (con ffprobe) | corta, une y mide el audio de los videos | 264,3 MB (ffmpeg 9.1, versión completa) |
| **TrailCam Cut** | el programa, en `C:\TrailCam Cut` | 309,9 KB (317.328 bytes) |
| **Detección de animales** (opcional) | sugiere el tramo con un animal, una persona o un vehículo | 77,2 MB (81.001.329 bytes) |

También se crean accesos directos (**TrailCam Cut** en el escritorio y en el menú Inicio, **Actualizar TrailCam Cut** en el menú Inicio) y una anotación en el registro de Windows con la carpeta instalada. Espacio libre recomendado en el disco: 1 GB. Tamaños comprobados el 21/12/2026; Python y ffmpeg cambian cuando salen versiones nuevas.

### Cómo instalar

Abre **PowerShell** (menú Inicio, escribe *PowerShell*) y pega esta línea:

```powershell
irm https://raw.githubusercontent.com/brazilianwildcats/triagem-e-cortes/main/instalar.ps1 | iex
```

El instalador pregunta el idioma, explica cada paso y solo continúa cuando confirmas. Al terminar, usa el acceso directo **TrailCam Cut** del escritorio. El programa se abre en el navegador, junto con una ventana de terminal: si cierras esa ventana, se cierra el programa.

### Cómo actualizar

El programa avisa cuando sale una versión nueva, con el botón **Actualizar**. También puedes usar **Actualizar TrailCam Cut** en el menú Inicio o pegar la misma línea de nuevo. El instalador muestra qué cambió y reemplaza solo los archivos del programa. La detección de animales solo se descarga de nuevo si cambia.

### Cómo desinstalar

Borra la carpeta `C:\TrailCam Cut` (o `C:\Trailcut` o `C:\Triagem e Cortes`, si instalaste antes de que cambiara el nombre) y los accesos directos. Python y ffmpeg se quitan en *Configuración > Aplicaciones*. Para quitar solo la detección de animales, borra la carpeta `ia` que está dentro de la carpeta del programa.

### Sugerencias y problemas

[Escribe aquí](https://github.com/brazilianwildcats/triagem-e-cortes/issues/new), en cualquier idioma. Si es un error, cuenta qué estabas haciendo, el mensaje que apareció y la versión del programa (debajo del nombre TrailCam Cut). Hace falta una cuenta gratuita de GitHub. El mensaje es público: no incluyas datos personales ni la ubicación de tus cámaras.

### Privacidad

Tus videos se quedan en tu equipo. El programa no los envía a ningún lugar, tampoco para la detección de animales. Internet solo se usa para instalar, actualizar y ver si hay una versión nueva (al abrir y cada 6 horas con el programa abierto).

---

## Français

**TrailCam Cut** est un programme pour Windows qui trie et coupe les vidéos d'un piège photo (caméra de chasse).

> **⚠ Version bêta.** Le programme est en plein développement et change souvent. Vous avez trouvé une erreur (bug) ou vous avez une suggestion ? Merci de [la signaler ici](https://github.com/brazilianwildcats/triagem-e-cortes/issues/new) pour qu'elle soit corrigée.

**Démonstration en ligne (rien à installer) :** https://brazilianwildcats.github.io/triagem-e-cortes-demo/

### Ce qu'il fait

1. **Ouvrez le dossier** des vidéos. Les enregistrements apparaissent dans l'ordre de prise de vue.
2. **Choisissez** ce que vous gardez et ce que vous écartez, et marquez le passage où l'animal apparaît.
3. **Exportez** : une coupe par vidéo, toutes les coupes réunies en une seule vidéo, ou les deux. Si vous voulez, la vidéo unique passe par un fondu au noir entre deux coupes, et le programme amplifie aussi le son. À la fin, il montre la taille du dossier d'origine, des coupes et des vidéos écartées, et l'espace que vous gagnez.

- Les **originaux ne sont jamais modifiés, déplacés ni supprimés** : tout va dans un nouveau dossier *Enregistrements*, à l'intérieur du dossier des vidéos. À côté des vidéos, il ne reste qu'un petit rappel, le fichier *TrailCam Cut - dossier fini.json*, pour que vous sachiez que ce dossier est déjà fait.
- L'image **ne perd pas en qualité** : elle est copiée, pas réencodée (seul le fondu au noir facultatif de la vidéo unique convertit les extrémités). La date et les étiquettes internes de l'original sont conservées.
- **Les vidéos déjà montées sont laissées de côté** : les montages terminés rangés dans le même dossier sont reconnus et ignorés. Le programme indique lesquels, et vous les remettez en un clic.
- Vos choix sont enregistrés : vous pouvez fermer et continuer plus tard.
- En portugais, anglais, allemand, espagnol et français, avec un thème clair ou sombre.

### Détection automatique des animaux (facultatif)

Une intelligence artificielle regarde les vidéos et **suggère le passage** où apparaît un **animal, une personne ou un véhicule**, en précisant lequel des trois. Vous confirmez avec la touche **C** ou vous ajustez les bords.

- **Les vidéos vides sont déjà mises de côté.** Quand elle ne trouve rien, la vidéo apparaît comme **écartée par l'IA**. Vous les vérifiez une par une, dans la même fenêtre que les autres vidéos. Rien à voir ? **Écarter** (touche **D**), et la suivante s'ouvre aussitôt. Vous avez vu une bête ? Gardez-la avec la touche **C**. Les photos sous la vidéo montrent aussi le moment où l'IA a eu le plus de soupçons.
- **C'est vous qui décidez.** Elle ne coupe pas, ne supprime pas et ne change pas ce que vous avez déjà marqué. Une vidéo vide que vous n'avez pas vérifiée reste hors des coupes et est copiée dans un dossier à part, jamais dans celui des vidéos à supprimer.
- **Personnes et véhicules à part, si vous le souhaitez.** Avec la case **Personnes et véhicules à part** cochée sur l'écran Exporter, les vidéos avec une personne ou un véhicule, et sans animal, vont dans les dossiers *7 Personnes* et *8 Véhicules*, hors des coupes. Sans cocher la case, rien ne change.
- **À la fin, vous voyez si elle a eu raison.** Le résumé montre les réussites pour les animaux, les personnes, les véhicules et les vidéos vides, combien de coupes gardent le passage de l'IA tel quel et l'espace gagné. Les mêmes chiffres ouvrent *rapport.txt*. Elle s'est trompée ? Dans la fenêtre de la vidéo, cliquez sur ce qu'elle a vu (**IA : animal**) et dites ce qui apparaît.
- **Elle se trompe.** Elle peut manquer un animal (petit, loin, camouflé ou de nuit), prendre une branche pour une bête ou confondre les noms (dire animal là où il y a une personne). Vérifiez donc les vidéos où elle n'a rien trouvé.
- **Elle ne donne pas l'espèce** et ne reconnaît pas qui est la personne.
- **Confidentialité :** elle fonctionne sur votre ordinateur, dans le navigateur, et sans internet. Aucune vidéo ni image n'est envoyée.
- **Les feuilles et branches qui trompent toujours au même endroit** de l'image, dans beaucoup de vidéos, ne deviennent plus des suggestions. Ces vidéos vont dans celles écartées par l'IA, et vous les vérifiez. Aux points d'appât ou d'eau, où les animaux s'arrêtent toujours au même endroit, cliquez sur **Désactiver endroit répété** : cela ne vaut que pour ce dossier.
- **Elle est désactivée au départ.** Elle ne commence que lorsque vous cliquez sur **Activer l'IA**. Pour qu'elle démarre seule dans chaque dossier, cochez **Activer chaque fois que j'ouvre un dossier**.
- **Carte graphique recommandée.** Avec elle, environ 2 secondes par vidéo de 20 secondes. Sans elle, de 15 secondes à 1 minute, selon le processeur. Pendant la recherche, le programme affiche le temps restant.
- **Il faut** Chrome ou Edge à jour. Si vous répondez non pendant l'installation, le programme marche normalement et vous pouvez l'installer plus tard, depuis le programme lui-même.
- **Licences :** [MegaDetector v6](https://github.com/microsoft/MegaDetector) (modèle MDV6-apa-rtdetr-c, Microsoft AI for Good Lab, Apache-2.0) et [ONNX Runtime Web](https://github.com/microsoft/onnxruntime) (Microsoft, MIT). Les textes complets sont fournis avec le programme. TrailCam Cut n'a aucun lien avec Microsoft.

### Ce qui sera installé sur votre ordinateur

Seulement ce qui manque, tout depuis les sites officiels et sans droits d'administrateur :

| Programme | À quoi il sert | Taille |
|---|---|---|
| **Python 3.13** | le langage dans lequel le programme est écrit | 29,9 Mo (installateur de Python 3.13.17) |
| **ffmpeg** (avec ffprobe) | coupe, réunit et mesure le son des vidéos | 264,3 Mo (ffmpeg 9.1, version complète) |
| **TrailCam Cut** | le programme, dans `C:\TrailCam Cut` | 309,9 Ko (317 328 octets) |
| **Détection des animaux** (facultatif) | suggère le passage avec un animal, une personne ou un véhicule | 77,2 Mo (81 001 329 octets) |

Des raccourcis sont aussi créés (**TrailCam Cut** sur le bureau et dans le menu Démarrer, **Mettre à jour TrailCam Cut** dans le menu Démarrer), ainsi qu'une entrée dans le registre de Windows avec le dossier installé. Espace libre conseillé sur le disque : 1 Go. Tailles vérifiées le 21/12/2026 ; Python et ffmpeg changent quand de nouvelles versions sortent.

### Comment installer

Ouvrez **PowerShell** (menu Démarrer, tapez *PowerShell*) et collez cette ligne :

```powershell
irm https://raw.githubusercontent.com/brazilianwildcats/triagem-e-cortes/main/instalar.ps1 | iex
```

Le programme d'installation demande la langue, explique chaque étape et ne continue que si vous confirmez. À la fin, utilisez le raccourci **TrailCam Cut** sur le bureau. Le programme s'ouvre dans le navigateur, avec une fenêtre de terminal : fermer cette fenêtre ferme le programme.

### Comment mettre à jour

Le programme vous prévient quand une nouvelle version sort, avec le bouton **Mettre à jour**. Vous pouvez aussi utiliser **Mettre à jour TrailCam Cut** dans le menu Démarrer ou coller de nouveau la même ligne. Le programme d'installation montre ce qui a changé et ne remplace que les fichiers du programme. La détection des animaux n'est téléchargée de nouveau que si elle change.

### Comment désinstaller

Supprimez le dossier `C:\TrailCam Cut` (ou `C:\Trailcut` ou `C:\Triagem e Cortes`, si vous l'avez installé avant le changement de nom) et les raccourcis. Python et ffmpeg se retirent dans *Paramètres > Applications*. Pour retirer seulement la détection des animaux, supprimez le dossier `ia` qui se trouve dans le dossier du programme.

### Suggestions et problèmes

[Écrivez ici](https://github.com/brazilianwildcats/triagem-e-cortes/issues/new), dans n'importe quelle langue. Pour une erreur, dites ce que vous étiez en train de faire, le message affiché et la version du programme (sous le nom TrailCam Cut). Il faut un compte GitHub gratuit. Le message est public : n'indiquez ni données personnelles ni l'emplacement de vos caméras.

### Confidentialité

Vos vidéos restent sur votre ordinateur. Le programme ne les envoie nulle part, même pas pour la détection des animaux. Internet sert seulement à installer, à mettre à jour et à voir si une nouvelle version est sortie (à l'ouverture, puis toutes les 6 heures tant que le programme est ouvert).
