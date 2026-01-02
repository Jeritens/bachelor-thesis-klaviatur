#import "@preview/pintorita:0.1.4"
#show raw.where(lang: "pintora"): it => pintorita.render(it.text)

// #set cite(style: "alphanumeric")

// copy paste bilder, tabellen
// #figure(
//   image("bild.png", width: 80%),
//   caption: [Abbildung 1: Beispielhafte Darstellung],
// )
//#set figure(numbering: "Abbildung 1")
//#figure(
//   caption: [
//   table(
//     columns: 3,
//     [A][B][C],
//     [1][2][3],
//   ),
// )
#show outline: it => {
  show cite: none // Versteckt die Zitation im Verzeichnis
  it
}
#let title = [Entwicklung und Umsetzung eines Musiktheorie basierten Videospiel mit Klaviatur als Eingabegerät ]
#set page(
  paper: "a4",
  margin:(
    left: 3cm,
    right: 3cm,
    top: 3cm,
    bottom: 3cm,
  ),
  columns: 1,
  number-align: bottom + center,
  // header: align(
  //   right + horizon,
  //   title
  // )
)
// #set par(
//   // leading: 1.5em,
//   // leading: 1.25em,
//   justify: true,
// )

#set text(
  lang: "de",
  // font: "Carlito",
  size: 12pt,
)
#show figure: set block(spacing: 2em)

//todo matrikel nummer
//erklaerung
//repo
//video
//email

#align(center, text(20pt)[
  *Entwicklung und Umsetzung* \
  *eines Musiktheorie basierten Videospiel* \
  *mit Klaviatur als Eingabegerät*
])

\

#linebreak()
#align(center, text(16pt)[
  Jens Richter \ 
  Matrikelnummer: 916885
\
  
#linebreak()
#linebreak()
#linebreak()
#align(center, text(16pt)[
  Eine Bachelorarbeit zur Erlangung des \
  Grades Bachelor of Science in der Berliner Hochschule für Technik
])
  
#linebreak()
#linebreak()
#linebreak()
  Betreuer  \
  Prof. Dr. Felix Gers\

  Gutachterin\
  Prof. Dr. Yin Amy Siu\
])
#linebreak()

#align(center + bottom, text(14pt)[
  02. Januar 2026
])

//TODO
//Abgabe daten
//seitenzahl vor textbegin roemische ziffern
//
#pagebreak()
#counter(page).update(1)
#set page(numbering: "i")
#heading(outlined: false)[Eidesstattliche Erklärung]
#linebreak()

Hiermit erkläre ich an Eides statt, dass ich die vorliegende Arbeit selbstständig
und ohne unerlaubte fremde Hilfe angefertigt, andere als die angegebenen Quellen
und Hilfsmittel nicht benutzt und die den benutzten Quellen wörtlich oder inhaltlich
entnommenen Stellen als solche kenntlich gemacht habe.
#linebreak()
#linebreak()
Unterschrift:
#linebreak()
#linebreak()

Ort, Datum: Berlin, 2. Januar 2026
#pagebreak()
#outline(
  title: [Inhaltsverzeichnis#v(2em)],
  depth: 3,
  indent: auto,
)
#pagebreak()
#outline(title: [Abbildungsverzeichnis#v(2em)],target: figure.where(kind: image))
#pagebreak()
#outline(title: [Tabellenverzeichnis#v(2em)],target: figure.where(kind: table))
#pagebreak()
#heading(outlined: false)[Abkürzungsverzeichnis#v(2em)]

/ 2D: Zweidimensional
/ 3D: Dreidimensional
/ AoE: Area of Effect
/ FFT: Fast Fourier Transformation
/ HUD: Heads-Up-Display
/ LSP: Language Server Protocol
/ MIDI: Musical Instrument Digital Interface






#pagebreak()

#set par(
  leading: 0.65em,
  spacing: 1.2em,
  justify: true,
)


#show heading: set block(above: 2em, below: 1.5em)
#set heading(numbering: "1.1")
#set page(numbering: "1")
#counter(page).update(1)
#show heading.where(level: 1): it => {
  let n = counter(heading).display()
  if (n != "9"){
     text(weight: "bold", size: 1.2em)[Kapitel #counter(heading).display()]
  v(1.5em, weak: true) 
  it.body
  v(1.5em)
  }
  else{
   it.body
  v(1.5em)  
  }
}
= Einleitung:

== Motivation und Problemstellung

// - heutige Zeit - digitalisierung, lernen durch gamifizierte Apps. auch beim Musikinstrumenten. 
// - lernapps fokusieren auf das Lernen des Instruments und Spielen von Musikstücken.
// - Leute, die Spiele mit untypischen eingabegeräten spielen. silksong saxophon.
// - Spiel, bei dem der Hauptfokus nicht auf das lernen ist.
// - selber autodidaktisch klavier lernen, und stumpfes üben wird oft vermieden. Kann man spielerisch ähnliche erfolge erzielen.
// objectiver Beim selbständigen Erlenen zeigt sich häufig..

Das Klavierspielen sowie das Interesse an der Godot Game Engine und ihren Einsatzmöglichkeiten in der Spieleentwicklung stellen zentrale Motivationsfaktoren für diese Arbeit dar. Die eigene Erfahrung beim selbständigen Erlernen eines Musikinstruments zeigt, dass monotone Übungsformen oft vermieden werden, obwohl diese einen wesentlichen Beitrag zur Entwicklung motorischer Sicherheit leisten können. Zu den typischen Übungen des Klavierspiels zählt unter anderem das wiederholte Spielen von Tonleitern und Etüden. Letztere sind kurze Musikpassagen, die sich gezielt mit bestimmten spieltechnischen Herausforderungen befassen. Durch solche Übungen werden sowohl die Fingerfertigkeit und -ausdauer als auch die mentalen Repräsentationen der Klaviatur gefördert. Der grundlegende Ansatz dieses Projekts besteht darin, diese Effekte durch einen spielerischen Umgang zu realisieren, um Klavierspielern eine alternative Herangehensweise zum Üben von Tonleitern anzubieten. Aus dieser Motivation ergibt sich die Fragestellung: Wie lässt sich ein Spiel gestalten, dessen Spielmechaniken auf Grundlage von der Klaviatur als Eingabegerät und musiktheoretischen Elementen basieren? 


== Ziel der Arbeit

// - Das Ziel dieser Arbeit ist ein Konzept eines Videospiels zu entwerfen, welches die Klavitur als Eingabegerät verwendet. 
// - Tonleiter als relationale Input für Aktionen
// - Ein Spiel, welches musikalische Aspekte als Grundlage nimmt, Fertigkeiten an der Klaviatur trainiert oder Tonleiter trainiert, das in einer spielerischen herangehensweise.
// - Lernerfolg durch Spielen. Tonleiter und sicherer Umgang mit der Klaviatur.
// TODO designueberlegungen, anschliessend technische umsetzung und das fertige system evaluiert
// todo unterhaltungsspiel mit impliziter Wissensvermittlung. 


Das Ziel der Arbeit ist es, ein Konzept für ein Videospiel zu entwerfen und dieses mit der Godot Game Engine umzusetzen. Bei diesem Spiel wird die Klaviatur als Eingabegerät verwendet. Musikalische Aspekte und die Beschaffenheit der Klaviatur dienen als Grundlage für die Spielmechaniken. Durch das Spielen sollen Fertigkeiten an der Klaviatur geübt werden und die Vertraulichkeit mit der Klaviatur gestärkt werden. Der Fokus des Spiels zielt auf das Üben von Tonleitern ab.

#pagebreak()
== Aufbau der Arbeit

// TODO wenn more is done

Die Arbeit ist in acht Kapitel gegliedert. Das folgende Kapitel vermittelt die Grundlagen zum Verständnis des Konzepts und der Umsetzung und behandelt das Lernpotenzial und die Interaktion mit Videospielen, musikalische Grundlagen und die Entwicklung von Videospielen mit der Godot Game Engine. In Kapitel 3 wird das Spielkonzept entwickelt, was zu einer Anforderungsanalyse führt. Kapitel 4 beschreibt die Umsetzung des Spiels. Der daraus resultierende Prototyp wird in Kapitel 5 durch einen Spieltest evaluiert. Kapitel 6 enthält eine Bewertung, die sich auf die Anforderungen aus der Evaluierung bezieht. Es folgt eine Reflexion über die Umsetzung. Schließlich wird die Arbeit mit einer Zusammenfassung und einem Ausblick abgeschlossen.

