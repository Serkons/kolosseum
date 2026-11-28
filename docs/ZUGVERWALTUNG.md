# Zugverwaltung

Stand: 28.11.2026

## Verbindliches Grundprinzip
Die Zugverwaltung arbeitet mit zwei temporären Dateien, statt bei jedem Zug erneut die Spieler- und Monsterdateien für die Zugreihenfolge auszulesen.

1. Kampfinstanzdatei: Wird für jeden Kampf geleert bzw. neu beschrieben. Enthält die aktuelle Kampfinstanz bzw. ID, Spielerliste, Monsterliste und Zugreihenfolge.
2. Zugwarteschlangendatei: Enthält die Teilnehmer untereinander. Der aktuell bzw. als Nächstes handelnde Teilnehmer steht stets in der ersten Zeile.

Die initiale Reihenfolge richtet sich nach Spd; bei Gleichstand entscheidet der Zufall. Änderungen der Geschwindigkeit durch Statuseffekte müssen gegebenenfalls eine Anpassung der Reihenfolge auslösen. Jeder lebende Teilnehmer erhält grundsätzlich eine Aktion pro Runde; beim Spieler wird auf Eingabe gewartet, Gegner handeln automatisch.

## Noch abzustimmen
- Dateinamen, Speicherorte und genaues Format der beiden Dateien.
- Ob abgearbeitete Teilnehmer ans Ende verschoben oder bis zum Rundenende aus der Warteschlange entfernt werden.
- Zeitpunkt der Neusortierung, Verwaltung bereits ausgeführter Aktionen und Zwischenspeicherung der Geschwindigkeitswerte.
- Rundengrenzen und Bereinigung bei Kampfende.

Eine rotierende Warteschlange ist ein möglicher Ansatz, noch keine bestätigte Detailentscheidung. Die Dateien werden erst bei der Implementierung angelegt.
