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
Spieler verwenden hauptsächlich `alive` und `dead`. Monster besitzen zusätzlich einen inaktiven Zustand. Die genaue Schreibweise des inaktiven Zustands bleibt offen. Battle.Status ist von der Section [Status] für Statuseffekte zu unterscheiden.

### Inaktive Monster
Ein inaktives Monster kann bereits Bestandteil einer Kampfinstanz und angreifbar sein, erhält aber keine eigenen Züge und führt keine Aktionen aus. Ein Spielerangriff kann es aktivieren. Ab der nächsten Runde nimmt es regulär am Kampf teil und kann entsprechend seinen später definierten Fähigkeiten angreifen, Techniken und Gegenstände nutzen. Beispiel: eine zunächst regungslose Rüstungsstatue. Diese Mechanik ist für spätere Mehrmonsterkämpfe vorgesehen, nicht für den ersten Prototyp. Die genaue interne Statusbezeichnung und weitere Aktivierungsbedingungen bleiben offen.

## Battle.LimitBreakPercent
Prozentuale Aufladeanzeige für Limit Breaks. Limit Breaks sind stärkere Spezialangriffe als normale Angriffe und werden später im Ingame-Shop erworben. Jeder besitzt eine individuelle prozentuale Ladeanforderung. Der vorgesehene Befehl `!limitbreaks` zeigt erworbene Limit Breaks an (Schreibweise als vorläufige Interpretation). Der Zeitpunkt und die Höhe der Aufladung sind noch festzulegen. Ladehöhe, Abhängigkeiten, Obergrenze, Verbrauch bei Nutzung und Behandlung bei der Wiederherstellung der Battle-Werte bleiben offen. Keine Implementierung im ersten Kampfprototyp.

### Präzisierung der Limit Breaks
Bei jedem neuen Kampf wird `Battle.LimitBreakPercent` auf 0 gesetzt; keine kampfübergreifende Aufladung. Der genaue Zeitpunkt der Aufladung bleibt offen. Limit Breaks werden später in `dbs/limitbreak.db` definiert. Der hinterlegte Schadenswert ist ein Multiplikator, kein absoluter Schaden. Datenbankstruktur, Bezugswert und Berechnungsformel bleiben offen.

### Verbindliche Zurücksetzung
Nach jeder erfolgreichen Anwendung eines Limit Breaks wird `Battle.LimitBreakPercent` vollständig auf 0 gesetzt, ebenso bei Kampfende unabhängig vom Ergebnis. Die Aufladung bleibt nach Anwendung nicht bestehen. Ein neuer Kampf beginnt bei 0. Auslöser und Höhe der Aufladung bleiben offen.

## Rage
Die Section `[Rage]` enthält `RageBar=0` und `RageCountDown=0`. Beide Felder stammen aus einem früheren Entwicklungsentwurf und bleiben unverändert im Template vorgesehen. Das Wutsystem wurde bislang nicht implementiert oder verbindlich konzipiert. Bedeutung der einzelnen Werte, Berechnungen und Mechaniken bleiben offen. Keine Implementierung im ersten Kampfprototyp.

## Descriptions
`[Descriptions]` enthält die individuellen Charakterbeschreibungen. Der Schlüssel `Char` speichert die vom Spieler über `!cdesc <Beschreibung>` festgelegte Beschreibung. `!rdesc <Spielername>` liest die Beschreibung des angegebenen Spielers aus und zeigt sie an. Beim Kampfbeitritt wird die Charakterbeschreibung ebenfalls automatisch ausgegeben. Begleitende Systemmeldungen stammen gemäß Architekturregel aus `translation.dat`; der individuell verfasste Inhalt stammt aus der Charakterdatei. Die konkrete Formatierung bleibt offen. Der Schlüssel `Rage` und seine genaue spätere Verwendung sind noch abzustimmen; das Wutsystem ist bisher ein offener Entwurf.

## Stuff – Währungen
- `RedOrbs` (Startwert 0): virtuelle Währung für bestimmte Gegenstände, Charakterattribute und weitere spätere Angebote. Normale Monsterkämpfe gewähren Red Orbs; die genaue Menge bleibt offen.
- `BlackOrbs` (Startwert 1): spezielle virtuelle Währung für Waffen, Ignitions und weitere exklusive Gegenstände oder Bereiche. Bei einem gewonnenen Bosskampf erhält ein Spieler genau eine Black Orb, niemals mehrere als reguläre Bosskampfbelohnung.
- Preise, Red-Orb-Belohnungen bei Bosskämpfen und weitere Bezugsquellen sind noch nicht festgelegt. Keine Implementierung der Wirtschaft im ersten Kampfprototyp.

## Stuff – ShopLevel und erweiterte Währungsregeln
`ShopLevel=1.0` ist die kaufbasierte Charakterstufe. Jeder Kauf außer einer neuen Waffe oder einem Item erhöht sie. Sie beeinflusst die Preise aller Angebote außer neuen Waffen und Items. Steigerungsbeträge, Preisformeln und die genaue Einordnung von Sonderangeboten bleiben offen.

Red Orbs erhält man durch besiegte Gegner, Kampfteilnahme und rote Truhen; sie dienen den meisten Anschaffungen. Black Orbs werden für Waffen, Schilde, Stile und Ignitions benötigt; genau eine pro erfolgreichem überlebtem Bosskampf, außerdem zufällige Funde in Goldtruhen. Siegel für Portalgegenstände stammen aus Truhen oder zufälliger Gegnerbeute. `alliednotes` dienen Edelsteinen und Alchemieartikeln und stammen von besonderen Gegnern in Portalgegenständen. Trankeffekte benötigen bestimmte Monsterbeute. `LoginPoints` werden bei Anmeldung an einem neuen Tag gesammelt und dienen NPC-Trust-Gegenständen, die einem allein kämpfenden Spieler einen NPC-Gefährten beschwören.

Der Shop ist während eines laufenden Kampfes für alle Spieler gesperrt, auch für unbeteiligte. Technikangebote werden anhand der aktuell ausgerüsteten Waffe gefiltert; für eine andere Waffe muss diese zuerst ausgerüstet werden. Alle genannten Systeme bleiben außerhalb des ersten Kampfprototyps. Preise, genaue Belohnungsmengen und Datenformate sind offen.

## Stuff – RedOrbsSpent und BlackOrbsSpent
Beide Werte beginnen bei 0 und erfassen statistisch die insgesamt vom jeweiligen Charakter ausgegebenen Red bzw. Black Orbs. Später sollen die Statistiken im Mehrspielerkonzept auch zur Ermittlung des Startguthabens neuer Spieler beitragen. Vorgesehen ist ein Durchschnittswert der registrierten Spieler unter Berücksichtigung gespendeter Red Orbs sowie einer konfigurierbaren Max-Red-Orbs-Grenze in der System-Standardkonfiguration (`system.dat.default`, bisher vereinbarter Dateiname). Die genaue Formel, die Behandlung der Spenden und das Verhältnis von Durchschnitt und Obergrenze bleiben offen. Kein Bestandteil des ersten Prototyps.

## Stuff – DoubleDollars
`DoubleDollars=100` ist eine spezielle virtuelle Spielwährung für Wetten auf automatische KI-gegen-KI-Kämpfe. Spieler können durch erfolgreiche Wetten Double Dollars gewinnen und diese später im Shop gegen Allied Notes eintauschen. Die damit erwerbbaren besonderen Gegenstände, Umtauschkurse und Wettregeln sind noch festzulegen. Kein Bestandteil des ersten Kampfprototyps.

## Stuff – CapacityPoints und EnhancementPoints
`CapacityPoints=0` und `EnhancementPoints=0` bilden ein späteres Fortschrittssystem, insbesondere für den Endgame-Bereich. Capacity Points werden nach gewonnenen Monster- und Bosskämpfen erworben, insbesondere bei höherstufigen Gegnern, Torment-Stufen und Spezialkämpfen. Der Achievement-Bonus beträgt Anzahl freigeschalteter Achievements × 2. Die genaue Einbindung des Bonus in die Belohnungsformel bleibt offen.

Beim Erreichen des Maximums einer Capacity-Points-Stufe erfolgt automatisch die Umwandlung in genau einen Enhancement Point; die Capacity-Points-Leiste beginnt erneut. Grenzwerte, Behandlung überschüssiger Punkte und Grundbelohnungen bleiben offen. Enhancement Points werden im besonderen Enhancement Point Shop für dauerhafte Charakterverbesserungen und exklusive Skills ausgegeben. Genannte Beispiele: `Overwhelm` (+2 % Gesamtschaden pro Level), `DragonHunter` (Wirkung offen), `AccessorySlot2` (zweiter Accessoire-Slot). Preise und weitere Mechaniken bleiben offen. `EnhancementPointsSpent=0` erfasst die insgesamt ausgegebenen Enhancement Points. Diese Systeme gehören nicht zum ersten Kampfprototyp.

## Stuff – KillCoins
`KillCoins=0` ist eine vom Spielerlevel abhängige virtuelle Währung. Ab einer bestimmten Stufe werden Skills und Techniken mit Kill Coins statt Red Orbs bezahlt. Ab dieser Stufe erhält der Spieler nach Kämpfen zusätzlich zu Red Orbs auch Kill Coins. Level 5 ist ein illustratives Beispiel, keine verbindliche Freischaltgrenze. Berechnungen, Belohnungshöhe, Preise, genaue Freischaltstufe und technische Zuordnung zum ShopLevel bleiben abzustimmen. Kein Bestandteil des ersten Kampfprototyps.

## Stuff – Statistikwerte
Bestätigte Funktionen (jeweils Startwert 0):
- `EnhancementPointsSpent`: insgesamt ausgegebene Enhancement Points.
- `TotalDeaths`: Anzahl erlittener Tode.
- `MonsterKills`: Anzahl besiegter Monster.
- `DiscountsUsed`: Anzahl verwendeter Rabatte.

### Weitere bestätigte Statistikwerte
Alle beginnen bei 0:
- `ItemsSold`: Anzahl verkaufter Gegenstände.
- `TimesFled`: Anzahl der Fluchten aus Kämpfen.
- `ItemsGiven`: Anzahl verschenkter Gegenstände.
- `ChestsOpened`: Anzahl geöffneter Schatztruhen. Der doppelte Eintrag im ursprünglichen Template ist ein Schreibfehler. Ausschließlich der eindeutige Schlüssel `[Stuff] ChestsOpened` ist zu verwenden; bei Erstellung des Templates den doppelten Eintrag entfernen.
- `TotalNumberOfKeys`: Gesamtanzahl aller gesammelten Schlüssel, nicht der aktuelle Bestand. Schlüsselverbrauch reduziert die Statistik nicht.
- `RevivedTimes`: Anzahl der Wiederbelebungen.