#pagebreak()
// Mittelteil:
= Grundlagen

//todo einleitungstext
Dieses Kapitel soll die theoretischen Grundlagen vermitteln, die für die Entwicklung eines Videospiels erforderlich sind. Es werden die verschiedenen Eingabegeräte behandelt, die in Videospielen zum Einsatz kommen. Außerdem werden die Spielmechaniken und Funktionen relevanter Videospiele und Lernsoftware vorgestellt. Wichtige Begriffe aus der Musiktheorie werden erläutert, um das Verständnis der musikalischen Aspekte des Spielkonzepts zu erleichtern. Anschließend folgt eine Einführung in die Game Engine Godot.

== Implizites Lernen 
 
Implizites Lernen beschreibt den Erwerb von Fähigkeiten oder Wissen durch Aktivitäten, die nicht speziell auf dieses Ziel ausgerichtet sind.@implicit

Die Wirkung des unbewussten Lernens zeigt sich auch in Videospielen. Die 2007 von James Paul Gee veröffentlichte Studie, "Good Video Games and Good Learning", zeigt, dass verbesserte strategische Denk- und Problemlösungsfähigkeiten positive Nebenerscheinungen bei der Nutzung von Videospielen sein können.@gamelearn
// todo source James Paul Gee published several influential works in 2007, most notably Good Video Games and Good Learning


== Human Machine Interaction
 //todo find good source
Das Themengebiet Human Machine Interaction befasst sich mit der Gestaltung und Nutzung von Schnittstellen, über die Menschen und Computersysteme miteinander interagieren. In Bezug auf Videospiele sind dies die Eingabegeräte, die definieren, wie die Spieler die Information an das System senden, sowie das Feedback der Videospiele, das die vom Computersystem ausgehenden Informationen an den Menschen übermittelt.@hmi

Ein Beispiel für Mensch-Maschine-Interaktion, das in diesem Projekt eine zentrale Rolle spielt, ist das Musical Instrument Digital Interface (MIDI). Es ist ein Schnittstellenstandard, der für die Kommunikation zwischen Computern und Audiogeräten verwendet wird. Die übertragenen Daten bezeichnen eher die Interaktion als ein Audiosignal. Ein Tastendruck wird beispielsweise durch Tonhöhe und Anschlagstärke beschrieben.@midi

Die am häufigsten verwendeten Eingabegeräte für Videospiele sind Maus und Tastatur, Gamecontroller und Touchscreens auf Mobilgeräten. @fig:inputdevices zeigt einen Vergleich dieser Eingabegeräte im Zusammenhang mit Videospielen. 
#figure(
  table(
    columns:3,
    align: (left, left, left),
    stroke: 0.5pt,
    table.header([*Eingabegerät*], [*Vorteile*], [*Nachteile*]),
    [Maus & Tastatur],
    [- hohe Präzision
    - viele belegbare Tasten
    - schnelle Reaktionszeiten], 
    [- ungeeignet für Couch-Gaming],
    [Gamecontroler], 
    [- ergonomisch
    - Analoge Eingabe], 
    [- geringe Präzision 
    - begrenzte Tastenanzahl],
    [Touchscreeen], 
    [- intuitiv
    - Gestiken,], 
    [- unpräzise 
    - verdeckt Sichtfeld]
  ),
  caption: [Vergleich verschiedener Eingabegeräte]
)<fig:inputdevices>

Des Weiteren gibt es Eingabegeräte mit spezifischem Anwendungsbereich, die für bestimmte Spielgenres oder Interaktionsformen entwickelt wurden.
- *Gitarren-Controller*: Gitarrenförmige Eingabegeräte für Rhythmusspiele
- *Lenkradcontroller*: Lenkradbasierte Eingabegeräte für Rennspiele
- *Motion Controller*: Bewegungsbasierte Eingabegeräte, die Körper- oder Handbewegungen erfassen.
- *Dance Pad*: Eingabegeräte mit druckempfindlichen Feldern für Musik- und Tanzspiele.



== Relevante Videospiele und Software

Um den für diese Arbeit entwickelten Spielprototyp in einen Kontext zu setzen, ist es notwendig, kurz auf andere Spiele auf dem Markt einzugehen, die in ähnliche Nischen passen. Ein Vergleich kann auf der Grundlage ihrer Verwendung von Rhythmusmechaniken, Lernzielen oder einem untypischen Eingabegerät erfolgen.

=== Rhythmusbasierte Unterhaltungsspiele

Guitar Hero (2005) ist ein beliebtes Rhythmusspiel, das für ein bestimmtes Eingabegerät konzipiert wurde. Dieses Spiel wird mit einem Gitarren-Controller gespielt, wobei die Tasten farblich gekennzeichnet sind. Der Spielverlauf erfordert präzises Timing. Das Spiel zeigt eine Referenz zum verwendeten Eingabegerät an und integriert diese in die visuelle Darstellung. @guitarhero

Crypt of the Necrodancer (2015) ist ein Rhythmus-basiertes Spiel, in dem die Spielereignisse in Zeitintervallen stattfinden. Die Eingabe des Spielers für Bewegungen und Kampfaktionen muss auch in diesen Zeitintervallen geschehen. Die Eingaben des Spielers für Bewegungen und Kampfaktionen müssen ebenfalls innerhalb dieser Intervalle erfolgen. Der Spieler befindet sich in einem Dungeon und muss verschiedene Monster besiegen. Die Beschränkung auf eine Aktion pro Grundschlag macht die Wahl der Aktion bedeutungsvoll und fordert den Spieler heraus, schnelle und kritische Entscheidungen zu treffen. Das Spiel nutzt Tempowechsel für die Spielmechanik und die Anpassung des Schwierigkeitsgrades.@necrodancer

=== Lernorientierte Software

Synthesia (2006), Rocksmith+ (2011) und Simply-Piano (2015) sind Anwendungen, die für das gezielte Erlernen eines Instruments entwickelt wurden. Das Instrument selbst wird als Eingabegerät verwendet. Die Hauptfunktionen dieser Software sind die visuelle Darstellung der zu spielenden Töne und die Überprüfung der korrekten Eingabe.@synthesia @rocksmith @simply

=== Einordnung 

Das Ziel dieser Arbeit ist die Entwicklung eines Videospiels, das die beiden betrachteten Anwendungsgruppen miteinander verbindet, nämlich ein Unterhaltungs-Rhythmusspiel, bei dem das Instrument als Eingabegerät verwendet wird. Ein Merkmal von lernorientierter Software ist die Ausführung einer objektiv korrekten Handlung: das korrekte Spielen von Noten, d. h. explizites Lernen. Im Gegensatz dazu steht eine Auswahl von Handlungen, bei der der Spieler Entscheidungen treffen kann. Dies wird in Kapitel 3 näher diskutiert. 

// == Musikgrundlagen
//   -fft spektrumsanalyse
//   === klaviatur
//   - klaviatur beschreiben, abbildung
//     - tasten 
//     - toene
//     - tonleiter
//     - oktave
//   - midi
//   - input mapping - note - aktion
//   - grundschlag, tempo, takt

== Musikgrundlagen

Bei der Konzeption eines Spiels, das die Klaviatur als Eingabegerät verwendet, ist es notwendig, die Grundlagen der Musiktheorie zu erklären. Diese Grundlagen bilden die Basis der Spielelemente. Die Klaviatur ist eine Abfolge von Tasten, denen jeweils eine klar definierte Tonhöhe zugewiesen ist. In der Musik wird der Übergang zur benachbarten Taste als Halbton bezeichnet. Die Struktur der Tasten auf einer Klaviatur wiederholt sich nach 12 Tasten. Dieser Abstand wird als Oktave bezeichnet, wobei das Verhältnis der Frequenzen der beiden Töne 1:2 beträgt, also doppelt so hoch ist. 

Eine Tonleiter definiert eine Folge von Übergängen. Diese Arbeit beschränkt sich auf Dur- und Moll-Tonleiter, die in der westlichen Welt am häufigsten verwendet werden. Im Folgenden wird die Struktur der Übergänge einer Tonleiter gezeigt, wobei G für Ganztonschritte und H für Halbtonschritte steht. 

Die Struktur einer Dur-Tonleiter:
- G-G-H-G-G-G-H
Die Struktur einer Moll-Tonleiter:
- G-H-G-G-H-G-G
Die Tonleiter können von jedem beliebigen Ton starten und am Ende nahtlos wiederholt und weitergespielt werden. @fig:tonleiter zeigt die Klaviatur mit gekennzeichneter A-Dur-Tonleiter. Die Position der Note in einer Tonleiter wird als Tonleiterstufe bezeichnet. @musicbasics

