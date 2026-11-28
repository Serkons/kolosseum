# Zugverwaltung

Stand: 28.11.2026

## Verbindliches Grundprinzip
Die Zugverwaltung arbeitet mit zwei temporären Dateien, statt bei jedem Zug erneut die Spieler- und Monsterdateien für die Zugreihenfolge auszulesen.

1. Kampfinstanzdatei: Wird für jeden Kampf geleert bzw. neu beschrieben. Enthält die aktuelle Kampfinstanz bzw. ID, Spielerliste, Monsterliste und Zugreihenfolge.
2. Zugwarteschlangendatei: Enthält die Teilnehmer untereinander. Der aktuell bzw. als Nächstes handelnde Teilnehmer steht stets in der ersten Zeile.

Die initiale Reihenfolge richtet sich nach Spd; bei Gleichstand entscheidet der Zufall. Änderungen der Geschwindigkeit durch Statuseffekte müssen gegebenenfalls eine Anpassung der Reihenfolge auslösen. Jeder lebende Teilnehmer erhält grundsätzlich eine Aktion pro Runde; beim Spieler wird auf Eingabe gewartet, Gegner handeln automatisch.

## Noch abzustimmen
- Genaues Format der beiden Dateien.
- Ob abgearbeitete Teilnehmer ans Ende verschoben oder bis zum Rundenende aus der Warteschlange entfernt werden.
- Zeitpunkt der Neusortierung, Verwaltung bereits ausgeführter Aktionen und Zwischenspeicherung der Geschwindigkeitswerte.
- Rundengrenzen und Bereinigung bei Kampfende.

Eine rotierende Warteschlange ist ein möglicher Ansatz, noch keine bestätigte Detailentscheidung. Die Dateien werden erst bei der Implementierung angelegt.

## Vorläufig vereinbarte Dateipfade
- `battle.dat` im Hauptverzeichnis: aktuelle Kampfinstanz und Teilnehmerverwaltung.
- `lst/turnorder.lst`: aktive Zugwarteschlange.

Die Namen und Speicherorte sind für die Planung angenommen, aber ausdrücklich revidierbar, falls die spätere Implementierung oder praktische Tests eine bessere Lösung ergeben. Die interne Organisation bleibt offen.

## Verbindliche Rundendefinition
Eine Runde umfasst jeweils einen Zug aller noch lebenden Kampfteilnehmer, unabhängig davon, ob Spieler oder Monster zuerst handeln. Nach dem ersten Zug eines 1-gegen-1-Kampfes bleibt der Rundenzähler unverändert. Erst nach Abschluss beider Züge beginnt die nächste Runde, sofern der Kampf nicht bereits entschieden ist. Die Zugreihenfolge kann sich zwischen Runden unterscheiden. Eine abarbeitende Warteschlange, deren Leerzustand das Rundenende signalisiert, ist der bevorzugte Umsetzungsvorschlag des Assistenten; die genaue interne Verarbeitung bleibt noch abzustimmen.