### Monsterumwandlung und Charakterzurücksetzungen
- `MonstersToGems=0`: Anzahl der in Edelsteine umgewandelten Monster. Das spätere Waffen-Spezialattribut bzw. Augment `gemconvert` bewirkt beim Besiegen eines Monsters mit dieser Waffe, dass der Spieler einen zufälligen Edelstein anstelle der normalen Monsterbeute erhält. Der Statistikwert steigt bei der Umwandlung. Edelsteinauswahl und weitere Detailregeln bleiben offen.
- `NumberOfResets=0`: Anzahl der Charakterzurücksetzungen auf Stufe 1 durch eine später vorgesehene spezielle Ignition. Welche weiteren Charakterdaten zurückgesetzt oder beibehalten werden, ist noch offen.
- `TotalBattles`: Gesamtanzahl absolvierter Kämpfe (bisherige Zuordnung, noch ausdrücklich zu bestätigen).
- `TimesHitByBattlefieldEvent`: Anzahl der Betroffenheiten durch Schlachtfeldereignisse (bisherige Zuordnung, noch ausdrücklich zu bestätigen).
Die Sondermechaniken gehören nicht zum ersten Kampfprototyp.

### Elementare Anwendungsstatistiken
`LightSpellsCasted`, `DarkSpellsCasted`, `EarthSpellsCasted`, `FireSpellsCasted`, `WindSpellsCasted`, `WaterSpellsCasted`, `IceSpellsCasted` und `LightningSpellsCasted` beginnen jeweils bei 0 und zählen ausschließlich die Anwendungen von Zaubern des jeweiligen Elements durch den Spieler. Keine eigenständige spielmechanische Funktion oder Freischaltmechanik festgelegt.

### Portal- und Kampfstatistiken
Alle beginnen bei 0 und sind reine Statistikzähler:
- `PortalBattlesWon`: gewonnene Portalkämpfe.
- `TimesDodged`: erfolgreich ausgewichene Angriffe.
- `TimesCountered`: ausgeführte Konterangriffe.
- `TimesParried`: erfolgreich parierte Angriffe.
- `TimesBlocked`: erfolgreich geblockte Angriffe.
Diese Werte können später als Voraussetzungen für Achievements dienen, deren Belohnungen beispielsweise besondere Gegenstände oder Waffen umfassen können. Grenzwerte, konkrete Belohnungen und Freischaltbedingungen bleiben offen.

### Weitere bestätigte Statistikwerte
Startwert jeweils 0: `TotalBets` (abgeschlossene Wetten), `TotalBetAmount` (insgesamt eingesetzte Double Dollars), `AuctionWins` (gewonnene Auktionen), `AuctionBids` (abgegebene Auktionsgebote), `IgnitionsUsed` (angewendete Ignitions), `GardenItemsPlanted` (im Garten angepflanzte Gegenstände).

### Vorgemerktes Gartensystem
Optionales späteres Minispiel: Der vernachlässigte Garten des Hauptquartiers der Alliierten wird nach der Rettung eines von Monstern gefangenen Mugels wieder gepflegt. Der Mugel bleibt im Garten, während Abenteurer Samen und Blumenstücke von Monstern sammeln und einpflanzen. Wachstum wird im 24-Stunden-Rhythmus geprüft; der Gartenstatus-Befehl verarbeitet fällige Fortschritte (z. B. Samen zu Setzlingen, Setzlinge zu Bäumen, Blumenblüte). Der Garten besitzt eigene Stufen und erhält XP durch das Pflanzen der Spieler. Vorgesehene Befehle, Schreibweise vorläufig: `!garten hilfe`, `!garten status`, `!garten pflanzen <Gegenstandsname>`. Pflanzen, XP, Stufengrenzen, genaue Zeitverarbeitung und weitere Regeln bleiben offen. Nicht Bestandteil des ersten Kampfprototyps.

### Glücksrad und NPC-Katalog
`WheelsSpun=0` zählt die Drehungen am Glücksrad. Dodoh schaltet dieses nach seiner Rettung frei; 500 Red Orbs pro Drehung, einmal je 12 Stunden. Siehe [NPC-System](NPCS.md) für die weiteren NPCs, Freischaltungen, Entführungen und Rettungen. `TrustsUsed`, `DropsRewarded` und `DungeonsCleared` sind bestätigt (Startwert jeweils 0): Anzahl verwendeter NPC-Trust-Gegenstände, Anzahl erhaltener Beutegegenstände bzw. Anzahl erfolgreich abgeschlossener Dungeons. Die ausführliche Funktionsweise der Trust-NPCs wird später besprochen.

### Schadens- und Angriffsstatistiken
Bestätigte Funktionen, Startwert jeweils 0:
- `TotalDmg.Melee`: insgesamt verursachter Nahkampfschaden.
- `MeleeHits`: Anzahl erfolgreicher Nahkampftreffer.
- `TotalDmg.Tech`: insgesamt verursachter Technikschaden.
- `TechHits`: Anzahl erfolgreicher Techniktreffer.
- `LimitBreaksPerformed`: Anzahl ausgeführter Limit Breaks.
Damit sind alle Einträge der Section Stuff besprochen. Die bereits gekennzeichneten noch nicht ausdrücklich bestätigten Zuordnungen und offenen Detailmechaniken bleiben als solche bestehen.

## Info – Gender und Gender2
Die beiden Felder dienen der geschlechtsspezifischen dynamischen Textausgabe für männliche und weibliche Spielercharaktere. `Gender` enthält das Possessivpronomen (männlich `his`, weiblich beispielsweise `her`), `Gender2` das Objektpronomen (männlich `him`, weiblich beispielsweise `her`). Die deutschen grammatikalischen Fälle und die genaue sprachabhängige Auflösung der Pronomen sind bei der späteren Textimplementierung noch abzustimmen. Die englischen weiblichen Werte sind naheliegende Zuordnungen, noch nicht ausdrücklich bestätigt.

## Info – Anmeldung und Datenschutz
`password` dient der Charakteranmeldung; `passhurt` zählt fehlgeschlagene Anmeldeversuche (aus dem Zusammenhang bestätigt). Das im Entwurf enthaltene Kennwort ist laut Nutzer ausschließlich ein Vorlagenwert, kein Spielerkennwort. Das Template darf veröffentlicht werden, tatsächliche Spielerdateien und personenbezogene Laufzeitdaten nicht. Sichere Passwortspeicherung bleibt abzustimmen; kein gemeinsames gültiges Standardpasswort verwenden.

`LastSeen`, `LastIP` und `Created` beginnen bei `N/a` und erfassen den Zeitpunkt der letzten erfolgreichen Anmeldung, deren IP-Adresse bzw. den Erstellungszeitpunkt. LastIP soll zusätzlich zur Verhinderung von Mehrfachaccounts berücksichtigt werden. Technische Umsetzung bleibt offen; gemeinsam genutzte und dynamische IP-Adressen sind zu berücksichtigen. Spielerdateien und aktive Kampfkopien unter Characters bleiben privat; Vorlagen unter Characters/to_make dürfen veröffentlicht werden.

## Info – ShowTutorial und WelcomeBoxReceived
`ShowTutorial=true` aktiviert standardmäßig Tutorialmeldungen. `WelcomeBoxReceived=true` kennzeichnet die bereits bei Charaktererstellung zugeteilte Willkommensbox (`Item_Amount.WelcomeBox=1`); eine erneute Anforderung ist nicht vorgesehen. Die Box enthält später Anfangsausrüstung. Konkrete Inhalte und Implementierung bleiben offen. Die Section Info ist damit besprochen.

## Status – Vergiftungsschlüssel
`Poison=no`, `HeavyPoison=no` und `poison.timer=0` bleiben im Template vorgesehen. Die redundanten Schlüssel `Heavy-Poison` und `poison-heavy` sind Überbleibsel einer früheren Entwicklung und werden bei der späteren Erstellung bzw. Bereinigung des Templates entfernt. Die genaue Wirkung, Dauer und Timer-Verarbeitung der Vergiftungen sind noch abzustimmen. Das eigentliche Template wurde in diesem Schritt nicht verändert.

### Vergiftungswirkung
`Poison` verursacht normalen Vergiftungsschaden; `HeavyPoison` verursacht höheren Vergiftungsschaden. `poison.timer` gibt die verbleibende Anzahl an Kampfrunden bis zum Abklingen der Vergiftung an, nicht die verstrichene Echtzeit. Konkrete Schadenswerte, Dauer, Zeitpunkt der Schadensauslösung und Behandlung gleichzeitig aktiver Vergiftungsarten bleiben offen.

### Blind, Frozen, Shock, Burning und Drowning
- `Blind`: verhindert Aktionen; der eigene Zug wird automatisch übersprungen. Keine Trefferwahrscheinlichkeitsberechnung für Blindheit vorgesehen.
- `Frozen`: verhindert Aktionen während des eingefrorenen Zustands; der eigene Zug wird automatisch übersprungen.
- Blind und Frozen haben dieselbe grundsätzliche Auswirkung auf die Zugverwaltung, aber unterschiedliche Textphrasen aus translation.dat.
- `Shock`: elektrischer Schaden pro Kampfrunde.
- `Burning`: Feuerschaden pro Kampfrunde.
- `Drowning`: Schaden durch Ertrinken pro Kampfrunde.
Schadensmengen, Wirkungsdauer und genauer Ausführungszeitpunkt bleiben offen. `Regenerating` ist bestätigt; siehe nachfolgenden Abschnitt. Keine Implementierung dieser Effekte erfolgt.

### Regenerating
`Regenerating=no` ist der Standardzustand. Der positive Statuseffekt stellt pro Kampfrunde einen gewissen Anteil der Lebenspunkte wieder her, begrenzt auf die maximalen HP. Ein späterer Regenerationstrank soll diesen Effekt ermöglichen. Heilungsmenge, Wirkungsdauer und genauer Ausführungszeitpunkt bleiben offen. Keine Implementierung im ersten Kampfprototyp.

### Erweiterter Statuseffektkatalog
Die ausführlich beschriebenen negativen und positiven Effekte, Solo-Schutz und der Buff Geist des Helden sind in [STATUSEFFEKTE.md](STATUSEFFEKTE.md) dokumentiert. `weight` ist ein Überbleibsel und wird aus dem späteren Template entfernt; ein Gewichtssystem ist nicht vorgesehen. Nicht beschriebene Schlüssel und genaue Zuordnungen bleiben offen. Das Template selbst wurde noch nicht erstellt bzw. verändert.

### Einschüchterung und Charme – bestätigte Schlüssel
`intimidated` bezeichnet Einschüchterung und führt zum Überspringen des eigenen Zuges. `charmed` bezeichnet den bereits beschriebenen Charme-Effekt: Der Angreifer übernimmt für einige Runden die Kontrolle über das Opfer und kann es zu Angriffen auf sich selbst oder Verbündete bringen. Die alten Schlüssel `intimidate` und `Charm` sind Namensüberbleibsel und werden bei der späteren Erstellung des Templates entfernt. Das Template selbst wurde noch nicht geändert. `charmer` speichert den Namen des kontrollierenden Angreifers (bestätigt).

### Silence und weitere bestätigte Statusfelder
`silence` verhindert ausschließlich die Ausführung magischer Techniken; das magische Attribut der ausgewählten Technik entscheidet. Nichtmagische Techniken bleiben möglich. `amnesia` verhindert hingegen die Anwendung von Techniken und Skills grundsätzlich. `earthquake` verursacht Erdschaden pro Kampfrunde, `tornado` Windschaden pro Kampfrunde. `charmer` speichert den Namen des Angreifers, der das Opfer kontrolliert. Schadenswerte, Dauer und weitere Ausführungsdetails bleiben offen.

