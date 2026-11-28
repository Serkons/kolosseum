# NPC-System

Stand: 28.11.2026. Planung für spätere Entwicklungsphasen; nicht Bestandteil des ersten Kampfprototyps. NPC-Templates sind in `npcs/` vorgesehen; `shopnpcs.mrc` verwaltet Händler und deren Helfer.

## Gemeinschaftliche Freischaltungen
- Katelyn, heilende Händlerin: ab kumulativ 20 Spielern. Sortiment: X-Potion, Senzu, Tonic, GoldOrb.
- Myles, Discount-Händler: kumuliertes ShopLevel ab 20. DiscountCard, UltraDiscountCard (letztere bei Eroberung unter Spielerkontrolle).
- Gerhardt, Kampfhändler: mehr als 100 Kämpfe insgesamt. Stopuhr, Stundenglas, Heliges_Wasser, Feuerblume, Eisbrocken, Windfahne, Enterhaken, Sokubaku, Hankai, Spiegelscherbe, AlexanderMateria, CarbuncleMateria, SolomonRing, Gluecksbruehe, FenrirMateria, GarudaMateria, IfritMateria, Leviathan. Schreibweisen aus der Vorgabe, endgültige Item-IDs offen.
- Löffler der Barde (in der Beschreibung auch Spoony genannt): Songsheets und Instrumente zum Lernen und Aufführen von Songs. Gemeinschaftlicher Achievement-Fortschritt; Schwelle offen.
- Gondo, Schildhändler: kumulativ mindestens 100 Parries. `!shop list Schilde`, `!shop kaufen Schild Schildname`.
- Sirup, Trankhexe: kumulativ mindestens 200 getötete Lost Souls. `!Shop list Trankeffekt`, `!shop kaufen Potioneffect effectname`.

## Freischaltung durch Rettung
- Dodoh, Radmeister: Glücksrad für alle nach Rettung. 500 Red Orbs pro Drehung, einmal je 12 Stunden. `!rad drehen`, `!radhilfe`. Preise und Auszahlungsverteilung offen.
- Setzer: Chou-Han nach Rettung. Zwei Würfel, gerade/ungerade Summe; ausschließlich virtuelle Red Orbs, Einsatz höchstens vorhandenes Guthaben. Gewinn zahlt doppelten Einsatz aus, Niederlage verliert Einsatz. Einmal je 24 Stunden. `!chouhan #amount odd/even`, z. B. `!chouhan 100 odd`, `!chouhan help`.
- Grüner Daumen (Green Thumb), Garten-Moogle: nach Rettung gemeinschaftlicher Garten des Allied Forces HQ. `!Gartenhilfe`, `!Garten pflanzen itemname`, `!Gartenstatus`. Diese Befehlsbeispiele konkretisieren die früheren vorläufigen Gartenbefehle.
- Vinz Clortho, Keymaster: nach Rettung Dungeon Keys im Shop. `!shop list Dungeonkeys`, `!shop buy Dungeonkeys Schlüsselname`.

## Weitere NPCs
- Beedle: reisender Händler, monatlich wechselnde Artikel und zwei Accessoires, `!shop List`. Fünf Tage ab dem 15. bis zum 20. des Monats; genaue Uhrzeit und Behandlung des 20. offen.
- Bountibox: Goblin mit Gobbie Box. 10 Login Points gegen einen zufälligen Gegenstand. Genannte Befehle: `!gobbie-box aufmachen`, `!Gobbie Box Hilfe`.
- Vasu: zweiter Accessoire-Slot für 10 Enhancement Points; `!tragen accessory2 [Zubehörname]`. Beziehung zur bereits vorgesehenen Verbesserung AccessorySlot2 noch abzustimmen.
- Saisonale Händler, darunter Osterhase, Santa Clause, Nikolaus und Halloween: saisonale Gegenstände, Bedingungen und Termine noch offen.

## Entführung und Rettung
Viele NPCs können entführt und gerettet werden. Bei einer Niederlage im normalen Kampf besteht eine 25-prozentige Entführungschance; bei Bosskämpfen und bestimmten weiteren Kampfarten 60 %. Ein NPC wird zufällig ausgewählt. Später können auch Drachen unter bestimmten Bedingungen NPCs entführen. Bei einem normalen Boss-Sieg besteht eine 50-prozentige Rettungschance, bei bestimmten besonderen Bosskämpfen mehr als 70 %. Auswahlregeln, genaue Spezialkampfwerte, entführbare NPCs und Auswirkungen auf Angebote bleiben offen.

Die Befehle sind Planungsbeispiele; endgültige Schreibweisen und Übersetzungen werden später abgestimmt. Alle Spieltexte bleiben außerhalb des Quellcodes.
