# Übersetzungsdatei

Stand: 28.11.2026

Die Datei `translation.dat` liegt im Hauptverzeichnis und verwendet das INI-Format. Nachrichten werden nach Funktionsbereichen in Sections gruppiert. Jeder Eintrag folgt dem Aufbau `Schlüsselname=Wert`.

## Übersetzungsregeln
Ein erklärender Kopfbereich erläutert das Format und die Übersetzung. Nur natürlichsprachliche Textbestandteile rechts des Gleichheitszeichens dürfen übersetzt werden. Sections und Schlüssel bleiben unverändert. MSL-Variablen (`%variable`), Identifier (`$identifier`), Parameter (`$1`, `$2`, `$3`) und Verkettungsoperatoren (`$+`) bleiben erhalten. IRC-Farben können über die Farbnummer angepasst werden, z. B. `$chr(3) $+ 04 $+ Text` (Rot) oder Farbe 02 (Dunkelblau). Die Steuerzeichen und Verkettungsoperatoren bleiben erhalten.

## Dynamische Inhalte
Werte dürfen MSL-Ausdrücke, bedingte Textbestandteile und dynamische Werte enthalten. Der Nutzer nannte als illustrative Beispiele die Schlüssel `LastSeen`, `BattleStatsData` und `BattleStatsWinningStreak` in `[System]`. Diese Beispiele sind keine verbindlichen Nachrichten, Formeln oder Variablennamen für den Prototyp.

## Technische Umsetzung (noch offen)
Vorgesehen ist der Zugriff über `$readini`. Die spätere Auswertungsfunktion muss dynamische Ausdrücke im richtigen Kontext verarbeiten. Ausschließlich vertrauenswürdige lokale Übersetzungsdateien dürfen als Ausdrücke ausgewertet werden; Spielereingaben dürfen nicht erneut als MSL-Code interpretiert werden. Die genaue Auswertung, Parameterübergabe und Fehlerbehandlung werden vor Implementierung abgestimmt und getestet. Kommentarzeilen mit Semikolon sind ein Vorschlag für den Kopfbereich.

Die eigentliche `translation.dat` wird erst mit den benötigten Meldungen angelegt. Kampfformeln bleiben grundsätzlich in den vorgesehenen Logikmodulen; die Abgrenzung zu Berechnungen für reine Anzeigezwecke wird noch abgestimmt.