### Weitere Statusfelder und Bereinigung
`stop` verhindert vorübergehend sämtliche Aktionen. `boosted` ist ein Kontrollwert zur Sicherheitsprüfung im Ignition-System, ob der Charakter bereits geboostet ist bzw. die Ignition aktiv hat. Die genaue zweite Sicherheitsprüfung bleibt abzustimmen. `TPRegenerating` regeneriert Technikpunkte pro Kampfrunde. `MPRegenerating`, `KiRegenerating` und `freezing` werden als Überbleibsel bei der späteren Template-Erstellung entfernt; `Frozen` bleibt bestehen. Konkrete Wirkungsdauer und Regenerationsmenge bleiben offen. Das Template selbst wurde noch nicht geändert.

### Weitere bestätigte Statusfelder
Alle sechs Einträge bleiben unverändert im Template: `conservetp.on=off` (Kontrollwert für aktive TP-Einsparung), `conservetp=no` (geringerer TP-Verbrauch), `ignition.on=off` (aktive Ignition), `FinalGetsuga=no` (spezieller Zustand einer Fähigkeit), `zombieregenerating=no` (HP-Regeneration im Zombie-Zustand), `petrified=no` (Versteinerung verhindert Aktionen). Konkrete Berechnungen, Aktivierungsbedingungen und Sicherheitsprüfungen bleiben offen. Keine Template- oder Codeänderung.

### Third Eye, Verteidigungsbonus und Boost-Entfernung
Bestätigte Felder: `thirdeye.turn=0` (verbleibende Wirkungsdauer der Third-Eye-Fähigkeit), `defenseup=no` (temporäre Verteidigungserhöhung), `defenseup.timer=0` (verbleibende Wirkungsdauer), `removeboost=no` (Entfernung eines aktiven Boosts), `removeboost.timer=0` (Kontrolltimer für die Boost-Entfernung). `lockpicking=10` ist ein Überbleibsel und wird bei der späteren Template-Erstellung aus `[Status]` entfernt. Eine mögliche spätere Verwendung außerhalb dieser Section bleibt offen. Keine Template- oder Codeänderung.

### Elementare Resistenzen
Die acht Statusschlüssel `resist-fire`, `resist-lightning`, `resist-ice`, `resist-earth`, `resist-wind`, `resist-water`, `resist-light` und `resist-dark` (jeweils Standardwert `no`) reduzieren erlittenen Schaden des jeweiligen magischen Elements, gewähren aber keine vollständige Immunität. Zugehörige Timer erfassen die verbleibende Wirkungsdauer bis zum Abklingen des Buffs bzw. Debuffs. Spätere Resistenz-Skills werden separat behandelt und können vollständige Immunität gewähren. Schadensreduzierung, Dauer und Skill-Mechanik bleiben offen. Im ursprünglichen Template sind nur `Resist-Fire.timer` und `Resist-Earth.timer` vorhanden; Ergänzung der sechs übrigen Timer vorläufig vereinbart. Keine Änderung des eigentlichen Templates oder Quellcodes.

### Resistenz-Timer
Vorläufig vereinbart: Jeder der acht elementaren Resistenz-Statuseffekte erhält einen eigenen Timer mit Startwert 0 und einheitlicher Kleinschreibung: `resist-fire.timer`, `resist-lightning.timer`, `resist-ice.timer`, `resist-earth.timer`, `resist-wind.timer`, `resist-water.timer`, `resist-light.timer`, `resist-dark.timer`. Die Timer ermöglichen unabhängiges Abklingen. Die Entscheidung bleibt bei der späteren Implementierung revidierbar. Das eigentliche Template wurde noch nicht geändert.

### Orbbonus
`orbbonus=no` ist der Standardwert. Der Orb-Bonus wird als Statuseffekt erst durch die Anwendung des Skills `!gamble` vergeben. Die genaue Skill-Mechanik, Bonushöhe und Wirkungsdauer werden später festgelegt. Keine Template- oder Codeänderung.

### PotionEffect und Allied-Notes-Sperre
`PotionEffect=none` speichert den aktuell aktiven Trankeffekt. `alliednotes.lock=false` ist eine gezielte Sicherheitssperre: Während einer laufenden Auktion verhindert sie den Umtausch von Allied Notes im Shop. Sie ist kein eigentlicher Kampfeffekt. Aktivierung, Freigabe und technische Details werden später bei der Entwicklung des Auktionshauses und Shops abgestimmt. Die Besprechung der Section Status ist damit vorerst abgeschlossen; offene Detailmechaniken bleiben offen. Keine Template- oder Codeänderung.

## Weapons
`[Weapons]` verwaltet die individuell erworbenen Waffen eines Charakters. `Equipped` enthält den Namen der aktuell ausgerüsteten Waffe. Jede erworbene Waffe besitzt einen eigenen Schlüssel, dessen numerischer Wert die individuelle Waffenstufe angibt. Standard bei Charaktererstellung: `Equipped=Fists` und `Fists=1`. Allgemeine Waffendefinitionen sind separat in `dbs/weapons.db` vorgesehen. Schadensberechnungen, Verbesserungsmechanik und Kosten bleiben offen. Die Section Weapons ist besprochen. Keine Template- oder Codeänderung.

## Skills
`[Skills]` speichert erworbene Skills als individuelle Schlüssel; der numerische Schlüsselwert gibt das jeweilige Skilllevel an (z. B. `Skill1=1`). `Equipped` speichert eine durch Punkte getrennte Tokenliste mit maximal fünf gleichzeitig ausgerüsteten Skills, beispielsweise `Equipped=Skill1.Skill2.Skill3`. Bei Charaktererstellung ist `Equipped=` leer. Der vorgesehene Befehl zum Ausrüsten lautet `!skills equip <skillname>`. Besitz und Ausrüstung sind getrennt; die Grenze von fünf betrifft die ausgerüsteten Skills. Als technische Umsetzung bieten sich MSL-Token-Identifier mit Trennzeichen ASCII 46 an; dies ist ein Vorschlag, noch keine Implementierung. Weitere Befehle, Skill-Effekte und Verbesserungsmechanik bleiben offen. Die Section Skills ist besprochen. Keine Template- oder Codeänderung.

## Styles
`[Styles]` verwaltet die Kampfstile des Charakters. `Equipped` enthält genau einen aktiven Kampfstil. Jeder Kampfstil besitzt eine eigene Stufe und eigene Erfahrungspunkte sowie individuelle Vor- und Nachteile. Bei Charaktererstellung ist `Equipped=Trickster`; `Trickster`, `WeaponMaster` und `Guardian` beginnen jeweils auf Stufe 1, ihre jeweiligen XP-Schlüssel auf 0. Die Section bleibt unverändert. Konkrete Vor- und Nachteile, Erfahrungspunktevergabe, Stufenaufstieg und Aktivierungsmechanik werden erst bei der Besprechung des Kampfstilsystems festgelegt. Keine Template- oder Codeänderung.

## Techniques
`[Techniques]` speichert erlernte Techniken als eigene Schlüssel mit individueller Technikstufe als Zahlenwert. Starttechnik: `DoublePunch=1`. Ein separater Equipped-Schlüssel ist nicht erforderlich. Nur Techniken der aktuell ausgerüsteten Waffe können aufgelistet und angewendet werden. Die Zuordnung zwischen Waffe und Technik wird über `dbs/weapons.db` verwaltet und bei der Anwendung geprüft. Ein Waffenwechsel verändert weder Besitz noch Stufe erlernter Techniken. Konkrete Datenbankstruktur, Befehle und Schadensberechnungen werden später festgelegt. Die Section bleibt unverändert; keine Template- oder Codeänderung.

## Ignitions
`[Ignitions]` speichert erworbene Kraftschübe (Ignitions) als eigene Schlüssel mit der jeweiligen individuellen Stufe als Zahlenwert. Die Section ist bei Charaktererstellung leer. Ignitions und ihre Stufen können später im Shop gekauft werden. Die maximale Ausbaustufe beträgt verbindlich 10; ein Upgrade darüber hinaus ist nicht zulässig und muss bei der Kaufprüfung verhindert werden. Als erste Erwerbsstufe wird 1 angenommen. Allgemeine Definitionen sind in `dbs/ignitions.db` vorgesehen. Preise, Effekte, Aktivierungsbedingungen und konkrete technische Abläufe bleiben der späteren Besprechung des Ignition-Systems vorbehalten. Keine Template- oder Codeänderung.

## LimitBreaks
`[LimitBreaks]` speichert erworbene Limit Breaks als eigene Schlüssel mit dem festen Wert `1`. Dieser Wert kennzeichnet ausschließlich den Besitz und ist keine Stufenangabe. Der Erwerb im Shop erfolgt einmalig; es gibt keine Upgrades oder individuellen Limit-Break-Stufen. Ein erneuter Kauf eines bereits erworbenen Limit Breaks ist zu verhindern. Bei Charaktererstellung ist die Section leer. Allgemeine Definitionen sind in `dbs/limitbreak.db` vorgesehen. Die bereits besprochene Ladeanzeige `LimitBreakPercent` in `[Battle]` bleibt davon unabhängig. Preise, Aktivierungsbedingungen und konkrete technische Abläufe werden später festgelegt. Keine Template- oder Codeänderung.

## Item_Amount
`[Item_Amount]` speichert Gegenstände als individuelle Schlüssel mit der jeweiligen vorhandenen Stückzahl als Zahlenwert. Startbestand: `WelcomeBox=1`, `potion=1`, `MiniDiscountCard=1`. Erwerb erhöht die Menge, Verbrauch oder Verkauf verringert sie. Bei Menge 0 bleibt der Schlüssel ausdrücklich in der Charakterdatei erhalten. Bei erneutem Erwerb wird der vorhandene Wert erhöht. Für die spätere Besitz- und Verfügbarkeitsprüfung ist daher eine positive Menge erforderlich; die bloße Existenz des Schlüssels reicht nicht. Konkrete Inventarbefehle und Gegenstandseffekte werden später festgelegt. Die Section bleibt unverändert; keine Template- oder Codeänderung.

## scoreboard
`[scoreboard]` speichert mit `score=0` den persönlichen Ranglistenpunktestand eines neuen Charakters. Punkte sollen für unterschiedliche Aktivitäten vergeben werden. Das Modul `scoreboard.als` ist für die spätere Scoreboard-Verwaltung vorgesehen. Welche Aktivitäten wie viele Punkte vergeben, wie die Rangliste generiert wird und wie das Balancing erfolgt, ist ausdrücklich noch offen. Die Section bleibt unverändert. Keine Template- oder Codeänderung.

## equipment
`[equipment]` speichert ausschließlich die aktuell angelegte Ausrüstung. Nicht angelegte Ausrüstungsgegenstände werden unter `[Item_Amount]` verwaltet. Die sechs Startplätze bleiben unverändert: `accessory=none`, `Head=nothing`, `Body=nothing`, `Legs=nothing`, `Feet=nothing`, `Hands=nothing`. Allgemeine Ausrüstungsdefinitionen sind in `dbs/equipment.db` vorgesehen. Ein weiterer Accessoire-Platz kann später durch das Enhancement `AccessorySlot2` freigeschaltet werden. Ausrüstungsboni, An- und Ablegemechanik sowie die konkrete Verwaltung der Stückzahlen beim Anlegen bleiben offen. Keine Template- oder Codeänderung.

