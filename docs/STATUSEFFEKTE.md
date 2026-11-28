# Statuseffekte

Stand: 28.11.2026. Spätere Erweiterung, nicht Teil des ersten Kampfprototyps. Konkrete Formeln und nicht ausdrücklich genannte Dauern bleiben offen.

## Negative Effekte
- Poison / HeavyPoison: Anteil der HP pro Zug abziehen; bis zu zwei Stapel, zweite Stufe verursacht schwereren Schaden. Timer in Kampfrunden.
- Blind / Stun: einen Zug aussetzen.
- Stagger: einen Zug aussetzen; bestimmte Monster und Bosse können nach Erreichen einer Schadensschwelle taumeln.
- Virus: Boosts und Ignitions für einige Runden gesperrt.
- Charm: Angreifer kontrolliert das Opfer für einige Runden; Selbstangriffe und Angriffe auf Verbündete möglich.
- Amnesia: keine Techniken oder Skills.
- Paralysis: für einige Runden bewegungs- und handlungsunfähig.
- Bored: mehrere Züge wegen Langeweile aussetzen.
- Drunk: mehrere Runden kampfunfähig.
- Zombie: Schwäche gegen Feuer und Licht, heilende Wirkungen verursachen Schaden, zusätzlich HP-Regeneration.
- Slow: erhebliche temporäre Geschwindigkeitsreduktion.
- Confuse: zufällige Angriffe für einige Runden, auch Selbstverletzung möglich.
- Curse: TP auf 0 setzen und normale TP-Regeneration für einige Runden sperren.
- Sleep: einige Züge aussetzen; ein erlittenener Treffer beendet den Effekt.
- StrengthDown, DefenseDown, IntDown: jeweiliges Attribut für einige Runden um drei Viertel (75 %) reduzieren; wirksamer Wert = aktueller Attributwert × 0,25. Vom Nutzer ausdrücklich bestätigt; Rundungsregeln bleiben offen. Gespeicherte Attribute und !stats-Anzeige unverändert; Effekt erst bei Bedarf in battleformulas.als berechnen.
- Elementar Dmg: Feuer-, Eis-, Blitz-, Wasser-, Erd- und Windzauber verursachen bei ausreichend hohem Spielerlevel in der nächsten Runde zusätzliche 5 % der maximalen HP des Opfers.
- Bereits bestätigt: Frozen verhindert Aktionen; Shock, Burning und Drowning verursachen Schaden pro Runde. Verhältnis zum späteren Elementarschadenssystem noch offen.

## Positive Effekte
- Reflect: einen magischen Angriff auf den Anwender zurückwerfen.
- Protect: gewöhnlichen Nahkampfschaden erheblich reduzieren.
- Shell: magischen Schaden erheblich reduzieren.
- En-Spell: Standardangriffe elementar verstärken, kann Elementarschaden auslösen und Angriffskraft gegen elementarschwache Monster erhöhen.
- Auto Revive: nach dem Fallen mit der Hälfte der maximalen HP wiederbeleben.
- Ethereal: für einige Runden Immunität gegen die meisten körperlichen Angriffe.
- Invincible: vollständige Immunität gegen Angriffe.
- Regenerating: bereits bestätigte HP-Regeneration pro Runde, begrenzt auf maximale HP.

## Solo-Schutz
Bei allein kämpfenden Spielern wird die Dauer von Statuseffekten stark reduziert, um dauerhaftes Sperren von Spieler oder Ziel zu vermeiden. Genaue Dauer und betroffene Effekte noch festlegen.

## Geist des Helden
Automatischer Buff bei ausreichendem Abstand des Spielerlevels unter der aktuellen Kampfserie. Erhöht Attribute, möglicherweise HP, und beeinflusst die Orb-Belohnung am Kampfende. Schwellen und Formeln offen.

## Template-Bereinigung
`weight` stammt aus früherem Code und wird entfernt; kein Gewichtssystem vorgesehen. Zuordnung weiterer Schlüssel, Timer und doppelte Zustände noch abzustimmen. Stagger ist als Mechanik vorgesehen, aber ein konkreter Template-Schlüssel wurde noch nicht festgelegt.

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