#figure(
  image("Piano_With_A_Major.png", width: 70% ),
  caption: [Klaviatur mit A-Dur Tonleiter @keyboard],
  
)<fig:tonleiter>

== Godot Game Engine
//maybe add platforms linux, windows, macos, mobile android ios, web
Godot wird als zentrale Entwicklungstechnologie für die Implementierung des Prototyps verwendet. Es handelt sich um eine Game Engine, die sich für die Entwicklung von 2D- und 3D-Videospielen eignet. Eine Game Engine bietet eine einheitliche Grundausstattung von Werkzeugen, die für die Spieleentwicklung häufig benötigt werden. Godot ist ein gemeinschaftsorientiertes Open-Source-Projekt, dessen Weiterentwicklung kontinuierlich von der Godot-Community durchgeführt wird. Die Game Engine ist unter der MIT-Lizenz frei verfügbar. @godotIntro

Das Konzept hinter Godot ist die Verwendung von Nodes und Szenen als Abstraktionen für Objekte. Nodes können hierarchisch miteinander verbunden und als Szenen gruppiert werden. Zur Laufzeit besteht das Spiel aus einem Szenenbaum, der alle geladenen Nodes enthält. Diese Architektur aus Nodes und Szenen ermöglicht die Wiederverwendung von erstellten Spielobjekten und führt zu Modularität. @fig:rootscene zeigt den Szenenbaum des Spiels zur Laufzeit.

#figure(
  image("LevelScene.png", width: 50%),
  caption: [Szenenbaum zur Laufzeit],
)<fig:rootscene>

Im Folgenden wird ein kurzer Überblick über die Funktionen und Kernkonzepte von Godot vorgestellt.

*Signals*

Signals werden für die Kommunikation zwischen zwei Nodes ohne direkte Verbindung verwendet. Sie ermöglichen eine saubere Entkopplung von Spielobjekten.

*Kollision*

Die Kollisionserkennung ist ein wichtiger Bestandteil der Spieleentwicklung. Kollisionen dienen als Auslöser für weitere Spiellogik. Um zu bestimmen, welche Spielobjekte miteinander kollidieren können, können die Kollisionsebene und die Kollisionsmaske festgelegt werden.@collision


*Gruppen*

In Godot können Gruppen erstellt werden. Diese können global definiert oder auf eine Szene beschränkt werden. Die Gruppenzugehörigkeit eines Spielobjekts ermöglicht eine organisierte Spielarchitektur. Außerdem erleichtert sie den Zugriff auf Spielobjekte, was für die Kollisionsüberprüfung nützlich sein kann.

*Autoload*

Bei der Entwicklung von Spielen besteht häufig die Anforderung, Informationen global verfügbar zu halten. In Godot können zu diesem Zweck sogenannte Autoloads verwendet werden. Dabei handelt es sich um Skripte, die beim Start der Anwendung geladen und global zugänglich gemacht werden. Autoloads eignen sich für administrative Aufgaben wie das Wechseln von Szenen und das Speichern globaler Zustände, beispielsweise von Punkteständen.@godotAutoload

*GDScript*

Godot unterstützt die Verwendung von GDScript, C\# und Visual Scripting für die Programmierung der Spiellogik. Diese Arbeit verwendet ausschließlich GDScript, eine von Godot bereitgestellte Programmiersprache. Sie ist nah an der Engine gekoppelt und ermöglicht schnelle Entwicklung der Spiellogik. Darüber hinaus ist sie eine einfach zu verstehende Programmiersprache mit ähnlicher Syntax wie Python.@gdScript


#pagebreak()
//todo mehr begründen
= Konzeption
In diesem Kapitel wird zunächst der Lösungsansatz erörtert und die Zielgruppe bestimmt. Anschließend wird das Spielkonzept detailliert erläutert, begleitet von Erklärungen zu den Spielmechanismen und Spielelementen. Auf Grundlage des Konzepts wird dann eine Anforderungsanalyse erstellt.

== Lösungsansatz
Der Kern des Spielkonzepts ist es, die Aktionen des Spielers auf die Noten einer Tonleiter zu legen. Der Spieler kann vor dem Spielstart auswählen, in welcher Tonleiter gespielt wird. Die Belegung der Aktionen ist in Relation zur ausgewählten Tonleiter. Somit wird die erste Aktion immer durch das Spielen des Grundtons einer Tonleiter ausgeführt. Diese Designentscheidung wurde getroffen, um die Vertraulichkeit einer Tonleiter durch das Spielen zu stärken. Die Belegung der Aktion in Relation zur Tonleiter erzielt eine Assoziation zwischen Aktion und Tonleiterstufe. Die Spielmechaniken werden mit Bezug auf die Klaviatur als Eingabegerät und musiktheoretische Elemente entworfen. Das Spielkonzept ordnet sich zwischen Unterhaltungsspielen mit rhythmischen und musikalischen Elementen und lernorientierter Software.

== Zielgruppe
//probably more scientific it's too much sellout lol
Die Zielgruppe sind Klavierspieler, die eine alternative Methode zum Üben von Tonleitern anwenden möchten. Der Schwerpunkt liegt nicht auf dem explizietem Lernen, sondern vielmehr darauf, durch Unterhaltung einen Nebeneffekt zu erzielen, nämlich das implizite Lernen von Tonleitern und das Vertrautwerden mit der Klaviatur. Für Anfänger kann es beim Lernen der Tonleiter unterstützen, während es für Fortgeschrittene eine unterhaltsame Herausforderung sein kann.

== Spielkonzept

//TODO redo add keyboard -> tricky mechanics no movement. automatic targeting
//todo redo wording so lange wie moeglich
Scale Caster ist ein Rhythm Spellcasting Survival Game. Der Spieler kann verschiedene Zauber auslösen, indem er die Noten einer Tonleiter spielt, um angreifende Gegner zu bekämpfen. Die Gegner erscheinen zufällig und greifen den Spieler an. Der Schwierigkeitsgrad steigt mit der Zeit, und das Hauptziel ist es, so viele Gegner wie möglich zu besiegen, bevor der Spieler dreimal getroffen wird, wodurch das Spiel endet.


// === Limitierung des Eingabegerät
///todo
// - beschaffenheit der kalviatur = herausforderung von anvisieren und bewegung. //Designentscheidung: kein movement und autotargting, dafuer aktionen fuer //unterschiedliche zauber zu verwenden und verbindung dieser zauber als zentrale //spielmechanik zu entwickeln.


=== Zauber:
//TODO Tonleiterstufe
Durch die Zuordnung von Zaubern zur Tonleiter sollen beim Spielen kognitive Verbindungen geschaffen werden. Um diesen Effekt zu verstärken, werden den Zaubern sehr markante Farben und Symbole zugewiesen. @fig:ZauberSymbole zeigt die grafische Umsetzung der Zaubersymbole.

#figure(
  image("SpellIcons.png", width: 50%),
  caption: [Zauber Symbole],
)<fig:ZauberSymbole>


Das Konzept für die einzelnen Zaubern wurde so gewählt, dass sie unterschiedliche Aufgaben erfüllen. @fig:zaubertable zeigt die Beschreibungen der Zauber. Diese Entscheidung wurde getroffen, um die Spieler zu ermutigen, unterschiedliche Noten zu verwenden.

#figure(
  table(
    columns: 3,
    align: (left,left,left),
    stroke: 0.5pt,
    table.header([*Tonleiterstufe*], [*Zauber*], [*Beschreibung*]),
    [1.], [Orb], [Projektil, dient als Allzweckwaffe] ,
    [2.], [Punch], [Rückstoß, kurze Reichweite],
    [3.], [Beam], [Energiestrahl, hohe Reichweite, mehr Schaden auf hoher Distanz],
    [4.], [Wave], [durchdringendes Projektil, Schaden steigt mit jedem getroffenen Gegner],
    [5.], [AoE], [Flächenschaden, durch jeden Gegner in Reichweite steigt der Schaden],
    [6.], [Slow], [Verlangsamung in einem Bereich],
    [7.], [Wall], [Blockade]
  ),
  caption: [Beschreibung der Zauber]
)<fig:zaubertable>

