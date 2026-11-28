# Architektur

## Verantwortlichkeiten
MSL-Aliase und getrennte MRC-Dateien übernehmen jeweils abgegrenzte Aufgaben. Die Kampflogik verwaltet Zustände, Variablen, Aktionen und Berechnungen. IRC-Module übernehmen Eingaben und den Versand bereits aufgelöster Texte. Ein gesonderter Datenzugriff liest und schreibt externe Dateien.

## Externe Texte und Daten
Alle spielerseitigen Textphrasen werden aus `translation.dat` geladen. Der Quellcode arbeitet mit Textreferenzen und dynamischen Werten, nicht mit fest eingebauten Meldungstexten. Auch Fehler- und Systemmeldungen für Spieler unterliegen dieser Regel. Die IRC-Ausgabe bleibt technisch notwendig, enthält aber keine fest eingebauten Textphrasen.

Spätere Waffen-, Ausrüstungs- und Fähigkeitsdefinitionen werden getrennt vom Quellcode gespeichert. Vorgesehene MSL-Funktionen und Befehle: `$read`, `$readini`, `/write`, `/writeini`. Konkrete Schlüssel, Platzhalter, Dateiformate und Pfade sind noch offen.

## Modulstruktur
Die Trennung von Initialisierung, IRC-Kommunikation, Kampfverwaltung, Runden, Aktionen, Berechnungen, Gegnersteuerung und Datenzugriff ist ein erster Vorschlag. Endgültige Dateinamen und Modulgrenzen werden vor der Implementierung gemeinsam vereinbart. Es werden keine unbenötigten Platzhaltermodule angelegt.