## dungeons
`[dungeons]` verwaltet die individuellen Dungeon-Zutritte. Die Section ist bei Charaktererstellung leer. Der Dungeonname dient als Schlüssel, der numerische Wert zählt die bisherigen Zutritte innerhalb des laufenden 24-Stunden-Zeitraums. Pro Spieler und Dungeon sind maximal zehn Zutritte erlaubt. Nach 24 Stunden werden die Zähler für alle Spieler zurückgesetzt. Die genaue Uhrzeit und technische Umsetzung der gemeinsamen Zurücksetzung bleiben offen. `DungeonsCleared` unter `[Stuff]` ist davon unabhängig und zählt abgeschlossene Dungeons. Keine Template- oder Codeänderung.

## StatXP
`[StatXP]` speichert individuelle Attribut-Erfahrungspunkte für Stärke (`Str=0`), Intelligenz (`Int=0`) und Verteidigung (`Def=0`). Entsprechende Kampfaktivitäten ermöglichen die Entwicklung dieser Attribute; konkrete Vergaberegeln und Schwellenwerte bleiben offen. Geschwindigkeit (`Spd`) besitzt bewusst keinen eigenen StatXP-Schlüssel, dient der Zugreihenfolge und beeinflusst den Schaden nicht. Für die spätere Berechnung des Charakterlevels sind dennoch alle vier Attribute (`Str`, `Int`, `Def`, `Spd`) erforderlich. Die konkrete Levelberechnung und ihr Verhältnis zum bisher besprochenen `ShopLevel` bleiben abzustimmen. Die Section bleibt unverändert. Damit sind alle 18 Sections des ursprünglichen Charaktertemplates besprochen; die eigentliche Template-Erstellung und Implementierung stehen noch aus.

## Charaktererstellung und Registrierung
Der aktuelle IRC-Nickname wird als Charaktername übernommen. Vor dem Kopieren von `Characters/to_make/new_char.char` muss geprüft werden, ob der Name bereits als Spielercharakter, Monster, NPC, Beschwörung, Bossgegner oder sonstige Spielentität existiert. Dazu sind insbesondere `Characters/`, `monsters/`, `npcs/`, `summons/` und `Bosses/` zu berücksichtigen, einschließlich der ursprünglichen Entitätsvorlagen außerhalb aktiver Kämpfe. Bei einer Namenskollision wird die Registrierung mit einer Fehlermeldung abgelehnt; es wird keine Charakterdatei erstellt. Beispiel: Ein Spieler mit Nickname Zombie darf sich nicht registrieren, wenn Zombie bereits als Monster existiert. Die Prüfung unabhängig von Groß-/Kleinschreibung ist ein Umsetzungsvorschlag, noch nicht ausdrücklich bestätigt. Registrierungsbefehl und weitere Sicherheitsprüfungen bleiben offen. Keine Code- oder Templateänderung.

### Registrierungsbefehl
Der verbindliche Registrierungsbefehl lautet `!neuer charakter` ohne zusätzliche Parameter. Der aktuelle IRC-Nickname dient als Charaktername. Die bereits festgelegte Namensprüfung ist vor der Charaktererstellung durchzuführen. Zuständiges Befehlsmodul ist `character.mrc`. Passwortvergabe, weitere Registrierungsschritte und Ausführungskontext (Kanal oder private Nachricht) bleiben offen. Keine Code- oder Templateänderung.

### Automatische Passwortvergabe und Begrüßung
Bei erfolgreicher Registrierung generiert der Bot automatisch ein zufälliges Kennwort. Dieses wird dem Spieler ausschließlich privat im Klartext mitgeteilt, zusammen mit einer freundlichen, atmosphärischen Willkommensnachricht. In der individuellen Charakterdatei wird ausschließlich ein Passwort-Hash gespeichert, niemals das Klartextkennwort. Empfohlen werden eine kryptografisch sichere Zufallsquelle und ein geeignetes Passwort-Hashverfahren mit individuellem Salt; die konkrete MSL-kompatible Umsetzung, Kennwortlänge und das Verfahren bleiben offen. Die Begrüßung und weitere benutzerseitige Meldungen werden über `translation.dat` verwaltet. Der genaue Begrüßungstext sowie der Anmeldestatus nach Registrierung bleiben offen. Keine Template- oder Codeänderung.

### Anmeldestatus und Zugriffslevel
Nach erfolgreicher Registrierung erhält der Spieler automatisch Zugriffslevel 3 in der Benutzerverwaltung des Bots und ist damit angemeldet. Verschiedene geschützte Spielbefehle setzen mindestens Zugriffslevel 3 voraus. Beim Verlassen des Spielraums wird der sitzungsbezogene Zugriff entfernt; beim erneuten Betreten muss sich der Spieler wieder am System anmelden. Nach erfolgreicher Anmeldung wird Level 3 erneut vergeben. Die Charakterdatei und der Spielfortschritt bleiben erhalten. Registrierung (vorhandene Charakterdatei) und Anmeldung (aktiver Zugriff) sind getrennte Zustände. Die Verwendung nativer MSL-Ereignislevel ist als technische Umsetzung vorgesehen; genaue Benutzeradressmaske, Behandlung von PART, QUIT, KICK und NICK sowie Anmeldebefehl und Schutz höherer administrativer Zugriffslevel bleiben abzustimmen. Keine Template- oder Codeänderung.

### Private Anmeldung und IRC-Voice
Der Anmeldebefehl `!login <Kennwort>` darf ausschließlich in privaten Nachrichten an den Bot ausgeführt werden, niemals öffentlich. Der Bot ermittelt anhand des aktuellen IRC-Nicknames die zugehörige Charakterdatei und prüft das eingegebene Kennwort gegen den gespeicherten Passwort-Hash. Bei einem gesalzenen Passwort-Hash sind die gespeicherten Hashparameter einschließlich Salt für die Verifikation zu verwenden. Bei erfolgreicher Anmeldung erhält der Spieler erneut Bot-Zugriffslevel 3 und IRC-Voice (Kanalmodus `+v`, sichtbar als `+` vor dem Nickname). IRC-Voice wird ebenfalls nach erfolgreicher Registrierung vergeben. Voice ist von der internen Bot-Zugriffsberechtigung zu unterscheiden und ersetzt sie nicht. Bei falschem Kennwort wird kein neuer Zugriff vergeben. Das konkrete Hashverfahren, Fehlerbehandlung und Fehlversuchslimits bleiben offen. Keine Template- oder Codeänderung.

### Fehlgeschlagene Anmeldung und Textmute
`passhurt` zählt fehlgeschlagene Anmeldeversuche und wird bei erfolgreicher Anmeldung auf 0 gesetzt. Nach drei oder fünf Fehlversuchen (Grenzwert noch offen) soll der Bot eine hostmaskenbezogene Textmute im Hauptkanal setzen, ohne den Nutzer aus dem Kanal zu entfernen. UnrealIRCd unterstützt hierfür `+b ~quiet:*!*@hostname` (UnrealIRCd 6; ältere Kurzform `~q`). Voice oder höhere Kanalrechte können die Quiet-Sperre umgehen. Quelle: https://www.unrealircd.org/docs/Extended_bans. Eine separate botinterne, zeitlich begrenzte Sperre bzw. Ratenbegrenzung privater Anmeldeversuche wird empfohlen, da die Kanalsperre private Nachrichten nicht unterbindet. Grenzwert, Sperrdauer, Freigabe, Maskenwahl und Schutz vor missbräuchlicher Kontosperrung bleiben offen. Keine Code- oder Templateänderung.

### Festlegung der Anmeldesperre
Einheitlicher Standard für alle Spieler: fünf fehlgeschlagene Anmeldeversuche, anschließend fünf Minuten Sperre. Grenzwert und Dauer sollen global konfigurierbar sein (`system.dat.default`). Vorgesehen sind zeitgleiche UnrealIRCd-Textmute und temporärer privater mIRC-Ignore für die betroffene Hostmaske, beispielsweise `/ignore -pu300 *!*@hostname`. mIRC hebt den zeitbegrenzten Ignore automatisch auf. Laut https://www.mirc.com/help/html/control.html können bereits offene Query-Fenster eine Ausnahme darstellen. Daher wird eine unabhängige botinterne Anmeldesperre zusätzlich empfohlen, nicht als bereits bestätigte Implementierung. Die genaue Maskenwahl, Behandlung geteilter Hosts, Ablauf des Fehlversuchszählers nach Sperrende und Neustartfestigkeit bleiben offen. Keine Template- oder Codeänderung.

### Eskalation bei wiederholten fehlgeschlagenen Anmeldungen
Nach Ablauf der ersten fünfminütigen Sperre werden Textmute und temporärer Ignore aufgehoben und `passhurt` auf 0 gesetzt. Der Spieler erhält erneut Anmeldeversuche, aber keinen automatischen Spielzugriff oder Voice. Bei erneutem Erreichen des Fehlversuchslimits folgt ein zeitlich begrenzter Spiel- und Kanalausschluss. Der zweite Grenzwert (3 oder 5 Fehlversuche) und die Dauer (4 oder 5 Stunden) sind noch offen; empfohlen werden 5 Fehlversuche und 4 Stunden. Als zusätzlicher Schlüssel unter `[Info]` wird `passhurt.stage=0` vorgeschlagen, um die Eskalationsstufe unabhängig vom Fehlversuchszähler zu speichern. Dauerhafte Speicherung des Sperrablaufzeitpunkts und eine unabhängige botinterne Zugriffssperre werden empfohlen. Kick, zeitlich begrenzter Kanalbann und Ignore sind Umsetzungsvorschläge für die zweite Stufe. Rücksetzung der Eskalationsstufe, Schutz gegen absichtliche Sperrung fremder Konten und Behandlung geteilter Hosts bleiben zu klären. Keine Template- oder Codeänderung.

### Verbindliche Eskalationslogik (Präzisierung)
Diese Festlegung ersetzt abweichende frühere Vorschläge: Beide Anmeldephasen erlauben standardmäßig fünf Fehlversuche. Bei `passhurt.stage=0` führt der fünfte Fehlversuch zur fünfminütigen Textmute und privaten Ignore-Sperre. Während dieser ersten Sperre bleibt die Stufe 0. Erst bei deren Ablauf wird `passhurt=0` und `passhurt.stage=1` gesetzt. Bei Stufe 1 führt der erneute fünfte Fehlversuch zum vierstündigen Spiel- und Kanalausschluss. Eine erfolgreiche Anmeldung setzt beide Werte auf 0. Nach Ablauf des vierstündigen Ausschlusses wird ausschließlich `passhurt` auf 0 gesetzt; `passhurt.stage` bleibt 1. Grenzwerte und Dauer sind global konfigurierbar vorzusehen. Ein persistenter Sperrablaufzeitpunkt bleibt eine technische Empfehlung; Stufe und Zähler allein reichen nicht zur Erkennung einer laufenden Sperre. Das Charaktertemplate wird um `passhurt.stage=0` ergänzt. Keine Scriptimplementierung.