=== Rhythmus und Tempo
//Add visuelle und auditive darstellung
//Schläge pro minute
Bei einem Rhythmusspiel werden die Zauber auf den Grundschlag gespielt, und zwar mit einer Geschwindigkeit von einem Zauber pro Grundschlag. Wenn der Zauber präzise gespielt wird, gibt es einen Bonus durch Verstärkung des Zaubers und erhöhte Punkte. Das Tempo kann vor Spielbeginn ausgewählt werden. Die Spielgeschwindigkeit wird entsprechend dem Tempo skaliert. So kann man bei unbekannten Tonleitern langsamer spielen und bei bekannten Tonleitern den Schwierigkeitsgrad erhöhen. Das einstellbare Tempo macht das Spiel auch für Anfänger geeignet. Für fortgeschrittene Klavierspieler kann ein hohes Tempo eine Herausforderung darstellen und den Spielspaß erhöhen.

=== Zauberkette
Eine wesentliche Spielmechanik ist das Aneinanderreihen der Zauber. Eine Zauberkette beginnt bei der Position des Spielers. Jeder weitere Zauber, der auf dem folgenden Grundschlag gespielt wird, beginnt von der Position des vorherigen Zaubers. Es können maximal vier Zauber hintereinander gespielt werden. Wird die maximale Anzahl überschritten oder ein Grundschlag ausgelassen, beginnt die Kette erneut von der Position des Spielers. Während der Zauberkette sammeln sich Bonusse für präzise gespielte Noten an, was einen Anreiz schafft, möglichst lange und präzise Zauberketten zu spielen. 

Das wiederholte Spielen einer Note sollte vermieden werden. Außerdem sollte der Spieler dazu angeregt werden, verschiedene Oktaven zu verwenden. Um diese Anforderung zu erfüllen, ist das wiederholte Spielen einer Note in einer Zauberkette untersagt. Die gleiche Note kann jedoch in einer anderen Oktave gespielt werden. Somit ist die Verwendung derselben Zauber in einer Zauberkette weiterhin möglich. 

Diese Spielmechanik soll es den Spielern ermöglichen, kreative Kombinationen von Zaubersprüchen zu erstellen, wodurch die Harmonie zwischen den Noten dargestellt wird. Die Begrenzung auf vier Zaubern wurde aufgrund der 4/4-Taktart gewählt. Dies entspricht einem typischen Musikszenario, das Spieler außerhalb des Spiels erleben würden.


=== Gegnerwellen

Der Schwierigkeitsgrad wird durch Wellen von Gegnern erhöht. Mit jeder überstandenen Welle steigt die Anzahl der Gegner oder die Zusammensetzung der Gegner wird schwieriger. Ein Gegner kann durch verschiedene Attribute verstärkt werden, und bei einer fortgeschrittenen Wellenzahl ist eine Kombination mehrerer Attribute möglich.

Die Attribute sind:
- Erhöhte Gesundheitspunkte
- Erhöhte Geschwindigkeit
- Immunität gegen einen bestimmten Zauber

Unterschiedliche Verhaltensweisen, beispielsweise wie Gegner in einer Welle erscheinen, sollten für Abwechslung sorgen. Gegner können entweder nacheinander oder mehrere gleichzeitig erscheinen. Die Position, aus der die Gegner kommen, sollte sich ebenfalls zwischen den Wellen ändern. Gegner können aus zufälligen Positionen kommen, alle Gegner können aus derselben Position kommen oder sie können ausschließlich aus einer bestimmten Richtung kommen. Diese unterschiedlichen Verhaltensweisen sollen Zauber teilweise mehr oder weniger effektiv machen. Dies soll zum Spielen von unterschiedlichen Noten motivieren.

// == Visuelle und akustischer Darstellung
// Lebenspunkte des Spieler Werden Angezeigt
// Spellchain soll in einer HUD dargestellt werden
// das tempo soll visuell und akustisch dargestellt werden


== Speichern der Highscores
Da der Spieler verschiedene Tonleiter und Tempi auswählen kann, wird für jede mögliche Kombination der Highscore gespeichert. Die Highscores werden so gespeichert und geladen, dass die Punktzahl über mehrere Spielsitzungen hinweg persistiert bleibt. Damit soll dem Spieler sein Fortschritt gezeigt werden.

== Anforderungsanalyse

Nachdem das Spielkonzept im Detail erklärt wurde, kann eine Anforderungsanalyse erhoben werden.

*Funktionale Anforderungen*

- *FA1* Das Spiel soll über MIDI-Noten erkennen.
- *FA2* Das Spiel soll mit Mikrofon Eingabe Noten erkennen.
- *FA3* Die Spielaktionen sollen durch das Spielen einer Note erkannt werden, wobei die Zuordnung zur Tonleiter erfolgt.
- *FA4* Die Tonleiter soll auswählbar sein.
- *FA5* Das Tempo soll einstellbar sein.
- *FA6* Die Spielgeschwindigkeit soll mit ausgewähltem Tempo skalieren.
- *FA7* Das Spielen der Aktionen im Rhythmus soll belohnt werden.
- *FA8* Die Aktionen (Zauber) sollen sich aneinanderreihen lassen.
- *FA9* Die Aktionen (Zauber) sollen Gegner automatisch anvisieren.
- *FA10* Die Schwierigkeit soll während einer Spielsession steigen.
- *FA11* Der Rhythmus soll visuell und auditiv dargestellt sein.
- *FA12* Die Highscores sollen gespeichert und geladen werden.
- *FA13* Die Highscores sollen angezeigt werden.

*Nichtfunktionale Anforderungen*

- *NFA1* Das Spiel soll bei mindestens 60 FPS stabil laufen.
- *NFA2* Die Latenz zwischen Spielen der Note und Spielaktion soll unter 50 ms betragen.
- *NFA3* Das Spiel soll bei unerwarteter Eingabe oder MIDI-Fehlern nicht abstürzen.

#pagebreak()
= Implementation
Dieses Kapitel der Arbeit beschreibt die Umsetzung des geplanten Spielkonzepts. Zunächst werden die verwendeten Hardware und Software untersucht. Anschließend wird der Entwicklungsprozess beschrieben.

== Entwicklungsumgebung

Für die Umsetzung des Projekts wurde Godot in der Version 4.5 verwendet. NeoVim Version 0.11.1 wurde für das Erstellen des Quellcodes verwendet. Godot ermöglicht es, externe Editoren in den Workflow einzubinden. Dafür ist die Einrichtung von Language Server Protokoll (LSP) mit dem Godot-Editor benötigt. Das ermöglicht die Verwendung von Intellisense, Zugriff auf die Godot-Dokumentation aus einem externen Editor. Für die Versionskontrolle wurde Git verwendet. Die Erstellung von grafischen Elementen, einschließlich Sprites, Animationen und UI-Elementen, wurde mit Krita Version 5.2.2 umgesetzt. Für die Audioaufnahme und -bearbeitung wurde Audacity Version 3.4.2 verwendet. Die Musik für das Hauptmenü wurde mit Strudel erstellt. Strudel ist eine Plattform für Live-Coding-Musik, bei der Musik durch das Schreiben von Code in Echtzeit erzeugt wird.

Die Entwicklung erfolgte auf einem Linux Mint 22.1-Rechner mit einer AMD Ryzen 5 3600 CPU, einer Nvidia GeForce GTX 1080 und 16 GB RAM. Das Huion KAMVAS Pro 13 Drawing Tablet wurde zusammen mit Krita zur Erstellung der Assets genutzt. Für die Aufnahmen wurde das Rode NT1-A verwendet. Schließlich kam während der Entwicklung und beim Testen das MIDI-fähige E-Piano Roland FP-10 zum Einsatz.


#pagebreak()
== Eingabesystem

Die Implementierung der Eingabelogik und der Spielmechanik steht im Mittelpunkt der Entwicklung des Videospiels. Im folgenden Abschnitt wird beschrieben, wie die entsprechende Aktion durch das Spielen einer Note einer Tonleiter ausgelöst wird. Anschließend wird die Implementierung der Spielmechanik behandelt. Zunächst werden wichtige Skripte erläutert, die für die Verwaltung des Spiels zuständig sind:
  - `GameManager:` Zuständig für das Wechseln von Szenen und Speichern von Spieldateien.
  - `ScaleManager`: Verwaltet die ausgewählte Tonleiter und übersetzt Note zur Aktion
  - `TempoManager`: Verwaltet das ausgewählte Tempo. Dies wird für die Skalierung der Spielgeschwindigkeit benötigt.
