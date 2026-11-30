# Verzeichnisstruktur

Stand: 28.11.2026. Alle MRC- und ALS-Dateien liegen direkt im Hauptverzeichnis. Dieser Beschluss ersetzt frühere Vorschläge für separate Skriptordner. Ordner und Dateien werden erst bei Bedarf tatsächlich angelegt.

| Ordner | Aufgabe |
|---|---|
| `Bosses/` | Bossmonster und Templates im `.char`-Format |
| `Characters/` | Spielerdateien und aktive Kampfgegner |
| `dbs/` | Spieldatenbanken |
| `documentation/` | Hilfsdokumentation |
| `Dungeons/` | Vorlagen und Templates für Dungeons |
| `help-files/` | Themenbezogene Ingame-Hilfedateien |
| `lst/` | Für den Code benötigte Listendateien; dürfen im späteren Betrieb nicht fehlen |
| `monsters/` | Normale Monster-Templates im `.char`-Format |
| `npcs/` | NPC-Templates im `.char`-Format |
| `summons/` | Templates für Beschwörungsitems usw. im `.char`-Format |
| `txts/` | Waffen- und monsterspezifische Angriffstexte |

## Kampfkopien
Gegnertemplates werden aus `Bosses/` oder `monsters/` nach `Characters/` kopiert. Ausschließlich die aktive Kopie wird im Kampf verändert. Das Original bleibt unverändert. Benennung und Bereinigung der Kopien werden später festgelegt.

## Datenbanken in `dbs/`
Vorgesehene Dateinamen (Originalschreibweise):

- `battlefiels.db`
- `crafting.db`
- `dragonhunt.db`
- `drobs.db`
- `equipment.db`
- `events.db`
- `ignitions.db`
- `limitbreak.db`
- `monsterfair.db`
- `playerstyles.db`
- `skills.db`
- `songs.db`
- `spoils.db`
- `steal.db`
- `techniques.db`
- `weapons.db`

Das interne Datenformat ist noch offen.

## Hilfedateien
`help-files/` enthält themenbezogene Textdateien, die z. B. bei `!hilfe Registrieren` gelesen werden. Genannte Beispiele: `!info.help`, `!lp.help`, `!angriff.help`. Die genaue Endung und Befehlszuordnung werden noch abgestimmt (bisheriger Modulkatalog nennt `!help`).

## Angriffstexte
`txts/` enthält externe Angriffstexte, die bei Aktionen wie `/me angriff monstername` abhängig von der Spielerwaffe bzw. dem Monster bei `/me attacks` gelesen werden. Beispiele: `angriff_faust.txt` (unbewaffnet), `angriff_axt.txt` (Axt; Endung analog zum Faust-Beispiel angenommen), `angriff_Zombie.txt` (Zombie). Die Auswahlmechanik ist noch offen.

## Zentrale Dateien
`translation.dat` und `system.dat.default` liegen ebenfalls direkt im Hauptverzeichnis neben den MRC- und ALS-Dateien.

## Offene Pfade
 Ob die vorhandenen GitHub-Projektdokumente aus `docs/` nach `documentation/` verschoben werden oder getrennt bleiben, ist noch abzustimmen. Schreibweisen und Groß-/Kleinschreibung wurden aus der Vorgabe übernommen.

## Interne To-do-Verwaltung
Bestätigt: `todo.mrc` liegt im Hauptverzeichnis. `txts/kolosseum-todo.txt` und `txts/todo-befehle.txt` gehören zum optionalen Entwicklungsmodul. Die Dateien werden erst bei Bedarf angelegt.

## Verbindliche Befehlshilfe
Bestätigt: Sämtliche Befehlserklärungen werden als separate Hilfedateien unter `help-files/` geführt und später durch `help.mrc` aufgerufen. `!system list` zeigt verständliche Beschreibungen und aktuelle Werte; `!help system` erklärt die Bedienung und zulässigen Schlüssel. Vorgesehene Dateien nach bestehender Namenskonvention: `!system.help`, `!autobattle.help`, `!botstatus.help`. Der Nutzer hat bereits einen eigenen Entwurf für den Help-Befehl vorbereitet; dessen genaue Verarbeitung wird bei der späteren Besprechung von help.mrc festgelegt. Alle übrigen bisherigen Vereinbarungen bleiben unverändert. Keine Hilfedateien oder Scripts angelegt.