### Abschluss der Eskalationsregeln
Nach jedem vierstündigen Spiel- und Kanalausschluss wird `passhurt=0` gesetzt, während `passhurt.stage=1` erhalten bleibt. Der Spieler erhält erneut fünf Anmeldeversuche (konfigurierbarer Standard). Bei erneutem Erreichen des Grenzwerts folgt wieder der vierstündige Ausschluss. Ausschließlich eine erfolgreiche Anmeldung setzt beide Werte auf 0 zurück. Die dauerhafte Speicherung des Sperrablaufzeitpunkts sowie der Schutz gegen absichtliche Sperrung fremder Konten und die Behandlung geteilter Hosts bleiben technische Planungspunkte. Keine weitere Template- oder Codeänderung erforderlich.

## Abmeldung
Verbindliche Auslöser der Abmeldung sind die IRC-/MSL-Events `PART` (Verlassen des Spielraums), `QUIT` (Trennung vom IRC-Netzwerk), `KICK` (Entfernung aus dem Spielraum), `NICK` (Nickname-Wechsel) sowie der freiwillige Befehl `!logout`. Bei Abmeldung wird der sitzungsbezogene Bot-Zugriff auf Level 3 entfernt. Ist der Spieler noch im Spielraum, wird sein spielbezogenes Voice mittels `-v` entzogen. Charakterdatei und Spielfortschritt bleiben erhalten. PART und KICK außerhalb des Spielraums lösen keine Abmeldung aus. Als technische Umsetzung wird eine zentrale Abmelderoutine in `character.als` vorgeschlagen, die durch Events und Befehl in `character.mrc` aufgerufen wird. Die Behandlung laufender Kämpfe bei Abmeldung sowie der Ausführungskontext von `!logout` bleiben offen. Administrative Berechtigungen sind getrennt zu behandeln. Keine Template- oder Codeänderung.

## Passwortverwaltung
Der verbindliche Befehl zur Passwortänderung lautet `!passwort <AltesKennwort> <NeuesKennwort>`. Er funktioniert ausschließlich privat und setzt eine gültige Anmeldung sowie mindestens Bot-Zugriffslevel 3 voraus. Das bisherige Kennwort ist gegen den gespeicherten Hash zu prüfen. Nur bei erfolgreicher Prüfung und gültigem neuen Kennwort wird der gespeicherte Passwort-Hash ersetzt. Bei fehlerhafter Eingabe bleibt das bisherige Kennwort unverändert. Die Bestätigung erfolgt privat; Erfolgs- und Fehlermeldungen werden über `translation.dat` verwaltet. Zuständiges Befehlsmodul ist `character.mrc`. Kennwortanforderungen, Behandlung wiederholter Fehlversuche bei Passwortänderungen und Wiederherstellung vergessener Kennwörter bleiben offen. Keine Template- oder Codeänderung.

### Administrative Passwortzurücksetzung
Der gewünschte administrative Befehl lautet `!reset password <nickname>`. Vorgesehener Ablauf: neues zufälliges Kennwort generieren, bisherigen Passwort-Hash ersetzen, gegebenenfalls aktive Spielersitzung beenden und neues Kennwort ausschließlich privat nach erfolgreicher Identitätsprüfung übermitteln. Der genaue Ablauf ist ein Planungsvorschlag; insbesondere administrative Zugriffslevel, Identitätsprüfung, Ausführungskontext und Behandlung bestehender Anmeldesperren bleiben abzustimmen. Der Nickname allein ist kein ausreichender Identitätsnachweis. Keine Template- oder Codeänderung.

### Verbindliche Zugriffslevel
Derzeit existieren ausschließlich drei Zugriffslevel: `1` = Gast, `3` = angemeldeter Spieler, `50` = BotAdmin. Gäste können öffentliche Befehle sowie Registrierung und Anmeldung nutzen; geschützte Spielbefehle erfordern eine gültige Spielersitzung. Administrative Befehle wie `!reset password <nickname>` sind Level 50 zugeordnet. Weitere Zugriffslevel sind derzeit nicht vorgesehen. Bei Abmeldung darf nur der sitzungsbezogene Spielerzugriff entfernt werden, nicht die administrative Berechtigung. Die genaue MSL-Adressmaskenverwaltung und die separate Prüfung einer gültigen Spielersitzung bei BotAdmins bleiben technische Planungspunkte. Keine Template- oder Codeänderung.

## Spieleridentifikation und Charakterbegrenzung
Charaktere sind fest an den ursprünglichen IRC-Nickname gebunden. Ein NICK-Wechsel beendet die bisherige Spielersitzung; unter dem neuen Nickname ist ein eigener Charakter erforderlich, sofern noch keiner existiert. Eine automatische Übertragung findet nicht statt. Der bisherige Charakter bleibt erhalten und ist unter seinem ursprünglichen Nickname nach Anmeldung wieder nutzbar. LastIP, LastSeen und Created bleiben in der Charakterdatei erhalten.

Die geplanten Konfigurationsschlüssel unter `[system]` in `system.dat` bzw. `system.dat.default` lauten `EnableDNSCheck` und `MaxCharacters`. Bei aktivierter Prüfung werden vor der Registrierung die gespeicherten `LastIP`-Werte der echten Spielercharaktere mit der aktuellen Hostadresse (`$site` im bereitgestellten MSL-Beispiel) verglichen. Ist die Anzahl übereinstimmender Charaktere größer oder gleich `MaxCharacters`, wird die Registrierung privat mit einer Meldung aus `translation.dat` abgelehnt. Standard-/Fallbackwert für MaxCharacters: 2; `EnableDNSCheck=true` als vorgeschlagener Standard, noch nicht ausdrücklich bestätigt. Bei deaktivierter Prüfung entfällt diese Begrenzung, nicht jedoch die allgemeine Namensprüfung. Die Prüfung umfasst auch offline befindliche Charaktere; Templates, Monster, Bossgegner, NPCs, Beschwörungen und temporäre Kampfkopien sind auszuschließen.

Die bereitgestellten MSL-Snippets dienen als Referenz für die spätere Implementierung: `starting_character_checks` durchsucht mittels `$findfile` die Charakterdateien, zählt passende LastIP-Werte und ermittelt nebenbei Gesamtanzahl der Spieler sowie Summe der ShopLevel-Werte (fehlender ShopLevel als 1). Die Ablehnung nutzt im Beispiel den Übersetzungsschlüssel `Can'tHaveMoreThanTwoChars`; bei konfigurierbarem Limit ist eine dynamische Meldung sinnvoll. Der vorgesehene Modulname bleibt `character.als` gemäß bisheriger Architektur. Die Referenz verwendet `characters.als`; eine Umbenennung ist nicht beschlossen. `$site` liefert die IRC-Hostadresse und nicht notwendigerweise eine echte IP (z. B. Cloak). Geteilte Hosts, wechselnde IPs, zuverlässige Spielerklassifikation, Variablensichtbarkeit und eine mögliche zusätzliche Prüfung gleichzeitig angemeldeter Charaktere bleiben offene technische Punkte. Keine Script-, Konfigurations- oder Templateänderung.

### Gleichzeitige Anmeldung und Hostbindung
Mehrere rechtmäßig erstellte Charaktere dürfen gleichzeitig unter unterschiedlichen IRC-Nicknames angemeldet sein; eine übereinstimmende Hostadresse allein ist kein Ablehnungsgrund, sofern die jeweiligen Kennwörter korrekt sind. Bei der Charaktererstellung wird auch die Hostmaske gespeichert. Die Behandlung einer veränderten Hostadresse bei späterer Anmeldung ist noch offen. Empfehlung: Bei korrektem Kennwort Anmeldung trotz veränderter Hostadresse erlauben, privat einen Sicherheitshinweis ausgeben und LastIP nach erfolgreicher Anmeldung aktualisieren. Eine feste Hostbindung könnte legitime Nutzer nach Adresswechsel aussperren. LastIP allein ist kein zuverlässiger Identitätsnachweis und die darauf beruhende Charakterbegrenzung kann durch Hostwechsel umgangen werden; eine gegebenenfalls zusätzliche Speicherung der ursprünglichen Hostadresse bleibt abzustimmen. Keine Template- oder Codeänderung.

### Verbindliche Behandlung von Hostwechseln
Bei korrektem Kennwort ist eine Anmeldung auch bei veränderter Hostadresse erlaubt; der Bot gibt privat einen Sicherheitshinweis aus und aktualisiert `LastIP` nach erfolgreicher Anmeldung. Gleichzeitig angemeldete rechtmäßig erstellte Charaktere sind erlaubt. `CreatedIP=N/a` wird unter `[Info]` im Template ergänzt und bei Charaktererstellung einmalig mit der ursprünglichen Hostadresse befüllt. Dieser Wert bleibt unverändert. `LastIP` erfasst die zuletzt verwendete Hostadresse; `Created` und `LastSeen` behalten ihre bisherigen Funktionen. CreatedIP und LastIP können bei der konfigurierbaren DNS-Prüfung berücksichtigt werden; jeder Charakter darf dabei höchstens einmal gezählt werden. Die genaue Vergleichsregel ist im folgenden Abschnitt verbindlich festgelegt. Hostadressen sind keine zuverlässigen Identitätsnachweise; wechselnde oder gemeinsam genutzte Hosts begrenzen die Aussagekraft. Keine Scriptimplementierung.

### Verbindliche DNS-Vergleichsregel
Bei aktiviertem `EnableDNSCheck` werden bei der Charaktererstellung sowohl `CreatedIP` als auch `LastIP` jedes echten Spielercharakters mit der aktuellen Hostadresse verglichen. Stimmt mindestens einer der beiden Werte überein, wird der Charakter genau einmal gezählt. Bei Erreichen oder Überschreiten von `MaxCharacters` (Standard/Fallback 2) wird die Neuregistrierung abgelehnt. Bei deaktivierter Prüfung entfällt die hostbezogene Charakterbegrenzung, nicht jedoch die allgemeine Namensprüfung. Die gleichzeitige Anmeldung vorhandener Charaktere bleibt erlaubt. Platzhalterwerte sind nicht als gültige Hostadressen zu behandeln. Die Prüfung ist eine Begrenzung anhand beobachteter Hostadressen und kein sicherer Nachweis einer natürlichen Person; gemeinsam genutzte Hosts und Hostwechsel können ihre Aussagekraft einschränken. Keine weitere Template-, Konfigurations- oder Scriptänderung.

## Anzeige der Charakterinformationen: !stats
Der Befehl `!stats` zeigt das allgemeine Spielerprofil in mehreren übersichtlich gestalteten IRC-Chatzeilen. Enthalten sind Lebenspunkte, Technikpunkte, Ignition Gauge, Charakterlevel, Rüstungslevel, Armor Protection (Rüstungsschutz), aktuelle Statuseffekte, Royal Guard Meter sowie die vier Basisattribute STR, DEF, INT, SPD. Capacity Points, Enhancement Points und Login Points werden jeweils nur angezeigt, wenn ihr Wert größer als 0 ist. Die aktuell ausgerüstete Waffe wird angezeigt; Zubehör und Rüstungsteile sowie Natural Armor erscheinen, sofern vorhanden. Die Ausgabe soll thematisch gegliedert und nicht auf eine einzige Zeile beschränkt werden. Ausgabetexte werden über `translation.dat` verwaltet. Die konkrete Farbgestaltung, Gruppierung, Zahlenformate, Berechnung von Rüstungslevel und Rüstungsschutz, Speicherung bzw. Berechnung von Royal Guard Meter und Natural Armor sowie die Auswahl von Basis- oder aktuellen Kampfwerten bei HP/TP bleiben offen. Die Basisattribute sind entsprechend der bisherigen Festlegung nicht durch temporäre Attribut-Debuffs in der Stats-Anzeige zu verändern. Die Ausgabe erfolgt ausschließlich privat. Ob fremde Charakterprofile abgefragt werden können, bleibt abzustimmen. Keine Template- oder Scriptänderung.