Diese Skripte werden in den Projekteinstellungen unter Autoload gespeichert.


Es werden zwei Lösungen implementiert, um die Eingabe von Aktionen über die Klaviatur zu ermöglichen. Für elektronische Geräte wird MIDI verwendet. Bei akustischen Geräten erfolgt die Implementierung durch Aufzeichnung mit einem Mikrofon. Die Klasse `InputManager` wird erstellt und zum Autoload hinzugefügt. Der `InputManager` verwaltet die aktive Eingabemethode und dient als Schnittstelle zur weiteren Spielelogik. Die Informationen werden über ein `Signal` in einer `NoteEvent`-Klasse übertragen, die Informationen über die Note, die Oktave und die Art des Zaubers beinhaltet. @fig:input zeigt den Informationsfluss von der Eingabe einer Note bis zur Auswirkung in der Spiellogik.
#figure(
```pintora
sequenceDiagram
  participant [<actor> Spieler]
  Spieler->>ScaleManager: Tonleiter Auswahl
  Spieler->>MidiInput: spielt Note über MIDI-Gerät
  MidiInput->>MidiInput: Erzeugt NoteEvent
  MidiInput->>InputManager: sendet NoteEvent 
  InputManager->>ScaleManager: sendet gespielte Note
  ScaleManager->>ScaleManager: berechnet Aktion aus der ausgewählten Toneleiter und Note
  ScaleManager->>InputManager: sendet Aktion 
  InputManager->>InputManager: NoteEvent wird mit Aktion erweitert
  InputManager->>GameLogic: sendet NoteEvent
```,
  kind: image,
  caption:[Eingabesystem mit MIDI]
)<fig:input>
#pagebreak()
*MIDI*

Um Eingaben von MIDI-Geräten zu erfassen, werden Informationen aus einem `InputEventMidi` in einem Skript ausgelesen. Die Note und die Oktave werden aus dem `Pitch`-Parameter des `InputEventMidi` berechnet. Das Ergebnis wird schließlich als `NoteEvent` an den `InputManager` gesendet.@godotMIDI


*Mikrofon*

//erklaeren was fft, spektrumsanalyse ist
Die Eingabe von akustischen Geräten wird realisiert, indem zunächst die Mikrofonaufnahme in Godot aktiviert wird. Dazu muss die Audioeingabe in den Projekteinstellungen von Godot aktiviert werden (Project Settings -> General -> Audio -> Driver -> Enable Input). Anschließend kann dem Projekt ein neuer Audiobus hinzugefügt werden (@fig:audiobus). 
#figure(
  image("AudioBus.png"),
  caption: [Audio Record Bus],
)<fig:audiobus>

Die Effekte `Record` und `SpectrumAnalyzer` werden dem neuen Audio-Bus hinzugefügt. `Record` ermöglicht die Aufnahme über ein Mikrofon. `SpectrumAnalyzer` wird benötigt, um eine Spektrumsanalyse über eine Fast-Fourier-Transformation (FFT) durchzuführen. FFT ist ein Algorithmus, der die Amplitude von Frequenzen aus einer Audioquelle in Echtzeit berechnet.@fft Der `SpectrumAnalyzer` kann für einen Frequenzbereich die Magnitude berechnen. Dieser Ansatz stammt aus dem Godot-Demoprojekt zur Anzeige eines Audiospektrums.@godotSpectrum  Die Frequenzbereiche werden für die Noten auf der Klaviatur berechnet und mit dem `SpectrumAnalyzer` die lauteste Note ermittelt. Sobald sich eine Note ändert und die Lautstärke einen Schwellwert überschreitet, wird ein `NoteEvent` gesendet.

#pagebreak()
Der nächste Teil dieses Kapitels befasst sich mit den Kernelementen des Spiels. Es werden die Implementierung von Zaubern und die Umsetzung von Zauberketten erläutert. Ein weiterer Bestandteil ist der Belohnungseffekt, der durch präzise Eingaben im Rhythmus erzielt wird.

Eine Architekturentscheidung war es, eine `Damage`-Klasse zu definieren, die bei Interaktionen zwischen Zaubern und Gegnern verwendet wird. @fig:damage zeigt die Parameter der Klasse. Dieser Beschluss reduziert die Komplexität beim Umgang mit verschiedenen Zaubereffekten.
#figure(
  ```Python
  class_name Damage
  var damage: float = 0.0
  var knockback_damage: float = 0.0
  var knockback_strength: float = 0.0
  var knockback_direction: Vector2 = Vector2.ZERO
  var slow_speed_mult: float = 1.0
  var slow_duration: float = 1.0
  var bonus: float = 1.0 #Accuracy Rhythm Bonus
  var source: Notes.Action 
  ```,
  gap: 1em,
  caption:[Damage Klasse]
)<fig:damage>



== Zauber
 

*Orb*
// #figure(
//   image("SpellOrb.png"),
//   caption: [Zauber Orb],
// )<fig:orb>

Zuerst wird eine neue Szene erstellt mit `Node2D` als Root-Element. Dann wird ein `Area2D` Node erstellt, der in diesem Fall zu `Spell` wird. Als Nächstes wird ein `CollisionShape2D` Node hinzugefügt, damit Kollisionen erkannt werden können. Wird eine Kollisionsprüfung durchgeführt, um festzustellen, ob es sich bei dem kollidierenden Objekt um einen Gegner handelt. Ist dies der Fall, wird dem Gegner Schaden zugefügt. Ebenfalls besitzt das Skript die Logik für die Bewegung. @fig:SceneOrbZauber zeigt die Szene des `Orb`-Zaubers. 

#figure(
  image("SpellSceneOrb.png", height: 30%),
  caption: [Szene des Orb Zaubers],
)<fig:SceneOrbZauber>

Sobald die Kollision mit einem Gegner erfolgt, wird der `Spell` Node gelöscht, während die anderen Nodes intakt bleiben. Der Grund dafür ist, dass die Position des `Orbs` weiterhin für die Zauberketter benötigt wird. Das Icon wird sichtbar gemacht und dient als visuelle Darstellung für den Spieler.

Die Implementationen der Zauber haben viele Gemeinsamkeiten. Es wird bei den folgenden Zaubern auf wesentliche Unterschiede in der Umsetzung eingegangen.

*Punch*
// #figure(
//   image("SpellPunch.png", height: 30%),
//   caption: [Zauber Punch],
// )<fig:punch>
//

Der `Punch` löst einen Rückstoß beim Gegner aus. Dies wird ebenfalls mithilfe der Kollisionserkennung implementiert, und die für den Rückstoß relevanten Parameter werden an die Klasse `Damage` übergeben. In der Logik für den Gegner wird der Rückstoß umgesetzt.

*Beam*

Die Implementation des `Beam`-Zaubers wurde mit einem Raycast realisiert. Ein Raycast ist ein Verfahren, bei dem ein Strahl in eine Richtung ausgesendet wird, um Kollisionen oder Schnittpunkte mit Objekten zu erkennen.


*Wave*

Für die Programmierung des `Wave`-Zaubers wurde mit jeder Gegnerkollision der Schaden erhöht. Die Geschwindigkeit des Projektils wird mit dem ausgewählten Tempo skaliert.

*AoE*

Bei der Kollisionserkennung wird zunächst die Anzahl der kollidierenden Gegner ermittelt und daraus der Schaden berechnet.
#pagebreak()
*Slow*

Relevante Parameter für die Verlangsamung werden zur Klasse `Damage` hinzugefügt. Die Geschwindigkeit des Gegners wird für die festgelegte Zeit reduziert.

*Wall*

Bei der Implementierung der `Wall` war es wichtig, eine andere Kollisionsebene zu verwenden. Dies ermöglicht eine einfache Umsetzung für Gegner, die gegen diesen Zauber immun sind, indem die Kollisionsmask angepasst wird.


== Zauberkette

Um die Zauberkette zu implementieren, wurde zunächst das Zeitfenster festgelegt, in dem Zauber getätigt werden können. Der Übergang zum nächsten Zeitfenster erfolgt genau in der Mitte zwischen zwei Grundschlägen. Das Intervall zwischen den Grundschlägen wird vom `TempoManager` bereitgestellt. Sobald ein Zauber eingesetzt wird, wird die Ausführung eines anderen Zaubers blockiert. Wenn ein neues Zeitfenster erreicht ist, wird die Verwendung eines neuen Zaubers freigegeben. 

