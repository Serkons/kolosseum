# Charakterdaten

Stand: 28.11.2026

## Template
`Characters/to_make/new_char.char` ist das unveränderte INI-basierte Spieler-Template. Bei der Charaktererstellung wird es kopiert und umbenannt. Die eigentliche Template-Datei wurde noch nicht veröffentlicht.

## Verbindliche Trennung
`[BaseStats]` enthält dauerhafte Grundattribute und dient als Referenz für die Wiederherstellung. `[Battle]` enthält die wirksamen, temporär veränderlichen Kampfattribute. Schaden und temporäre Attributänderungen dürfen ausschließlich die Battle-Werte verändern. Nach Kampfende werden die entsprechenden Battle-Attribute anhand der aktuellen Basiswerte wiederhergestellt, unabhängig vom Kampfergebnis. Die Behandlung zusätzlicher kampfspezifischer Felder wird später definiert.

| Attribut | Startwert in BaseStats und Battle |
|---|---:|
| Hp | 150 |
| Tp | 20 |
| Str | 5 |
| Def | 5 |
| Int | 5 |
| Spd | 5 |
| IgnitionGauge | 0 |

Weitere Felder: BaseStats.Name (leer), Battle.Status (alive), Battle.LimitBreakPercent (0).

## Vorgesehene Sections
BaseStats, Battle, Rage, Descriptions, Stuff, Info, Status, Weapons, Skills, Styles, Techniques, Ignitions, LimitBreaks, Item_Amount, scoreboard, equipment, dungeons, StatXP (18 Sections). Endgame-Felder bleiben zunächst ohne implementierte Mechanik.

## Offene Prüfungen vor Veröffentlichung des Templates
Doppelter Schlüssel ChestsOpened; potenziell redundante Statuseffekte; vorgegebener Passwortwert muss vor öffentlicher Speicherung geklärt bzw. entfernt werden (hier bewusst nicht wiedergegeben); feste Beschreibungstexte und ihre Beziehung zur translation.dat. Keine eigenständige Änderung des Nutzer-Templates vorgenommen.

## Verbindliche Attributfunktionen
- `Hp`: Lebenspunkte. Bei null wird der Charakter als tot eingestuft; im ersten 1-gegen-1-Prototyp endet der Kampf.
- `Tp`: Technikpunkte. Bei null können keine Techniken ausgeführt werden, der Kampf läuft jedoch weiter.
- `Str`: Bestimmt die Stärke von Nahkampfangriffen.
- `Def`: Verteidigung gegen Nahkampfangriffe; beteiligt sich auch an der Technikabwehr.
- `Int`: Bestimmt Technikschaden und wird bei der Technikabwehr mit Def summiert.
- `Spd`: Bestimmt die Zugreihenfolge; höhere Geschwindigkeit bedeutet einen früheren Zug.
- `IgnitionGauge`: Späteres Booster- und Schubkraftsystem; im ersten Prototyp ohne aktive Mechanik.

Die mathematischen Schadensformeln und Multiplikatoren sind noch offen. Die Formeln werden in `battleformulas.als` implementiert.

## Zugreihenfolge bei Gleichstand
Bei identischen Spd-Werten entscheidet das System zufällig und mit gleicher Wahrscheinlichkeit, welcher Teilnehmer zuerst handelt (im 1-gegen-1-Prototyp). Bei unterschiedlichen Werten handelt der schnellere Teilnehmer zuerst. Die Reihenfolge wird beim Kampfbeginn ermittelt und bleibt unter normalen Bedingungen über alle Runden erhalten. Bei Gleichstand wird nur initial gewürfelt. Die Behandlung tatsächlicher Geschwindigkeitsänderungen bleibt offen.

## Battle.Status
Spieler verwenden hauptsächlich `alive` und `dead`. Monster besitzen zusätzlich einen inaktiven Zustand. Der genaue Schlüsselwert und die Bedeutung bzw. Übergänge des inaktiven Zustands sind noch zu klären. Battle.Status ist von der Section [Status] für Statuseffekte zu unterscheiden.