### Ausgabeort von !stats
Sämtliche Charakterprofilinformationen werden ausschließlich als private Nachricht an den anfragenden Spieler ausgegeben, niemals im öffentlichen Hauptkanal. Ob der Befehl selbst auch im Hauptkanal eingegeben werden darf und ob fremde Charakterprofile abgefragt werden dürfen, bleibt offen. Keine Template- oder Scriptänderung.

### Eigene und fremde Charakterprofile
`!stats` zeigt das eigene Profil, `!stats <nickname>` das Profil eines anderen Spielercharakters. Beide Varianten sind erlaubt; die Ausgabe erfolgt ausschließlich privat an den Anfragenden. Abfragbar sind ausschließlich echte Spielercharaktere, keine Monster, Bossgegner, NPCs, Beschwörungen oder temporären Kampfkopien. Ungültige Ziele werden mit einer Fehlermeldung abgelehnt. Vertrauliche Daten (Passwort-Hashes, Hostadressen usw.) sind von der Ausgabe ausgeschlossen. Erforderlich ist Zugriffslevel 3 mit gültiger Spielersitzung. Ob der Befehl öffentlich eingegeben werden darf, bleibt abzustimmen. Keine Template- oder Scriptänderung.

### Zugriffsberechtigung von !stats
Für `!stats` und `!stats <nickname>` gilt verbindlich Zugriffslevel 3 mit gültiger Spielersitzung. Gäste mit Level 1 sind nicht berechtigt. Die Ausgabe bleibt ausschließlich privat und auf echte Spielercharaktere beschränkt. Eingabeort und Abfrage offline befindlicher Charaktere sind noch nicht ausdrücklich bestätigt. Keine Template- oder Scriptänderung.

### Allgemeiner Informationsbefehl !info
`!info` ist ein reiner Informationsbefehl zum Nachschlagen von Spielinhalten, beispielsweise Gegenständen, Fähigkeiten, Waffen und Techniken sowie weiteren Inhaltstypen. Er ist von `!stats` (individuelles Spielerprofil) abzugrenzen. Die Zuordnung zu `help.mrc` und das Auslesen der jeweiligen Datendateien sind Umsetzungsvorschläge. Syntax, Zugriffslevel, Ausgabeort, konkrete Informationsfelder und Verhältnis zum früher vorgesehenen `!view-info` bleiben offen. Keine Template- oder Scriptänderung.

### Inventaranzeige
Die Inventarabfrage darf sowohl privat als auch im Hauptkanal eingegeben werden. Aufgrund der später großen Anzahl an Gegenständen muss die Hauptübersicht kompakt bleiben und nur notwendige Informationen enthalten; weitere Inventarbefehle sollen Detailabfragen ermöglichen. Als noch nicht bestätigter Befehlsvorschlag dient `!inventory` mit Kategorieparametern `potions`, `equipment`, `materials`, `keys`, `gems`, `other`. Die endgültigen Kategorien ergeben sich aus dem späteren Gegenstandssystem. Eine kompakte Übersicht mit wichtigen Einzelgegenständen und zusammengefassten Kategorien sowie das Ausblenden von Nullbeständen sind Umsetzungsvorschläge. Nullbestände bleiben gemäß Item_Amount-Regel gespeichert. Zugriffslevel 3, ausschließlich eigene Inventarabfrage, Ausgabeort, genaue Mengenformate und konkrete Hauptübersicht sind noch nicht ausdrücklich bestätigt. Keine Template- oder Scriptänderung.

### Verbindliche Inventargestaltung und Klassenfreiheit
Kolosseum besitzt kein Klassensystem und keine klassenspezifischen Charakterbezeichnungen. Spieler entwickeln ihre Charaktere individuell über Attribute, Waffen, Techniken, Skills und Kampfstile. Die Hauptinventarübersicht verwendet die Überschrift `===== Deine Gegenstände ======` und listet wichtige Gegenstände kompakt mit Namen und Stückzahl in Klammern auf: `Heilgegenstände: X-Potion(4) Senzu(2) Potion(4)`, `Kampfgegenstände: Dynamite(3) Bomb(1)`, `DiscountKarten: DiscountCardX(4)`. Die abschließende Zeile `Weitere gegenstände:` verweist auf eigenständige Detailbefehle: `!keys !gems !ingridents !misc !seals !portals !instruments !trusts !trading-cards !mech items !runes !ammo`. Die Schreibweise `!ingridents` ist vorerst exakt wie vorgegeben übernommen. Die Ausgabe erfolgt abhängig vom Eingabeort öffentlich im Hauptkanal oder privat. Diese Festlegung ersetzt die frühere vorgeschlagene zahlenbasierte Kategorieübersicht, Kategorieparameter und ausschließlich private Ausgabe. Der Hauptbefehl `!inventory` bleibt ein Vorschlag; Zugriffslevel und Abfrage fremder Inventare sind nicht ausdrücklich bestätigt. Konkrete Detailmechaniken werden später ausgearbeitet. Keine Template- oder Scriptänderung.

### Verbindliche Syntax und Zeilenstruktur der Inventarausgabe
Der Hauptbefehl lautet `!inventory` und erfordert Zugriffslevel 3. Die Ausgabe erfolgt entsprechend dem Eingabeort im Hauptkanal oder privat. Die vom Nutzer vorgegebene kompakte Zeilenstruktur ist verbindlich: Kategoriebezeichnung und sämtliche zugehörigen Gegenstände stehen nebeneinander in derselben IRC-Nachricht, nicht in separaten Zeilen. Das Mengenformat lautet Gegenstandsname(Anzahl). Keine zusätzlichen Kategorie-Zusammenfassungen oder Einzelzeilen pro Gegenstand. Beispiel:

```text
===== Deine Gegenstände ======
Heilgegenstände: X-Potion(4) Senzu(2) Potion(4)
Kampfgegenstände: Dynamite(3) Bomb(1)
DiscountKarten: DiscountCardX(4)
Weitere gegenstände: !keys !gems !ingridents !misc !seals !portals !instruments !trusts !trading-cards !mech items !runes !ammo
```

Die Behandlung außergewöhnlich langer Kategorien innerhalb der IRC-Nachrichtenlängenbegrenzung sowie die Detailbefehle bleiben der späteren Implementierung vorbehalten. Keine Template- oder Scriptänderung.

### Rüstungsübersicht: !equipment
`!equipment` listet ausschließlich die vorhandenen Rüstungsteile des Spielers auf, gruppiert nach Körperbereich. Mehrere verschiedene oder gleiche Rüstungsteile können durch Herstellung und andere Erwerbswege vorhanden sein. Die Ausgabe verwendet wie das Inventar eine kompakte Kategoriezeile mit nebeneinanderstehenden Gegenstandsnamen und Stückzahlen in Klammern. Beispiel des Nutzers (Namen unverändert):

```text
Deine Rüstungen sind:
Kopf: LederHelm(1) EisenHelm(3) Kettencappe(2)
Brust: Kettenharmisch(3)
Beine: Lederhose(1)
Füße: Eisenschuhe(3)
```

Eigenschaften einzelner Rüstungsteile werden separat über `!view-info armor <rüstungsname>` abgefragt. `!stats` zeigt dagegen die aktuell angelegte Ausrüstung. Zugriffslevel, Eingabe- und Ausgabeort sowie die Behandlung des Hands-Slots und leerer Kategorien sind nachfolgend verbindlich festgelegt. Die Behandlung angelegter Exemplare in der Bestandsanzeige bleibt offen. Keine Template- oder Scriptänderung.

### Verbindliche Ausgaberegeln für !equipment
`!equipment` erfordert Zugriffslevel 3. Der Befehl kann im Hauptkanal oder privat eingegeben werden; die Ausgabe erfolgt entsprechend dem Eingabeort. Es werden ausschließlich tatsächlich vorhandene Rüstungsteile mit einer Stückzahl größer als 0 angezeigt. Leere Kategorien werden vollständig ausgeblendet. Die Kategorie `Hände:` für den Hands-Ausrüstungsplatz wird nur bei entsprechendem Bestand angezeigt. Kategoriebezeichnung und Rüstungsteile stehen nebeneinander in derselben IRC-Nachricht, im Format Rüstungsname(Anzahl). Nullbestände bleiben in der Charakterdatei gespeichert. Die konkrete Behandlung angelegter Exemplare bei der Bestandszählung und die Meldung bei vollständig leerem Rüstungsinventar bleiben offen. Keine Template- oder Scriptänderung.

### Waffenübersicht: !weapons
Der verbindliche Befehl `!weapons` erfordert Zugriffslevel 3 und kann im Hauptkanal oder privat eingegeben werden. Die Ausgabe erfolgt entsprechend dem Eingabeort. Es werden ausschließlich erworbene Waffen aus `[Weapons]` mit ihrer individuellen Waffenstufe kompakt nebeneinander im Format Waffenname(Lv.Stufe) angezeigt. Die aktuell ausgerüstete Waffe wird zusätzlich in einer eigenen Zeile genannt. Nicht erworbene Waffen werden ausgeblendet. Detailinformationen sind über `!view-info weapon <waffenname>` abrufbar.

```text
Deine Waffen sind:
Fists(Lv.1) Sword(Lv.5) Axe(Lv.3) Dagger(Lv.2)
Ausgerüstete Waffe: Sword(Lv.5)
```

Die Beispielwerte sind fiktiv. Die technische Behandlung außergewöhnlich langer Waffenlisten bleibt offen. Keine Template- oder Scriptänderung.

### Technikübersicht: !techs
Die Technikübersicht zeigt ausschließlich erlernte Techniken der aktuell ausgerüsteten Waffe mit individueller Technikstufe kompakt nebeneinander im Format Technikname(Lv.Stufe). Grundlage sind `[Techniques]` und die Waffenzuordnung in `dbs/weapons.db`. TP-Kosten werden ausdrücklich nicht in der Übersicht angezeigt, sondern sind über den Informationsbefehl abrufbar. Vorgesehene Syntax: `!techs`, Zugriffslevel 3, Ausgabe entsprechend dem Eingabeort und Detailabfrage `!view-info tech <technikname>` gemäß bisherigem Vorschlag. Beispiel: `Deine Techniken für Fists:` gefolgt von `DoublePunch(Lv.3) Uppercut(Lv.2) PowerPunch(Lv.1)` (fiktive Werte). Keine Template- oder Scriptänderung.