Der nächste Schritt ist die temporäre Speicherung der generierten Zauber in einem Array, das die Zauberkette widerspiegelt. Dadurch wird die Position des letzten Zaubers verfügbar und kann als Startposition für den nächsten Zauber verwendet werden. Außerdem kann so die maximale Länge der Zauberkette bestimmt werden. Die Elemente aus dem Array werden gelöscht, sobald die Zauberkette ihr Maximum erreicht hat und ein neues Zeitfenster beginnt. Die Zauberkette wird auch zurückgesetzt, wenn ein Zeitfenster ausgelassen wurde.

Zusätzlich werden Informationen über die verwendete Note, einschließlich der Oktave, für eine Zauberkette gespeichert. Die Voraussetzung für die Verwendung eines Zaubers wird um die Einschränkung erweitert, dass keine Übereinstimmungen zwischen bereits vorhandenen Noten und Oktaven bestehen dürfen.

#figure(
  image("Chaining.png", height: 30%),
  caption: [Zauberkette],
)<fig:chaining>
@fig:chaining zeigt eine Zauberkette bestehend aus `Orb`, `Beam` und `AoE`.



== Zielauswahl
Die Zielauswahl erfolgt auf den nächstgelegenen Gegner, wobei die Position des letzten Zaubers in der Zauberkette als Ausgangspunkt oder bei leerer Zauberkette die Position des Spielers verwendet wird. Wird ein Gegner als Ziel durch die Verwendung eines `Orb`- oder `Beam`- oder `Wave`-Zaubers ausgewählt, wird dieser für die nächsten Zauber in der aktiven Zauberkette bei der Zielauswahl ausgeschlossen. 

== Präzisionsbonus
Bei der Verwendung eines Zaubers wird die Abweichung zum Grundschlag ermittelt. Die benötigte Zeit für einen Präzisionsbonus ist skaliert durch das gewählte Tempo. Wird ein Bonus erspielt, wird dieser bei der aktuellen Zauberkette aufgerechnet und der `Damage`-Klasse mitgegeben. Anschließend wird dem Zauber im Konstruktor die `Damage`-Instanz mitgegeben,  was zu einem erhöhten Schaden führt. @fig:rhythm zeigt die visuelle Darstellung bei präziser Eingabe.
#figure(
  image("Rhythm.png"),
  caption: [Visueller Effekt des Präzisionsbonus],
)<fig:rhythm>


// #figure(
// ```pintora
//  activityDiagram
//   switch (NoteEvent)
//   case ( Zeitfester belegt )
//     end
//   case ( Note und Oktave vorhanden )
//     end
//   case ( valide )
//     :Bonus Berechnung;
//     :Damage Klasse instanziieren;
//     :Zauber instanziieren mit Damage;
//     :Zauber in Zauberkette hinzufügen;
//   endswitch
// ```,
//   kind: image,
//   caption:[Präzisions Bonus]
// )<fig:bonus>

== Gegner und Gegnerwellen

Der Root-Node der Gegner-Szene ist ein Node `CharacterBody2D`, der Funktionen für die Bewegung im zweidimensionalen Raum bereitstellt. `CharacterBody2D` benötigt einen `CollisionShape2D` für die Kollisionserkennung während der Bewegung. Um den Angriff auf den Spieler zu implementieren, wird ein `Area2D` erstellt mit einer weiteren `CollisionShape2D`, die als Hitbox dient und dem Spieler bei einer Kollision Schaden zufügt. `AnimatedSprite2D`-Nodes wurden für die grafische Darstellung verwendet. Die Bewegung und die Effekte der Verstärkungen wurden in das Gegner-Skript implementiert. Die Immunität gegen Zauber wurde an einer zentralen Stelle im Code implementiert, da die Klasse `Damage` die Art des Zaubers angibt. Bei der Immunität gegen den `Wall`-Zauber wird die Kollisionsmaske so geändert, dass Kollisionen mit diesem Zauber nicht mehr auftreten. Wird ein Gegner besiegt, steigt die Punktzahl. Der Grundwert für die Punktzahl ist Skript definiert und steigt steigt mit jeder Verstärkung des Gegners. Die endgültige Punktzahl ist das Produkt aus dem Grundwert und dem Präzisionsbonus. Dieser Wert wird dem `GameManager` übertragen. Eine Health Bar wurde für das Feedback während des Kampfes erstellt. Für weiteres Feedback wurde ein schwebender Text implementiert, um Schadenszahlen und Immunitäten anzuzeigen, basierend auf einem Konzept, das aus einem Tutorial entstanden ist.@floatingtext 

#pagebreak()
Nach der Erstellung der Gegnerszene wurde die Szene für das Spawn-Verhalten der Gegner erstellt. In dieser `EnemySpawner`-Szene wurden sechs `Marker`-Nodes verwendet, um Spawnpunkte zu definieren. Diese befinden sich direkt außerhalb der linken und rechten Seite des Sichtfeldes. Im Skript für den `EnemySpawner` wird eine Variable definiert, welche die Anzahl der Wellen abbildet. Wenn alle Gegner einer Welle besiegt sind, erhöht sich die Wellenzahl und es erscheinen weitere Gegner. Außerdem steigt die Wahrscheinlichkeit, dass mit Verstärkung weitere Gegner erscheinen. 

Mit jeder neuen Gegnerwelle, ändert sich das Verhalten wie die Gegner ins Kampfgeschehen eintreten. Dazu wurde ein räumliches und zeitliches Spawnverhalten definiert. Diese werden zufällig gewählt bei jeder neuen Gegnerwelle.

*Räumliches Spawnverhalten*

- Die Positionen werden zufällig gewählt
- Gegner erscheinen vom selben Punkt 
- Gegner erscheinen nur von einer Seite
- Gegner erscheinen abwechselnd von rechts und links

*Zeitliches Spawnverhalten*
- Gegner erscheinen nacheinander in gleichen Intervallen
- Gegner erscheinen in Gruppen, wobei die Größe abhängig von der Wellenanzahl ist



== Spieler
//todo player grafics
//todo sprite2d und animatedsprite2d
//todo3 hp
Die meisten Spielerinteraktionen wurden im `SpellManager` umgesetzt. Im Skript für den Spieler werden die Lebenspunkte verwaltet und Animationen gesteuert. Sobald ein Zauber eingesetzt wird, wird eine Animation mit visuellem Feedback für die Eingabe ausgeführt. Zusätzlich wurde eine kontinuierliche Animation umgesetzt, die ein Kopfnicken darstellt. Diese wird mit dem Grundschlag synchronisiert und bietet eine visuelle Darstellung des Tempos.


== Assets

Alle verwendeten Assets wurden selbst erstellt. Dies schafft eine Kohärenz in der visuellen und akustischen Darstellung des Spiels. Die grafischen Elemente wurden mit Krita erstellt. Das Einbinden der Assets erfolgte für einzelne Grafiken über den `Sprite2D`-Node. Für Animationen wurde der `AnimatedSprite2D` Node verwendet. Die Audiodaten wurden mit Audacity aufgenommen und die Musik für das Hauptmenü mit Strudel komponiert. Da der Spieler während des Spiels Töne erzeugt, wurde beschlossen, während der Spielrunde keine Musik abzuspielen. Dadurch werden Dissonanzen vermieden und der Spieler kann sich auf das Metronom konzentrieren. 

=== HUD

Das Heads-up-Display (HUD) wurde in Form eines Keytars gestaltet. Es zeigt die folgenden Informationen zum Spiel an:
- Lebenspunkte des Spielers
- Aktuelle Tonleiter
- Aktive Zauberkette
- Grundschlag, angezeigt durch blinkende LED
#figure(
  image("HUD.png"),
  caption: [Heads-Up-Display],
)<fig:HUD>
@fig:HUD zeigt das HUD mit E-Moll als Tonleiter und die aktive Zauberkette setzt sich aus `Beam` und `AoE` zusammen.


=== Speichern des Highscors

Für das Speichern, Laden und Anzeigen der verschiedenen Highscores wurde eine Datenstruktur erstellt, die alle Kombinationen aus Tempo und Tonleiter aufweist. Der Speicher- und Ladevorgang wurde anhand der Godot-Dokumentation umgesetzt.@godotsave

== Probleme und Lösungen

=== Eingabesystem


