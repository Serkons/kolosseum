# Modulkatalog

Stand: 28.11.2026. Die Dateinamen sind vorgemerkt; Module werden erst bei Bedarf implementiert. Verzeichnisse und Schnittstellen sind noch offen. Dieser Katalog konkretisiert die vorläufigen Namensvorschläge der Architektur.

| Datei | Verantwortung |
|---|---|
| `attacks.mrc` | Nahkampfangriffe des Spielers und deren Verwaltung |
| `achievements.mrc` | Erfolge, Belohnungen und Ankündigungen im Kanal |
| `ai.mrc` | Gegner-KI und automatische Gegnerzüge |
| `auctionshouse.mrc` | Auktionshaus, Befehle und Funktionen |
| `battlealiases.als` | Hilfsfunktionen innerhalb eines Kampfes |
| `battlecontrol.mrc` | Kampfsteuerung, kampfbezogene Befehle und Informationen, z. B. `!battlestats`, `!leveladjust`, `!bat list` |
| `battleformulas.als` | Schadensberechnung und Kampfformeln |
| `bossaliases.als` | Erstellung und Verwaltung von Bossmonstern |
| `character.als` | Charakterdaten lesen, anzeigen und speichern, z. B. Lebenspunkte |
| `character.mrc` | Charakterbefehle und Registrierung; verwendet `character.als` |
| `control.mrc` | Hauptskript, Prüfungen und Adminbefehle |
| `dungeon.als` | Erstellung und Verwaltung von Dungeons |
| `errorcheck.als` | Ausschließlich Fehleranalyse und Prüfhelfer |
| `help.mrc` | Ingame-Hilfe, ausschließlich `!help`, `!view-info` und `!recipe search <name>` |
| `items.mrc` | Itemverwaltung und Nutzung von Gegenständen |
| `mechs.mrc` | Verwaltung und Nutzung von Mechs im Kampf |
| `scoreboard.als` | Erstellung und Verwaltung eines Scoreboards |
| `shop.mrc` | Befehle und Helfer für den Ingame-Shop |
| `shopnpcs.mrc` | Händler im Spiel und ihre Hilfsfunktionen |
| `skills.mrc` | Befehle und Helfer zur Ausführung von Skills |
| `style.mrc` | Stylepointberechnung |
| `system.dat.default` | Standardkonfiguration; beim Start einlesen und intern speichern |
| `systemaliasses.als` | Allgemeine Systemhelfer und Funktionen |
| `techs.mrc` | Befehle und Helfer für Techniken |
| `todo.mrc` | Optionale interne To-do-Verwaltung (Level 100), einschließlich sortlist, todo-fix, todo-fertig und todo-neu |
| `translation.dat` | Externe spielerseitige Textphrasen gemäß vorheriger Vereinbarung |

## Vorgabe für `errorcheck.als`
Beispiel: Alias `check` als Hauptbefehl für Prüfungen, nicht als Identifier/Funktion verwendbar (Missbrauchsschutz). `$1`: `techs`, `items`, `monsters`, `weapons` oder `everything`. `$2`: optional `ignoreversion`, um die Versionsprüfung zu überspringen. Die konkrete Umsetzung und Bezeichnung der Versionsprüfung bleiben offen.

## Grundregeln
Keine fest eingebauten spielerseitigen Texte in MSL. Externe Spieldaten und getrennte Verantwortlichkeiten bleiben verbindlich. Die Schreibweisen `auctionshouse.mrc` und `systemaliasses.als` sind bewusst unverändert übernommen. Für Charakterhelfer wird der ausdrücklich genannte Dateiname `character.als` verwendet; die abweichende Erwähnung `characters.als` wird als Verweis auf dieselbe Datei verstanden, vorbehaltlich einer Korrektur.

## help.mrc – Besprechung des Nutzerentwurfs
`!hilfe` und `!help` führen zum selben Helfer `$gamehelp`; der Nutzerentwurf nutzt private Ausgabe, Wiki-Verweis, `topics.help` für Themenübersichten und zeilenweises Lesen der themenspezifischen .help-Dateien. Die fehlerhaften Nachrichtenhelferbezeichnungen wurden vom Nutzer als Schreibfehler bestätigt; vorgesehen bleibt `$display.message` und externe Meldungen in translation.dat. `%help.topics3` ist ausdrücklich eine Erweiterungsreserve für zusätzliche Themenlisten und kein zu entfernender Rest. Reihenfolge der Empfängerspeicherung, INI-Format, Dateinamenskonvention und Bereinigung noch abstimmen. View-Info und Rezeptsuchmechanik erst mit den jeweiligen Datenbanken implementieren. Kein MSL-Code geändert oder getestet.

### Bestätigte Korrektur des Hilfe-Events
Der Nutzer genehmigt die Umstellung der Reihenfolge: zuerst `set -u5 %help.caster $nick`, anschließend `$gamehelp($2, $nick)`. Die automatische Löschung nach fünf Sekunden bleibt erhalten. Diese Korrektur ist für die spätere Implementierung freigegeben; weitere Änderungen am Nutzerentwurf sind nicht automatisch genehmigt. Noch kein ausführbares Script erstellt oder getestet.