### Skillübersicht und Skillverwaltung: !skills
Verbindliche Befehlsstruktur: `!skills` ohne Parameter listet sämtliche erworbenen Skills einschließlich ihres Levels und ihrer Art auf. `!skills equip <skillname>` rüstet einen Skill aus, `!skills unequip <skillname>` entfernt ihn aus der aktiven Skillliste und `!skills equipped` listet ausschließlich ausgerüstete Skills auf. Die neue Pluralform ersetzt den früher vorgesehenen Befehl `!skill equip <skillname>`. Besitz und individuelle Skilllevel bleiben beim Ausrüsten und Ablegen unverändert; nur die punktgetrennte Tokenliste `Equipped` wird angepasst. Maximal fünf gleichzeitig ausgerüstete Skills bleiben verbindlich. Die konkreten Skillarten, Ausgabeformate, Zugriffslevel und Eingabe-/Ausgabeorte sind noch abzustimmen. Keine Template- oder Scriptänderung.

### Skillarten und verbindliche Listenstruktur
`!skills` ohne Parameter gruppiert erworbene Skills in vier Kategorien: Aktive Skills, Passive Skills, Killer-Traits und Resists. Jede Kategorie wird kompakt in einer IRC-Zeile mit Kategoriebezeichnung und nebeneinanderstehenden Einträgen ausgegeben, im Format Skillname(Level), z. B. `Killer-Traits: zombie-killer(5)` und `Resists: resist-fire(100)`. Ein Resistenzwert von 100 bedeutet vollständige Immunität gegen das entsprechende Element. Passive Skills sind nach Erwerb immer aktiv, benötigen keinen Ausrüstungsslot und besitzen keinen Aktivierungsbefehl. Diese Regel ersetzt frühere Vorschläge, nach denen passive Skills ausgerüstet werden müssten. Ob Killer-Traits und Resists ebenfalls automatisch wirken oder ausgerüstet werden müssen, bleibt ausdrücklich offen, ebenso die genaue Berechnung ihrer Werte. Keine Template- oder Scriptänderung.

### Skillslots und automatisch wirksame Fähigkeiten
Entsprechend der Bestätigung des Nutzers werden Killer-Traits und Resists wie passive Skills als automatisch durch Besitz wirksam verstanden. Sie benötigen keinen Ausrüstungsslot. Ausschließlich aktive Skills werden ausgerüstet; die maximale Anzahl von fünf ausgerüsteten Skills gilt nur für diese Kategorie. `!skills equip <skillname>` und `!skills unequip <skillname>` müssen entsprechend die Skillart prüfen. `!skills equipped` zeigt die ausgerüsteten aktiven Skills. Die bestehende Struktur unter `[Skills]` bleibt unverändert. Konkrete Wirkungsberechnungen und Ausführungsdetails werden später festgelegt. Keine Template- oder Scriptänderung.

### Private Skillübersicht und Ausrüsten im Kampf
Die vollständige Übersicht `!skills` ohne Parameter wird ausschließlich privat ausgegeben, unabhängig von der Anzahl erworbener Skills; sie darf niemals im Hauptkanal erscheinen. Das Ausrüsten eines aktiven Skills mittels `!skills equip <skillname>` ist auch während eines Kampfes erlaubt und verbraucht bei erfolgreicher Ausführung einen vollständigen Kampfzug. Gemäß der bereits festgelegten Zugverwaltung ist diese Kampfaktion nur während des eigenen Zuges zulässig. Außerhalb eines Kampfes fällt kein Zugverbrauch an. Die Obergrenze von fünf aktiven Skills bleibt bestehen. `!skills unequip` ist auch während eines Kampfes zulässig und verbraucht keinen Zug. Ausgabeorte der übrigen Skillbefehle, Zugriffslevel und weitere Validierungsdetails sind noch nicht ausdrücklich bestätigt. Keine Template- oder Scriptänderung.

### Verbindlicher Zugverbrauch der Skillverwaltung
Das Ablegen eines aktiven Skills mittels `!skills unequip <skillname>` ist auch im Kampf kostenlos und beendet den Kampfzug nicht. Erfolgreiches Ausrüsten mittels `!skills equip <skillname>` während des eigenen Kampfzuges verbraucht einen vollständigen Zug. Außerhalb eines Kampfes sind beide Aktionen ohne Zugverbrauch möglich. Ein Spieler kann somit innerhalb seines eigenen Zuges einen Skill ablegen und einen anderen ausrüsten; der vollständige Wechsel kostet einen Zug. Reine Listenabfragen sind keine Kampfaktionen. Die maximale Anzahl von fünf ausgerüsteten aktiven Skills bleibt bestehen. Ob Ablegen auch außerhalb des eigenen Zuges zulässig ist, bleibt offen. Keine Template- oder Scriptänderung.

### Kampfstilübersicht und Verwaltung: !styles
Verbindliche Befehlsstruktur: `!styles` listet die Kampfstile mit ihren individuellen Stufen kompakt nebeneinander auf und nennt den aktiven Kampfstil separat. `!styles equip <stylename>` wechselt den aktiven Kampfstil. `!view-info style <stylename>` liefert Detailinformationen. Es kann nur ein Kampfstil gleichzeitig aktiv sein. Beim Wechsel bleiben die individuellen Stufen und Erfahrungspunkte erhalten.

```text
Deine Kampfstile sind:
Trickster(Lv.3) WeaponMaster(Lv.5) Guardian(Lv.2)
Aktiver Kampfstil: WeaponMaster(Lv.5)
```

Die Beispielstufen sind fiktiv. Zugriffslevel, Eingabe- und Ausgabeort sowie die Zulässigkeit und der Zugverbrauch eines Stilwechsels im Kampf bleiben ausdrücklich abzustimmen. Individuelle Vor- und Nachteile und XP-Mechaniken werden später beim Kampfstilsystem besprochen. Keine Template- oder Scriptänderung.

### Verbindlicher Zugverbrauch beim Kampfstilwechsel
`!styles equip <stylename>` ist innerhalb und außerhalb eines Kampfes zulässig. Außerhalb eines Kampfes entsteht kein Zugverbrauch. Innerhalb eines Kampfes verbraucht ein erfolgreicher Stilwechsel einen vollständigen Kampfzug und ist entsprechend der allgemeinen Zugverwaltung nur während des eigenen Zuges zulässig. Weitere Nachteile des Stilwechsels wurden angekündigt, aber noch nicht konkretisiert; diese werden beim Kampfstilsystem besprochen. Die reine Informationsabfrage `!styles` ist keine Kampfaktion. Zugriffslevel, Eingabe- und Ausgabeort sowie die Behandlung der erneuten Auswahl des bereits aktiven Stils bleiben noch ausdrücklich zu bestätigen. Keine Template- oder Scriptänderung.

### Kraftschubübersicht: !ignitions
Der verbindliche Befehl `!ignitions` erfordert Zugriffslevel 3 und gibt die Übersicht entsprechend dem Eingabeort im Hauptkanal oder privat aus. Ausschließlich erworbene Ignitions aus `[Ignitions]` werden kompakt nebeneinander mit ihrer individuellen Stufe angezeigt, im Format Name(Lv.Stufe). Die maximale Ausbaustufe beträgt 10. Detailinformationen sind über `!view-info ignition <name>` abrufbar.

```text
Deine Kraftschübe sind:
Ignition1(Lv.3) Ignition2(Lv.10) Ignition3(Lv.1)
```

Die Beispielnamen und Stufen sind fiktiv. Die Aktivierung und Wirkungsmechanik werden später beim Ignition-System ausgearbeitet. Die Meldung bei leerer Liste bleibt offen. Keine Template- oder Scriptänderung.

### Limit-Break-Übersicht: !limitbreaks
Der verbindliche Befehl `!limitbreaks` erfordert Zugriffslevel 3 und gibt die Übersicht entsprechend dem Eingabeort im Hauptkanal oder privat aus. Ausschließlich erworbene Limit Breaks aus `[LimitBreaks]` werden kompakt nebeneinander mit ihrem Namen angezeigt. Stufen und benötigte Limit-Break-Energie werden nicht in der Liste angezeigt. Detailinformationen sind über `!view-info limitbreak <name>` abrufbar.

```text
Deine Limit Breaks sind:
LimitBreak1 LimitBreak2 LimitBreak3
```

Die Beispielnamen sind Platzhalter. Die Meldung bei leerer Liste sowie die konkrete Aktivierungs- und Wirkungsmechanik bleiben offen. Keine Template- oder Scriptänderung.

### Währungsübersichten
Jede Währungsgruppe besitzt einen eigenen Informationsbefehl. `!orbs` zeigt Red Orbs und Black Orbs (`RedOrbs`, `BlackOrbs`); `!allied Notes` zeigt Allied Notes (`alliednotes`); `!doubleDollars` zeigt Double Dollars ($$, `DoubleDollars`); `!KillCOins` zeigt Kill Coins (`KillCoins`). Alle Bestände stammen aus `[Stuff]`. Die Befehlsschreibweisen wurden entsprechend der Nutzervorgabe übernommen. Ein zentraler `!wallet`-Befehl ist nicht vorgesehen. Kompakte einzeilige Ausgaben sind ein Gestaltungsvorschlag; genaue Texte, Zahlenformat, Zugriffslevel, Eingabe- und Ausgabeort bleiben abzustimmen. Keine Template- oder Scriptänderung.

### Verbindliche Ausgaberegeln der Währungsbefehle
Alle vier Währungsbefehle (`!orbs`, `!allied Notes`, `!doubleDollars`, `!KillCOins`) erfordern Zugriffslevel 3, können öffentlich oder privat eingegeben werden und antworten entsprechend dem Eingabeort. Auch Nullbestände werden angezeigt. `!orbs` zeigt zusätzlich zu den aktuellen Guthaben die kumulierten Ausgaben aus `RedOrbsSpent` und `BlackOrbsSpent`. Vorgegebene Satzstruktur: `Du besitzt derzeit <RedOrbs> RedOrbs und <BlackOrbs> BlackOrbs und hast davon schon insgesamt <BlackOrbsSpent> BlackOrbs und <RedOrbsSpent> RedOrbs ausgegeben.` Die übrigen Währungsbefehle bleiben kompakte Bestandsabfragen. Beispielbeträge sind fiktiv; konkrete Farbgestaltung und Zahlenformatierung bleiben offen. Ausgabetexte werden über `translation.dat` verwaltet. Keine Template- oder Scriptänderung.

### Verbindliche Verwaltung der Charakterbeschreibung
`!cdesc <Beschreibung>` legt die eigene Charakterbeschreibung fest oder überschreibt die bisherige Beschreibung vollständig. Änderungen sind nur außerhalb eines Kampfes zulässig. `!rdesc <nickname>` ruft die Beschreibung eines Spielercharakters ab, öffentlich oder privat mit Ausgabe entsprechend dem Eingabeort. Beide Befehle erfordern Zugriffslevel 3. Die maximale Beschreibungslänge beträgt 300 Zeichen. Die Beschreibung wird unter `[Descriptions]` im Schlüssel `Char` gespeichert und beim Beitritt zu einem Kampf automatisch ausgegeben. Benutzereingaben sind als unvertrauenswürdiger Text zu behandeln und dürfen nicht als MSL-Ausdrücke ausgewertet werden. Technische Validierung und IRC-Nachrichtenlängen bleiben bei der Implementierung zu berücksichtigen. Keine Template- oder Scriptänderung.