Die Godot Game Engine verfügt über ein `InputEvent`-System, womit Eingaben normalerweise verarbeitet werden. Die initiale Lösung für das Eingabesystem bestand darin, das `InputEvent` um eine `InputEventNote`-Klasse zu erweitern. Diese enthielt zusätzliche Parameter, konnte jedoch nicht über das `InputEvent`-System ausgesendet werden. Anstelle des `InputEvent`-Systems wurde die Verbindung des Eingabesystems mit der weiteren Spiellogik über ein `Signal` implementiert.

Bei der Umsetzung der Eingabe über das Mikrofon traten im unteren Frequenzbereich Störgeräusche auf, die zu einer fehlerhaften Erkennung der Noten führten. Um dieses Problem zu lösen, wurde eine Einstellung zur Begrenzung des Oktavbereichs implementiert. Außerdem muss berücksichtigt werden, dass unterschiedliche Mikrofone und Einstellungen zu unterschiedlichen Aufnahmelautstärken führen. Durch die Möglichkeit für den Spieler, die Empfindlichkeit des Mikrofons selbst zu bestimmen, kann dieses Problem behoben werden. Dies wurde erreicht, indem der Schwellenwert für die zur Notenerkennung erforderliche Lautstärke einstellbar gemacht wurde.

=== Zauber Logik

Beim Verketten von Zaubern trat ein Problem auf, bei dem die instanziierten Zauber sofort eine Kollision mit dem vorherigen Ziel auslösten. Um dieses Verhalten zu beheben, wurde die Liste der vorherigen Ziele an die Zauber übergeben und bei der Kollisionserkennung ignoriert.

Ein Problem hatte den Anschein, dass die Zauberkette gelegentlich vorzeitig endete. Dieses Verhalten trat nur auf, wenn der `Beam` einen Gegner besiegte und dann der nächste Zauber eingesetzt wurde. Die Ursache war, dass die Reichweite des `Beams` über die Begrenzung des Sichtfeldes hinaus war. Dadurch waren die folgenden Zauber auch außerhalb des Sichtfeldes. 

Eine Einschränkung der Reichweite auf den Sichtbereich war nicht ausreichend. Die Erwartung in diesem Fall ist, dass die Zauberkette von der Position des soeben besiegten Gegners weitergeht. Bei einer Einschränkung auf den Sichtbereich würde die Zauberkette am Rand des Sichtbereichs weitergehen. Die Lösung ist es, die Zauberkette von der Stelle weiterzusetzen, wo die letzte Kollision mit einem Gegner war. 

=== Gegnerbewegung
Die Bewegung der Gegner wurde zunächst als geradlinige Bewegung auf den Spielercharakter hin implementiert. Während der Designphase in Kapitel 3 war das Bewegungsverhalten des Gegners noch nicht definiert. Diese direkte Bewegung auf den Spieler hin war während der Entwicklung nicht zufriedenstellend. Um mehr Abwechslung zu schaffen, wurde ein Zufallsgenerator eingeführt. Die Bewegungsrichtung wird zufällig bestimmt und dann zum Spieler rotiert. Die Stärke der Rotation liegt in einem zufälligen Bereich zwischen 0,4 und 0,7. Diese Werte wurden explorativ ermittelt. Das Ergebnis ist eine Variation der Bewegung mit einer Tendenz zum Spieler. Die Richtungsänderung erfolgt je nach Tempo alle vier Grundschläge.  
#pagebreak()

= Evaluation
Nach Abschluss der Implementierung wird eine Evaluierung des Prototyps durchgeführt. Diese Evaluierung wird durch eine qualitative explorative Auswertung mit anschließender Richtlinie unterstützt, und ein Gespräch wird durchgeführt.

== Ziel der Evaluation
Ziel der Evaluierung ist es, die Frage zu beantworten, ob die Klaviatur als Eingabegerät für Unterhaltungsvideospiele geeignet sein könnte. 

== Testaufbau
Die Spieltests wurden auf einem Desktop-PC mit einem über MIDI angeschlossenen E-Piano durchgeführt. Zu diesem Zweck wurde das E-Piano Roland FP-10 verwendet.

== Spieletester
An der Bewertung nahmen drei Personen teil. Diese Personen werden in @fig:testpersons beschrieben. Ein weiterer Spieltest wurde mit TA in einem anderen Testaufbau durchgeführt.

#figure(
  table(
    columns: 3,
    align: (left,left,left, left),
    stroke: 0.5pt,
    table.header([*Spieletester*], [*Klaviererfahrung / Musikerfahrung*], [*Alter*]),
    [T1], [3 Jahre], [22],
    [T2], [5 Jahre], [32],
    [T3], [keine], [33],
    [TA], [Gitarre 1 Jahr], [32],
  ),
  caption: [Spieletester]
)<fig:testpersons>
#pagebreak()
== Testablauf
Die Spieletester wurden gebeten, das Spiel zunächst selbstständig zu spielen. Ihr Spielverhalten wurde beobachtet. Sie wurden aufgefordert, ihre Gedanken während des Spielens mitzuteilen. Zu Beginn spielten sie in der C-Dur-Tonleiter mit einem Tempo von 100 Schlägen pro Minute. Am Ende wurden die Spieletester gebeten, das Spiel in einer anderen Tonleiter zu spielen. Der Spieletest dauerte zwischen 10 und 15 Minuten. Anschließend wurde ein halbstrukturiertes Interview mit den Spieletestern durchgeführt.

== Gespräch
Der Zweck des Interviews war es, die subjektiven Eindrücke der Spieletester zu erfahren. Die folgenden Schlüsselfragen wurden für das Interview verwendet:
- War die Klaviatureingabe reaktionsschnell?
- Sind die Spielmechaniken verständlich?
- Gab es irgendwelche Probleme?
- Weiteres Feedback und Vorschläge.

== Abweichender Spieletest

Eine weitere Testdurchführung wurde mit TA vorgenommen, wobei eine Gitarre und ein Mikrofon als Eingabegeräte verwendet wurden. Dieser Test wurde aus der Ferne durchgeführt, indem das Spiel über eine Bildschirmfreigabe übertragen wurde. Der Test wurde mit einem Tempo von 50 Schlägen pro Minute durchgeführt. TA nahm diese Einstellung unaufgefordert vor Beginn des Tests vor und begründete dies mit mangelnden Kenntnissen der Musiktheorie. 

== Auswertung

Zu Beginn probierten alle Spieletester die verschiedenen Zauber aus, indem sie eher willkürlich auf der Klaviatur spielten. T1 und T2 spielten mit beiden Händen in verschiedenen Oktaven und verwendeten die linke Hand für eine begrenzte Auswahl an Zaubern. T3 konzentrierte sich auf Eingaben innerhalb einer Oktave.
Alle Spieletester versuchten, die Zauber rhythmisch einzugeben. In stressigen Situationen mit vielen Gegnern verlor T3 den Rhythmus.
Alle Spieletester verstanden die Spielmechanik der Verkettung von Zaubern selbständig.
T1 suchte nach einer starken Kombination von Zaubersprüchen und führte diese wiederholt aus.
Nachdem die Tonleiter geändert wurde, zeigten T1 und T2 Anzeichen von Unsicherheit. T3 beendete den Spieltest, nachdem sie kurz mit einer anderen Tonleiter gespielt hatte.
Alle Spieletester sagten, dass die Klaviatur als Eingabegerät gut reagierte.
Die grundlegenden Spielmechaniken waren verständlich und erforderten keine Erklärung, aber aus den Diskussionen wurde deutlich, dass den Spielern der Einfluss des Präzisionsbonus nicht klar war. T1 erkannte, dass der Zauber stärker wird. Den Spieletestern war nicht bewusst, dass die gesamte Zauberkette davon betroffen war.  
Die Spieletester hatten keine Probleme mit der Eingabe. T1 erwähnte, dass Zauber manchmal ins Leere fliegen, obwohl ein Gegner vorhanden ist.
In seinem Feedback sagte T1, dass eine visuelle Anzeige für das nächste Ziel zu einem besseren Spielerlebnis führen könnte.

Die Beobachtung aus dem abweichenden Spieltest zeigt vereinzelt fehlerhafte Notenerkennung. Beim Teststart stellte TA die Frage, ob eine Erklärung der Zauber vorhanden sei. Es wurde auch beobachtet, dass TA mehr Probleme hatte, die Präzisionsbonusse zu erzielen. 

Aufgrund der geringen Anzahl von Testpersonen ist das Ergebnis nicht repräsentativ. Dennoch legt die Auswertung nahe, dass die Klaviatur als alternatives Eingabegerät für Unterhaltungsvideospiele geeignet ist. Über mögliche Lernerfolge beim Spielen kann anhand dieser Auswertung keine Aussage getroffen werden. 




#pagebreak()
= Bewertung 
In diesem Kapitel wird der Prototyp anhand der Anforderungsanalyse aus Kapitel 3 und unter Berücksichtigung der Evaluierungsergebnisse bewertet. 

Das Videospiel erkennt Noten über MIDI, und dank der digitalen Eingabe über MIDI ist die Verzögerung unerheblich. Die Anforderungen *FA1* (MIDI Eingabe) und *NFA2* (Latenz unter 50 ms) wurden erfüllt.
Die Evaluierung ergab, dass die Eingabe über ein Mikrofon zu sporadischen Fehlern bei der Notenerkennung führt. Die Ursache könnte in der Einrichtung oder den Einstellungen für den Mikrofoneingang liegen. In einem Test mit sorgfältigen Einstellungen lag die Fehlererkennungsrate unter 5 %. Laute Tastenanschläge oder Hintergrundgeräusche können dies verursachen. *FA2* (Mikrofoneingang) ist teilweise erfüllt. Ein Test-Setup zeigt, dass die Verzögerung im Vergleich zum MIDI-Eingang zwischen 84 ms und 113 ms liegt. Die Tests wurden sowohl in der Dev-Build- als auch in der Release-Version durchgeführt und ergaben ähnliche Ergebnisse. Diese Verzögerung ist zu lang für die zeitkritischen Rhythmuselemente des Spiels. Der schneller Lösungsversuch, die Länge des Buffers für die FFT auf 256 Samples oder 512 Samples von 1024 Samples zu reduzieren, folgte zu vermehrten Notenerkennungsfehlern. Eine zeiteffizientere Lösung für die Notenerkennung über das Mikrofon ist erforderlich. Alternativ kann bei gleichbleibender Verzögerung auf unterschiedlichen Rechnern eine Verzögerung in der Spiellogik eingebaut werden. Die Anforderung *NFA2* (Latenz unter 50 ms) für Mikrofoneingabe ist nicht erfüllt.
#pagebreak()
Die Anforderungen *FA3* (Aktionen abgebildet auf Tonleiter), *FA4* (Tonleiter auswählbar), *FA5* (Tempo auswählbar), *FA6* (Tempo Spielgeschwindigkeit) wurden mithilfe des `ScaleManager`, des `TempoManager` und eines Hauptmenüs (@fig:menu) implementiert, das zur Konfiguration der Tonleiter- und Tempo-Einstellungen verwendet wird.

#figure(
  image("menu.png"),
  caption: [Hauptmenü],
)<fig:menu>

Die Belohnung für die genaue Eingabe des Grundschlags wurde implementiert, wodurch die Punktzahl und der Schaden erhöht wurden, und die Anforderung *FA7* (Rhythmus Belohnung) wurde erfüllt.

Die Implementierung der Zauberkette hat dazu geführt, dass auch *FA8* (Aneinanderreihen von Zauber) und *FA9* (automatische Anvisierung) implementiert wurden.

Aus der Evaluation ging hervor, dass Zauber ins Leere gehen. Der Grund dafür ist, dass ein Gegner nur einmal pro Zauberkette anvisiert werden kann. Dies ist eine Designentscheidung; andere Zauber wie `AoE` sind in dieser Situation vorzuziehen. Allerdings ist die Visualisierung einer Anzeige für die Ziele sinnvoll.

Der `EnemySpawner` erhöht die Schwierigkeit des Spielgeschehens mit der Zeit. Die Anforderung *FA10* (Schwierigkeit) ist erfüllt. Die Skalierung des Schwierigkeitsgrades muss jedoch angepasst werden, da der Beginn einer Spielrunde ereignislos erscheinen kann.

*FA11* (Darstellung des Rhythmus) wurde durch Sound und grafische Elemente umgesetzt.

Das Spiel speichert erzielte Highscores und lädt diese beim Startet des Spiels; im Hauptmenü können die Highscores in Form einer Tabelle angezeigt werden. *FA11* (Highscores speichern und laden) und *FA12* (Highscores anzeigen) wurden erfüllt.

Die Evaluierung hat gezeigt, dass ein Tutorial für dieses Spiel nützlich sein könnte. Ein interaktives Tutorial, das die Eigenschaften der Zauber, die Zauberkette und den Einfluss präziser Eingaben erklärt, würde die Userexperience verbessern.

Das Ergebnis zeigt ein Videospiel zur Unterhaltung, dass die Klaviatur als Eingabegerät verwendet. Durch das Spielkonzept wird beim Spielen die Tonleiter verwendet, was zu möglichen Verbesserungen führen kann. Wie im Kapitel 2 beschrieben, reiht sich das Spiel zwischen Unterhaltungsspielen und Lernspielen ein.



#pagebreak()
= Reflektion
Dieses Kapitel befasst sich kritisch mit der Umsetzung der Arbeit und den daraus gewonnenen Erkenntnissen.

Vor Beginn der Arbeit wurde der Lösungsansatz festgelegt, Tonleitern auf Spieleraktionen zu übertragen. Es wurden keine weiteren Anforderungen entwickelt. Zu Beginn der Arbeit wurde eine Informationsbeschaffung durchgeführt. Bestehende Spiele mit Rhythmus und Musik wurden untersucht, um ihre Spielmechanik zu ermitteln. Es wurden explizite Lernspiele und Lern-Apps untersucht. Es zeigte sich, dass Spiele, die eine Klaviatur als Eingabegerät verwenden, immer auf explizites Lernen ausgerichtet sind, wobei das Kernkonzept die korrekte Wiedergabe ist. 

Die Konzeption der Spielelemente war zu Beginn schwierig. Der breite Themenbereich der Musiktheorie führte zu Entscheidungsschwierigkeiten. Aufgrund der zeitlichen Beschränkungen dieser Arbeit wurde der Umfang auf das Wesentliche eingegrenzt und die Anforderungen festgelegt.

Nachdem das Konzept stand, begann die Umsetzung des Projekts. Dazu gehörte auch die Einarbeitung in die Godot Game Engine. Die Godot-Dokumentation ist gut gepflegt und sehr angenehm zu bearbeiten. Die Umsetzung des Spiels begann mit dem Anschluss des MIDI-fähigen E-Pianos. Dank der MIDI-Eingabeunterstützung der Godot Game Engine war dies sehr einfach. Es folgte die Implementierung der ersten Spielobjekte. GDscript war leicht zu verstehen, und es war angenehm, die Unterstützung für die Typisierung zu sehen. Dies kann für größere Teams nützlich sein. Eine Sache, die mich anfangs verwirrt hat, war, dass GDScript keine Interfaces bietet, sondern stattdessen Konzepte wie Duck Typing und Kompositionsmuster verwendet.


#pagebreak()
= Fazit und Ausblick

Durch diese Arbeit habe ich viel über die Godot-Engine gelernt, sodass ich in zukünftigen Projekten mehr Wert auf Modularität durch Kompositionen legen kann. Es gibt noch viele weitere Ideen für dieses Projekt: zusätzliche Tonleiter, z.B. Blues-Tonleitern; verschiedene Klassen für Tonleitertypen; zusätzliche Gegner und Bosse; Spezialattacken durch Akkorde und vieles mehr. Das Projekt bildet die Grundlage für viele zusätzliche Spielelemente. Die nächsten Schritte für das Spiel sind jedoch die Anpassung der Stärke der Zauber und die Erstellung einer Visualisierung für die automatische Zielsuche. Die Spielbalance muss iterativ angepasst werden, um ein gutes Spielerlebnis zu gewährleisten.

Das Ziel dieser Bachelorarbeit war es, ein Spielkonzept zu entwickeln und umzusetzen, dessen Mechanik auf der Klaviatur als Eingabegerät und auf Elementen der Musiktheorie basiert. Die zentrale Frage, wie ein solches Spiel gestaltet werden könnte, wurde durch die Umsetzung des Prototyps beantwortet. Die Umsetzung legt nahe, dass musiktheoretische Inhalte in ein spielbares Konzept übersetzt werden können. Der entstandene Prototyp erfüllt die Anforderungen des Konzepts, hat aber hinsichtlich der Tiefe der musikbasierten Spielmechanik noch Entwicklungspotenzial.


#pagebreak()
= Literaturverzeichnis
// #bibliography("bib.yml",  title:"Literaturverzeichnis", full: true, style: "ieee")
#bibliography("bib.yml",  title: none , style: "ieee")