## Charakterlöschung
Ausschließlich BotAdmins mit Zugriffslevel 50 dürfen Spielercharaktere löschen. Eine selbstständige Charakterlöschung durch normale Spieler ist nicht vorgesehen. Der administrative Löschbefehl, Sicherheitsprüfungen, Bestätigung und mögliche Sicherung vor der Löschung bleiben für die nächste Besprechung offen. Keine Template- oder Scriptänderung.

### Administrativer Löschbefehl
Der Befehl `!delete character <nickname>` ist bestätigt und ausschließlich BotAdmins mit Zugriffslevel 50 vorbehalten. Die zuvor vorgeschlagenen weiteren Löschprüfungen, Bestätigung und Sicherung bleiben noch abzustimmen.

### Automatische Archivierung inaktiver Spielercharaktere (Zapped)
Nach längerer Inaktivität ohne erfolgreiche Anmeldung (ungefähr sechs Monate; exakte Frist noch offen) wird ein Spielercharakter automatisch archiviert. Grundlage ist `[Info] LastSeen`. Zunächst wird `[Battle] Status` von `alive` auf inaktiv gesetzt; als technischer Wert wird vorläufig `inactive` angenommen. Anschließend wird die Charakterdatei um einen zufällig generierten Namenszusatz hinter einem Unterstrich ergänzt und nach `Characters/Zapped/` verschoben. Beispiel: `Characters/Serkons.char` wird zu `Characters/Zapped/Serkons_982167ddgfas.char`. Der Spielfortschritt bleibt erhalten. Namenskollisionen im Archiv sind zu vermeiden. Archivierte Dateien sollen nicht als aktive Spielercharaktere behandelt werden; das Verhalten bei Neuregistrierung desselben Nicknames, Wiederherstellung, DNS-Zählung, Prüfintervall und genaue Inaktivitätsfrist bleiben abzustimmen. Zapped-Dateien enthalten private Spielerdaten und dürfen nicht veröffentlicht werden. Keine Script- oder Templateänderung; das Laufzeitverzeichnis wurde noch nicht angelegt.

### Reaktivierung archivierter Charaktere
Die Reaktivierung eines in `Characters/Zapped/` archivierten Spielercharakters ist ausschließlich mit administrativen Rechten (BotAdmin, Zugriffslevel 50) zulässig. Eine selbstständige oder automatische Reaktivierung durch den Spieler ist nicht vorgesehen. Der bisherige Spielfortschritt bleibt im Archiv erhalten. Reaktivierungsbefehl, Identitätsprüfung, Namenskollisionen, Auswahl bei mehreren Archivdateien und konkrete Wiederherstellungsroutine bleiben abzustimmen. Keine Template- oder Scriptänderung.

### Verbindlicher Reaktivierungsbefehl
`!restore character <archivname>` erfordert BotAdmin-Zugriffslevel 50. Als Parameter ist der vollständige archivierte Dateiname ohne `.char`, einschließlich des zufälligen Namenszusatzes, anzugeben, beispielsweise `!restore character Serkons_982167ddgfas`. Die Datei wird gezielt in `Characters/Zapped/` gesucht. Eine automatische Auswahl anhand des ursprünglichen Nicknames ist nicht vorgesehen. Identitätsprüfung, Namenskollisionen, Statusänderung und Aktualisierung von LastSeen bei Wiederherstellung bleiben abzustimmen. Keine Template- oder Scriptänderung.

### Verbindliche Namensreservierung durch Zapped
Bei `!neuer charakter` muss die allgemeine Namensprüfung zusätzlich sämtliche archivierten Spielercharaktere in `Characters/Zapped/` berücksichtigen. Mittels einer Schleife werden die ursprünglichen Charakternamen geprüft. Ist der gewünschte IRC-Nickname bereits einem archivierten Charakter zugeordnet, wird die Registrierung abgebrochen und der Spieler darauf hingewiesen, dass sein Charakter inaktiv ist und ausschließlich durch einen Administrator wiederhergestellt werden kann. Die Meldung wird über `translation.dat` verwaltet. Nur wenn im Archiv keine Übereinstimmung vorliegt und alle übrigen Registrierungsprüfungen erfolgreich sind, darf ein neuer Charakter erstellt werden. Archivierte Namen bleiben somit reserviert. Als technische Empfehlung soll der ursprüngliche Name aus `[BaseStats] Name` zuverlässig ermittelt werden, sofern er bei Registrierung korrekt gespeichert wurde; eine einfache Trennung am Unterstrich ist wegen zulässiger Unterstriche in IRC-Nicknames ungeeignet. Der genaue Vergleich und die Behandlung fehlender Namenswerte bleiben technische Planungspunkte. Auch bei einer Reaktivierung wird vorsorglich eine Überschreibprüfung empfohlen, etwa bei manuellen Dateiveränderungen. Keine Template- oder Scriptänderung.

### Verbindlicher Ablauf der Reaktivierung
Bei `!restore character <archivname>` werden die administrativen Rechte (Level 50) geprüft, die eindeutige Archivdatei unter `Characters/Zapped/` gesucht und der ursprüngliche Charaktername ermittelt. `[Battle] Status` wird auf `alive` gesetzt und `[Info] LastSeen` auf den aktuellen Zeitpunkt aktualisiert, damit keine sofortige erneute Archivierung erfolgt. Die Datei erhält ihren ursprünglichen Namen und wird nach `Characters/` zurückverschoben. Der BotAdmin erhält eine Erfolgsbestätigung. Kennwort-Hash, Spielfortschritt, Gegenstände, Attribute, Fähigkeiten und Währungen bleiben unverändert; ebenso Created, CreatedIP und LastIP. LastIP wird erst bei erfolgreicher Anmeldung aktualisiert. Die Reaktivierung vergibt weder automatisch Zugriffslevel 3 noch Voice; der Spieler muss sich regulär anmelden. Eine vorsorgliche Überschreibprüfung und eine fehlersichere Dateioperation werden für die technische Umsetzung empfohlen. Die genaue Inaktivitätsfrist, das Prüfintervall und die Identitätsprüfung durch den Administrator bleiben offen. Keine Template- oder Scriptänderung.

### Verbindliche Konfiguration der automatischen Inaktivitätsprüfung
Unter `[system]` in der späteren `system.dat.default` sind `EnableAutoZap=true` und `AutoZapDays=180` vorgesehen. Die automatische Archivierung ist standardmäßig aktiviert; die konfigurierbare Inaktivitätsfrist beträgt 180 Tage. Die Prüfung erfolgt einmal täglich sowie beim Botstart. Angemeldete Spieler sind von der automatischen Archivierung ausgeschlossen. Grundlage ist `[Info] LastSeen`. Bei deaktiviertem EnableAutoZap erfolgt keine automatische Archivierung; vorhandene Archivdateien bleiben unverändert. Diese Festlegung konkretisiert die bisher offene Frist und das Prüfintervall. Die technische Behandlung ungültiger Zeitwerte, die genaue Uhrzeit der täglichen Prüfung und die fehlersichere Dateioperation bleiben bei der Implementierung zu klären. Keine Template-, Konfigurations- oder Scriptänderung.

### Korrektur: Zap, Unzap und Archivbereinigung
Diese Festlegung ersetzt die früheren administrativen Befehle `!delete character <nickname>` und `!restore character <archivname>` vollständig. Eine direkte endgültige Löschung einzelner aktiver Spielercharaktere ist nicht vorgesehen. Stattdessen archiviert der administrative Zap-Befehl einen aktiven Charakter mit Status inactive, zufälligem Dateinamenszusatz und Verschiebung nach `Characters/Zapped/`. Unzap reaktiviert die eindeutig ausgewählte Archivdatei nach den bereits bestätigten Wiederherstellungsregeln. Vorgesehene Syntax entsprechend der Korrektur: `!zap <nickname>` und `!unzap <archivname>` (Parameterform aus dem bisherigen Ablauf abgeleitet). Der ausdrücklich festgelegte Adminbefehl `!clear zapped folder` löscht sämtliche archivierten Charakterdateien endgültig. Alle drei administrativen Aktionen sind Level 50 vorbehalten. Automatische Archivierung nach 180 Tagen und administrative Archivierung können dieselbe interne Routine verwenden (Umsetzungsvorschlag). Sicherheitsbestätigung, Schutz vor versehentlicher Archivleerung, Behandlung laufender Kämpfe und Freigabe der Namen nach endgültiger Archivlöschung bleiben abzustimmen. Keine Template- oder Scriptänderung.

### Verbindliche Sicherheitsbestätigung der Archivleerung
Der administrative Befehl `!clear zapped folder` (Level 50) leitet die endgültige Löschung sämtlicher archivierter Charakterdateien unter `Characters/Zapped/` ein. Der Bot nennt die Anzahl betroffener Dateien und warnt vor unwiderruflicher Löschung. Derselbe BotAdmin muss innerhalb von 60 Sekunden mit `!clear zapped folder confirm` bestätigen; bei ausbleibender oder ungültiger Bestätigung wird nichts gelöscht. Bei Bestätigung sind die administrativen Rechte erneut zu prüfen. Nach erfolgreicher Löschung meldet der Bot die tatsächliche Anzahl gelöschter Charakterdateien. Die freigewordenen Charakternamen sind vorbehaltlich der übrigen Namensprüfungen wieder registrierbar. Aktive Charakterdateien, das Template und das Archivverzeichnis selbst bleiben unberührt. Die private Befehlsausführung entspricht dem bestätigten Beispiel. Als technische Schutzmaßnahmen werden eine eindeutig an die Administratorsitzung gebundene Bestätigung und eine erneute Bestätigung bei zwischenzeitlich verändertem Archivbestand empfohlen. Keine Dateien gelöscht, keine Template- oder Scriptänderung.

## Einheitliche Charaktertyp-Kennzeichnung
Bestätigt: `[Info] flag=player` kennzeichnet echte Spielercharaktere und wurde in `Characters/to_make/new_char.char` ergänzt. Weitere verbindliche Werte sind `monster`, `boss`, `npc` und `summon`. Bei der Systembereinigung werden Spieler-Kampfwerte zurückgesetzt; eindeutig gekennzeichnete temporäre Gegner-, NPC- und Beschwörungskopien direkt unter Characters werden entfernt. Unbekannte oder fehlende Flags werden protokolliert und berechtigen nicht zur Löschung. Originale, Archive und Vorlagen bleiben unangetastet. Keine Scriptimplementierung oder Löschung vorgenommen.

## Individuelle Charaktertitel (CustomTitle)
Bestätigt: CustomTitle wird in der jeweiligen Spielerdatei gespeichert und darf ausschließlich durch Administratoren vergeben werden. Normale Spieler dürfen den Titel nicht selbst festlegen. Ein Verwaltungsbefehl wird später entwickelt. Die Ausgabe beim Kanalbeitritt ist im bereitgestellten JOIN-Snippet vorgesehen. Verbindlich: `CustomTitle` darf nicht in der Charaktervorlage ergänzt werden. Der Schlüssel wird erst bei administrativer Titelvergabe dynamisch mittels writeini in der jeweiligen Spielerdatei angelegt. Die genaue Section bleibt abzustimmen; das ursprüngliche JOIN-Snippet verwendet `Description` und wurde nicht geändert. Keine Scriptimplementierung.
