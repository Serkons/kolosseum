# Botinitialisierung

## Erstkonfiguration
Das bereitgestellte ON START-Snippet dient als Referenz für die spätere Neuentwicklung in `control.mrc`. Vorgesehen sind Startmeldung, Titelleiste, Prüfung der Systemdatei, interaktive Abfrage fehlender Einstellungen, System-Defaults-Helfer, Verzeichnisprüfung und Initialisierung. Die genaue Reihenfolge und Behandlung abgebrochener Eingaben bleiben abzustimmen. BotName und BotPass wurden als zusätzliche Konfigurationsschlüssel vorgeschlagen, aber noch nicht ergänzt. NickServ-Anmeldung über ON CONNECT ist ein Vorschlag. Das NickServ-Kennwort darf nicht in Startmeldungen ausgegeben oder veröffentlicht werden. Administrative Identität darf nicht allein anhand eines frei wählbaren Nicknames authentifiziert werden. Die unterstützte mIRC-Version wird später festgelegt.

## Lizenzintegrität
Bestätigt: Die Datei `key` im Hauptverzeichnis enthält einen kodierten Urheberrechtshinweis. Beim Start prüft der Helfer `license_check` in `systemaliasses.als` die Integrität mittels SHA-256. Fehlende oder beschädigte Dateien werden mit dem vorgesehenen Inhalt wiederhergestellt. Aufruf über `control.mrc`. Die offizielle MIT-Lizenzdatei bleibt unverändert erhalten. Die Integritätsprüfung ist kein Aktivierungsmechanismus oder Kopierschutz. Kodierung ist keine Verschlüsselung; die Prüfung verhindert keine absichtlichen Quellcodeänderungen. Der genaue kanonische Inhalt, das Kodierungsformat und die Berechnung der Prüfsumme werden bei der Implementierung festgelegt. Noch keine Script- oder Konfigurationsänderung.

## Verbindliche Handhabung von BotPass
Das ursprüngliche START-Snippet sieht ein optionales NickServ-Kennwort vor. Bei fehlendem oder leerem BotPass wird das Kennwort interaktiv abgefragt. Bleibt die Eingabe leer, wird `none` gespeichert; beim nächsten Start erfolgt deshalb keine erneute Abfrage. Der Schreibfehler `%bosspass` ist zu `%botpass` zu korrigieren. Das Kennwort darf nicht in Klartext-Statusmeldungen ausgegeben werden.

Die Nickname-Festlegung erfolgt bereits beim ON START: Nachdem `%bot.name` aus `system.dat` gelesen und bestätigt wurde, setzt `/mnick %bot.name` den gewünschten Nickname als mIRC-Hauptnickname. BotPass bleibt optional. Bei leerer Eingabe wird `none` gespeichert. Die NickServ-Identifizierung erfolgt beim ON CONNECT über `$identifytonickserv`; der Helfer prüft selbst, ob BotPass weder leer noch `none` ist, und sendet nur bei gültigem Passwort eine IDENTIFY-Nachricht. Für den bestätigten Startablauf ist kein GHOST-Verfahren erforderlich.

## Verbindliche Code-Vorgabe für ON CONNECT
Vom Nutzer bestätigter und praktisch getesteter Ablauf für die Verarbeitung einer durch mIRC hergestellten IRC-Verbindung:

1. Bereits beim ON START wird der gewünschte Nickname aus `%bot.name` übernommen und mit `/mnick %bot.name` als mIRC-Hauptnickname festgelegt.
2. Beim ON CONNECT vergleicht Kolosseum den aktuellen Nickname `$me` mit dem gewünschten Nickname `%bot.name`.
3. Stimmen beide überein, wird `$identifytonickserv` aufgerufen. Der Helfer prüft eigenständig den in `system.dat` gespeicherten BotPass und sendet nur dann eine IDENTIFY-Nachricht an NickServ, wenn ein gültiges Passwort vorhanden ist.
4. Anschließend wird der automatische Kanalbeitritt mit einem Aufschub von zwei Sekunden vorbereitet. Beigetreten wird dem in `%battlechan` gespeicherten Kanal.
5. Stimmen `$me` und `%bot.name` nicht überein, wird der automatische Kanalbeitritt nicht ausgelöst.

Die Nickname-Festlegung erfolgt somit bereits beim START. Das ON-CONNECT-Event übernimmt nur noch die Prüfung des Nicknames, die NickServ-Identifizierung und die Vorbereitung des verzögerten Kanalbeitritts. Ein GHOST-Verfahren oder eine nachträgliche Nickname-Korrektur beim CONNECT ist für diesen Ablauf nicht mehr vorgesehen.

**Praktische Tests:** Die Nickname-Festlegung beim START, der automatische Beitritt zum konfigurierten Kanal nach zwei Sekunden und die NickServ-Identifizierung mit gültigem BotPass wurden erfolgreich getestet.

Der zusätzliche `ON NICK`-Event für die spätere Verwaltung von Zugriffsleveln ist davon unabhängig. Die vorgesehene Definition `on 3:NICK:` bleibt eine separate Funktion und ist noch nicht praktisch getestet.

## System-Defaults-Helfer
`$system_defaults_check` in `systemaliasses.als` initialisiert beim Start fehlende Verzeichnisvariablen anhand der Werte aus `system.dat` sowie fehlende Kampfvariablen (`%battleis=off`, `%battleisopen=off`). Bereits gesetzte Variablen bleiben nach Nutzervorgabe bestehen. Anschließend werden die benötigten MRC- und ALS-Module geladen. `control.mrc` und der aktuell ausführende Helfer bzw. dessen Aliasdatei dürfen nicht erneut geladen werden. Die bereitgestellte historische Modulliste dient als Referenz; Abweichungen zur verbindlichen neuen Modul- und Verzeichnisstruktur müssen vor Implementierung abgestimmt werden. Insbesondere muss der Helfer vor seinem ersten Aufruf verfügbar sein.

## Versionierte Systemkonfiguration
Neue zentrale Datei `version.ver` mit `[versions]`, `Bot=1.0`, `systemdat=0.1` gemäß Nutzerbeispiel. Der Helfer `system.dat.version` liest den Schlüssel `systemdat` aus dieser Datei; bei fehlendem Wert meldet er einen Fehler und liefert 0. `system_defaults_check` liest die bisherige Version aus `[version] SystemDatVersion` in `system.dat`. Nur wenn diese von `$system.dat.version` abweicht, erfolgt die Prüfung sämtlicher vorgesehenen Konfigurationsschlüssel und die Ergänzung fehlender Einträge mit Standardwerten. Vorhandene individuelle Einstellungen sollen erhalten bleiben. Nach erfolgreicher Prüfung wird innerhalb des Versionsblocks `writeini system.dat version SystemDatVersion $system.dat.version` ausgeführt. Weitere Initialisierungsaufgaben und Dateien werden bei Bedarf ergänzt. Die Versionsdatei und der Versionsschlüssel im Konfigurationstemplate wurden noch nicht angelegt. Offene Punkte: Abgleich Bot=1.0 mit BotVersion=1.0Beta, Bootstrap der Aliasdatei, Umgang mit absichtlich leeren Werten und fehlerhafter Versionsdatei, genaue Modulliste und Ladeverhalten. Nutzersnippets sind unveränderte Referenzen; keine eigenmächtigen Codeänderungen. Keine Scriptimplementierung.

## Versionshelfer battle.version
Verbindliche unveränderte Nutzervorgabe:

```mirc
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
; Version des Bots bot
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
battle.version {  
  if ($readini(version.ver, versions, Bot) = $null) { echo -a 04ERROR: version.ver ist entweder nicht vorhanden oder beschädigt! | return 1.0Beta }
  else { return $readini(version.ver, versions, Bot) } 
}
```

Der Helfer liest `[versions] Bot` aus `version.ver` und liefert bei fehlendem Wert nach Fehlermeldung `1.0Beta`. Vorgesehener Speicherort ist `systemaliasses.als`, gemeinsam mit `system.dat.version`. Verwendung unter anderem in Startmeldung und Titelleiste. Die konkrete Anfangsversion der Versionsdatei und die Ergänzung von `[version]` in `system.dat.default` sind noch nicht ausdrücklich bestätigt. Keine Script- oder Konfigurationsänderung.

## Verbindliche Versionsdateien
Die zentrale `version.ver` wurde mit `[versions]`, `Bot=1.0Beta` und `systemdat=0.1` angelegt. In `system.dat.default` wurde der redundante Schlüssel `[system] BotVersion` entfernt und `[version] SystemDatVersion=0.1` ergänzt. Die Versionsdatei ist die Quelle der aktuellen Bot- und Konfigurationsversion; die SystemDatVersion in der individuellen system.dat kennzeichnet die installierte Konfigurationsstruktur. Diese Festlegung ersetzt frühere abweichende Versionsvorschläge. Beide Versionshelfer bleiben unverändert; keine Scriptimplementierung.

## Verzeichnisvariablen und zentrale Helfer
Die vorgeschlagene Zuordnung ist grundsätzlich bestätigt: `%player_folder` = CharacterFolder, `%boss_folder` = BossFolder, `%monster_folder` = MonsterFolder, `%npc_folder` = NPCFolder, `%summon_folder` = SummonsFolder, `%dungeon_folder` = DungeonFolder, `%db_folder` = DBFolder, `%list_folder` = listFolder, `%text_folder` = TextFolder, `%help_folder` = HelpFolder, `%documentation_folder` = DocumentationsFolder. Unterverzeichnisse: `%zapped_folder` und `%template_folder`, abgeleitet vom Charakterverzeichnis. Die genaue relative oder vollständige Pfadsemantik muss vor Implementierung abgestimmt werden, da `zap_path` den Spielerpfad bereits voranstellt.

Originale Nutzervorlage (unverändert, nicht getestet oder implementiert):

```mirc
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
; Pfadhelfer
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
char { return " $+ $mircdir $+ %player_folder $+ $1 $+ .char" }
boss { return " $+ $mircdir $+ %boss_folder $+ $1 $+ .char" } 
mon { return " $+ $mircdir $+ %monster_folder $+ $1 $+ .char" }
npc { return " $+ $mircdir $+ %npc_folder $+ $1 $+ .char" }
summon { return " $+ $mircdir $+ %summon_folder $+ $1 $+ .char" } 
zapped { return " $+ $mircdir $+ %player_folder $+ zapped $+ \ $+ $1 $+ .char" }
lstfile { return " $+ $mircdir $+ lsts\ $+ $1" }
txtfile {  return " $+ $mircdir $+ txts\ $+ $1" }
dbfile { return " $+ $mircdir $+ dbs\ $+ $1" }
dungeonfile { return " $+ $mircdir $+ dungeons\ $+ $1 $+ .dungeon $+ " }
char_path { return " $+ $mircdir $+ %player_folder $+ " }
mon_path { return " $+ $mircdir $+ %monster_folder $+ " }
boss_path { return " $+ $mircdir $+ %boss_folder $+ " }
npc_path { return " $+ $mircdir $+ %npc_folder $+ " }
zap_path { return " $+ $mircdir $+ %player_folder $+ %zapped_folder $+ " }

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
; Password aliases
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
password { set %password $readini($char($1), n, Info, Password) }
passhurt { set %passhurt $readini($char($1), Info, Passhurt) | return }
clr_passhurt { writeini $char($1) Info Passhurt 0 | unset %passhurt | return }
```

Zusätzliche vorgeschlagene Helfer: `summon_path`, `dungeon_path`, `db_path`, `lst_path`, `txt_path`, `help_path`, `documentation_path`, `template_path`, `helpfile`, `templatefile`; für Anmeldeversuche `passhurt_stage`, `clr_passhurt_stage`, `inc_passhurt`. Der Nutzer erlaubt zusätzliche sinnvolle Helfer, nicht eigenmächtige Änderungen an bestehenden Snippets. Details der neuen Helfer werden später festgelegt. Offene Abweichungen: `lstfile` verwendet `lsts\` statt des vereinbarten `lst\`; `txtfile`, `dbfile`, `dungeonfile` verwenden feste Verzeichnisse statt Konfigurationsvariablen; `zapped` verwendet einen festen Unterordner, `zap_path` setzt einen relativen Unterordner voraus. Vor Anpassungen ausdrückliche Zustimmung einholen. Passwort-Hash und globale Variablen später sicher behandeln. Keine Scriptimplementierung.

## Genehmigte Anpassungen der fünf Pfadhelfer
Der Nutzer hat ausdrücklich die Umstellung der fünf Helfer auf die vorgesehenen Verzeichnisvariablen genehmigt. Die ursprüngliche Vorlage bleibt als Referenz erhalten; für die spätere Implementierung gelten folgende Fassungen:

```mirc
zapped { return " $+ $mircdir $+ %player_folder $+ %zapped_folder $+ $1 $+ .char" }
lstfile { return " $+ $mircdir $+ %list_folder $+ $1" }
txtfile {  return " $+ $mircdir $+ %text_folder $+ $1" }
dbfile { return " $+ $mircdir $+ %db_folder $+ $1" }
dungeonfile { return " $+ $mircdir $+ %dungeon_folder $+ $1 $+ .dungeon $+ " }
```

Pfadkonvention für diese Fassungen: Die Verzeichnisvariablen enthalten relative Pfade mit abschließendem Backslash. `%zapped_folder` enthält nur den relativen Unterordner `Zapped\`, da `%player_folder` bereits vorangestellt wird; dadurch bleibt auch der ursprüngliche `zap_path` unverändert verwendbar. Die Konfigurationswerte selbst bleiben unverändert. Alle übrigen Nutzersnippets bleiben unverändert. Noch keine Scriptimplementierung oder Laufzeitprüfung.

## Dynamische Anlage von BotName und BotPass
Eine vorherige Aufnahme der Schlüssel BotName und BotPass in system.dat.default ist nicht erforderlich. Das ursprüngliche START-Event fragt fehlende Werte ab und legt die Schlüssel über writeini in der individuellen system.dat an. Für eine leere Kennworteingabe gilt die bereits dokumentierte Vorgabe `none`; der Schreibfehler im ursprünglichen Snippet bleibt bei der späteren Implementierung zu berücksichtigen. Die Vorlage bleibt unverändert. Keine Änderung an Nutzersnippets oder Implementierung.

## Bootstrap des Systemhelfers
Bestätigt: `control.mrc` prüft zu Beginn von ON START über den lokalen Alias `systemhelper`, ob die zentrale Aliasdatei existiert. Fehlt sie, wird eine Fehlermeldung ausgegeben und das START-Event mit halt abgebrochen. Andernfalls wird die Aliasdatei vor dem ersten Aufruf von `$battle.version` geladen. Der Nutzer hat Verbesserungen am neuen Snippet ausdrücklich erlaubt. Vorschläge: bedingungsloses elseif durch else ersetzen, vorzeitige schließende Klammer entfernen und `$systemhelper` auch beim Laden verwenden. Die spätere Implementierung soll außerdem Ladefehler berücksichtigen. Namensentscheidung bestätigt: Die verbindliche Modulplanung bleibt maßgeblich; der Dateiname lautet `systemaliasses.als`. Die abweichende Schreibweise im START-Snippet war ein Tippfehler. Keine Umbenennung oder Scriptimplementierung vorgenommen; praktische Prüfung steht aus.

Der lokale Bootstrap-Alias lautet entsprechend `alias systemhelper { return systemaliasses.als }`. Die Modulplanung bleibt unverändert.

## Tokenbasierte Modulprüfung
Bestätigt: Benötigte Module werden anhand der verbindlichen Modulplanung in einer durch Leerzeichen getrennten Tokenliste (Trennzeichen 32) verwaltet. Die Liste wird mit einer while-Schleife durchlaufen; jede Datei wird mittels `$exists` geprüft. `$numtok` und `$gettok` sind die vorgeschlagenen Helfer für den Durchlauf, `$istok` kann zur Prüfung der Listenmitgliedschaft verwendet werden. Vorgeschlagen sind getrennte Listen für MRC- und ALS-Dateien, damit jeweils der passende Ladebefehl verwendet wird. `control.mrc` und `systemaliasses.als` werden nicht erneut geladen. Fehlende Module werden protokolliert; der Bot setzt die Initialisierung mit eingeschränktem Funktionsumfang fort. Ausnahme: Der zentrale Systemhelfer bleibt gemäß Bootstrap-Regel zwingend erforderlich. Die genaue Protokollierung, Behandlung von Ladefehlern und Absicherung abhängiger Funktionen sind noch festzulegen. Keine Scriptimplementierung oder Laufzeitprüfung.

## Zentrale Fehlerprotokollierung
Bestätigt: `error.log` im Hauptverzeichnis dient der Fehlersuche durch den Betreiber. Der zentrale Helfer `error_log` in `systemaliasses.als` protokolliert fehlende Module, eingeschränkten Start und später weitere Systemfehler, beispielsweise fehlende Datenbanken und beschädigte Konfigurationsdateien. Einträge enthalten Datum, Uhrzeit, Meldungsart und Beschreibung. Beispiel: `[29.11.2026 06:35:12] WARNUNG: attacks.mrc fehlt.` Zugangsdaten und Passwörter dürfen nicht protokolliert werden. Die konkrete Helfersyntax, Aufbewahrung und Behandlung von Fehlern vor dem Laden des Systemhelfers bleiben offen. Noch keine Scriptimplementierung oder Logdatei angelegt.

## Verzeichnisprüfung und verschachtelte Helfer
Bestätigter Entwurf: `directory_check` in `systemaliasses.als` prüft einen Verzeichnispfad mit `$isdir`, erstellt ein fehlendes Verzeichnis mit `/mkdir`, überprüft anschließend erneut dessen Existenz und ruft bei Fehlern `error_log` auf. Der Helfer wird unter anderem von `$system_defaults_check` verwendet und ist auch außerhalb der Initialisierung wiederverwendbar. Übergeordnete Verzeichnisse müssen vor ihren Unterverzeichnissen geprüft bzw. erstellt werden. Allgemeines Entwicklungsprinzip: Wiederkehrende Aufgaben werden in zentralen eigenen Helfern zusammengefasst, die interne MSL-Funktionen und andere eigene Helfer nutzen dürfen. Dadurch werden redundante Codeabschnitte vermieden. Konkrete Aufrufsyntax und Rückgabewerte werden bei der Implementierung festgelegt. Noch keine Scriptimplementierung oder Laufzeitprüfung.

## Kampfvariablen
Bestätigt: `%battleis` signalisiert ausschließlich, ob ein Kampf aktiv ist. `%battleisopen` signalisiert ausschließlich, ob der Beitritt zum Kampf erlaubt ist. Beide verwenden on/off. Nach Ablauf der Anmeldephase wird `%battleisopen` auf off gesetzt; weitere Beitritte sind nicht möglich, während der Kampf aktiv bleibt. Nach Kampfende stehen beide auf off. Die ursprüngliche Initialisierung bleibt unverändert:

```mirc
if (%battleis = $null) { set %battleis off }
if (%battleisopen = $null) { set %battleisopen off }
```

Die Behandlung eines unerwarteten Neustarts während eines aktiven Kampfes ist noch offen. Keine Scriptimplementierung.

## Systembereinigung bei Betriebsunterbrechungen
Nutzervorgabe: Bei Abbruch, Quit und Disconnect werden sämtliche Timer für Kampfankündigungen, Idle und weitere Kampfaufgaben beendet, sämtliche Kampfvariablen auf ihre Ausgangswerte zurückgesetzt und Charakterwerte zwischen BaseStats und Battle synchronisiert. Weitere systemrelevante Bereinigungen werden bei zukünftigen Erweiterungen berücksichtigt. Permanente BaseStats bleiben erhalten; die entsprechenden temporären Werte in [Battle] werden daraus wiederhergestellt. Vorgeschlagener zentraler Helfer: `system_cleanup` in `systemaliasses.als`, wiederverwendbar und mehrfach gefahrlos aufrufbar. Vorgeschlagene zusätzliche Aufrufpunkte sind ON EXIT und eine nachträgliche Bereinigung beim ON START nach einem Absturz. Die genaue Zuordnung der mIRC-Ereignisse (insbesondere eigener Quit gegenüber Quit anderer Nutzer), Timerliste, Behandlung temporärer Kampfdaten und Erkennung eines unbereinigten Starts sind vor Implementierung festzulegen. Kein pauschales Beenden fremder Timer. Keine Scriptimplementierung oder Laufzeitprüfung.

## Flagbasierte Charakterbereinigung
Bestätigt: Gegnerdateien enthalten unter `[Info]` den Schlüssel `flag`. Festgelegte Werte: `monster`, `boss`, `npc`. Die Kennzeichnung bleibt in den temporären Kopien unter Characters erhalten. Bei einem Abbruch werden diese Kopien anhand ihrer Flags eindeutig identifiziert und entfernt; bei Spielercharakteren werden ausschließlich die Kampfwerte zurückgesetzt. Vorgeschlagen: zentraler Helfer `character_cleanup`, aufgerufen durch `system_cleanup`, mit `$findfile`, `$readini` und `$istok`. Nur .char-Dateien direkt im Charakterverzeichnis prüfen, nicht rekursiv in Zapped oder to_make. Ausschließlich explizit bekannte temporäre Flags dürfen zur Löschung führen; unbekannte oder fehlende Flags allein berechtigen nicht zur Löschung. Originaldateien in den jeweiligen Gegnerverzeichnissen bleiben unangetastet. `flag=summon` ist inzwischen bestätigt. Zuverlässige Spieleridentifikation und genaue Implementierung bleiben offen. Keine Dateien gelöscht, keine Scriptimplementierung oder Laufzeitprüfung.

## Einheitliche Charaktertyp-Kennzeichnung
Bestätigt: `[Info] flag=player` kennzeichnet echte Spielercharaktere und wurde in `Characters/to_make/new_char.char` ergänzt. Weitere verbindliche Werte sind `monster`, `boss`, `npc` und `summon`. Bei der Systembereinigung werden Spieler-Kampfwerte zurückgesetzt; eindeutig gekennzeichnete temporäre Gegner-, NPC- und Beschwörungskopien direkt unter Characters werden entfernt. Unbekannte oder fehlende Flags werden protokolliert und berechtigen nicht zur Löschung. Originale, Archive und Vorlagen bleiben unangetastet. Keine Scriptimplementierung oder Löschung vorgenommen.

## Bereinigung temporärer Kampfdateien
Bestätigt: Bei einem Kampf- oder Verbindungsabbruch entfernt `system_cleanup` die temporären Dateien `battle.dat` und `lst/turnorder.lst` (Listenverzeichnis gemäß Systemkonfiguration). Beim nächsten Kampf werden beide neu erstellt. Vorgesehene Reihenfolge: Kampftimer beenden, Charakterdateien bereinigen, temporäre Kampfdateien entfernen, Kampfvariablen zurücksetzen. Die genaue Fehlerbehandlung und Aufrufreihenfolge werden bei der Implementierung geprüft. Keine Dateien tatsächlich gelöscht und kein Script implementiert.

## Verbindliche Benutzerlistenbereinigung
ON QUIT enthält zusätzlich exakt folgende Nutzervorgabe:

```mirc
.auser 1 $nick | .flush 1
```

ON DISCONNECT enthält exakt folgende Nutzervorgabe:

```mirc
.flush 1 | .flush 3 | .flush 50
```

Die vorherige Empfehlung, Level 50 beim Disconnect zu erhalten, ist damit verworfen. Keine eigenmächtige Änderung der Befehle oder ihrer Reihenfolge. Die erneute Vergabe von Level 50 nach Wiederverbindung und die genaue Eventeinbindung sind mit dem Nutzer vor Implementierung abzustimmen. Bei Unklarheiten vor Änderungen nachfragen. Keine Scriptimplementierung oder Laufzeitprüfung.

## ON JOIN und Wiedervergabe des Administratorlevels
Bestätigt: Keine Vergabe von Level 50 beim ON CONNECT. Die Prüfung erfolgt später beim ON JOIN. Folgende Nutzersnippets dienen als Referenz, ohne eigenmächtige Änderungen an Befehlen oder Bedingungen:

```mirc
on 1:JOIN:%battlechan:{ 
 .auser 1 $nick | .flush 1

 if ($isfile($char($nick)) = $true) {
   var %custom.title = $readini($char($nick), Description, CustomTitle)
   $set_chr_name($nick) | $display.message(10 $+ %real.name %custom.title  $+  $readini($char($nick), Descriptions, Char), global)
   var %bot.admins $readini(system.dat, system, bot.owner)
   if ($istok(%bot.admins,$nick,46) = $true) {  .auser 50 $nick }

   mode %battlechan +v $nick
 }
}

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
; Ermittelt den Charakter Realname
; name
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
set_chr_name {
 set %real.name $readini($char($1), BaseStats, Name)
 set %file $char($1)
 set %file.name $remove(%file, " $+ $mircdir $+ characters\, .char $+ ")
 if (%real.name = $null) { set %real.name $1 | return }
 else { return }
}

;;;;;;;; Nachrichtenvermittlung
;; $1 Nachricht
;; $2 Ziel
;; $3 nur zutreffend für private nachrichten.
;; Anwendung $display.message(Text,ziel)
display.message {
 var %message.to.display = $1
 var %target = $2
 if (%target == global) { msg %battlechan %message.to.display }
 if (%target == private) && ($3 != null) { msg $3 %message.to.display }
}
```

Nachrichtenvermittlung: global sendet an %battlechan, private an den dritten Parameter. set_chr_name ermittelt BaseStats Name mit Rückfall auf den übergebenen Namen. Offene Abgleiche vor Implementierung: `bot.owner` gegenüber vereinbartem `BotAdmin`, Nickname-Prüfung allein authentifiziert keinen Administrator, Voice beim JOIN gegenüber bisheriger Voice-Vergabe nach Login, CustomTitle unter Description gegenüber bestehender Section Descriptions, fest eingetragener characters-Pfad, Prüfung des dritten Nachrichtenparameters. Die JOIN-Logik wird später mit dem Nutzer abgestimmt. Keine Scriptimplementierung oder Laufzeitprüfung.

## Individuelle Charaktertitel (CustomTitle)
Bestätigt: CustomTitle wird in der jeweiligen Spielerdatei gespeichert und darf ausschließlich durch Administratoren vergeben werden. Normale Spieler dürfen den Titel nicht selbst festlegen. Ein Verwaltungsbefehl wird später entwickelt. Die Ausgabe beim Kanalbeitritt ist im bereitgestellten JOIN-Snippet vorgesehen. Verbindlich: `CustomTitle` darf nicht in der Charaktervorlage ergänzt werden. Der Schlüssel wird erst bei administrativer Titelvergabe dynamisch mittels writeini in der jeweiligen Spielerdatei angelegt. Die genaue Section bleibt abzustimmen; das ursprüngliche JOIN-Snippet verwendet `Description` und wurde nicht geändert. Keine Scriptimplementierung.

## mIRC-Kompatibilitätsprüfung
Bestätigt: Die Versionsprüfung dient ausschließlich der Information und Warnung des Betreibers. Eine abweichende mIRC-Version führt nicht zum Abbruch der Initialisierung oder zu einer Nutzungssperre. Bekannte Kompatibilitätsprobleme werden ausdrücklich benannt; ältere und neuere ungetestete Versionen erhalten höfliche Warnungen. Das ursprüngliche START-Snippet nennt mIRC 7.41 als Referenz und Probleme mit readini und techniques.db bei 6.3. Diese historischen Angaben stammen vom Nutzer; die Referenzversion für die Neuentwicklung wird anhand späterer Funktionstests bestimmt. Die Versionswahl bleibt dem Betreiber überlassen. Keine Änderung des Nutzersnippets, keine Implementierung oder praktische Kompatibilitätsprüfung.

## IRC-Verbindungsaufbau
Option A bestätigt: Die Wahl des IRC-Netzwerks und der Verbindungsaufbau bleiben dem Betreiber und der vorhandenen mIRC-Verbindungsverwaltung überlassen. Kolosseum baut beim START-Event keine eigene Serververbindung auf und benötigt hierfür keine zusätzlichen Server-, Port- oder TLS-Konfigurationsschlüssel. Die Verarbeitung einer bestehenden Verbindung erfolgt später im ON CONNECT-Event. Keine Scriptimplementierung oder Konfigurationsänderung.

## Abschluss der Initialisierung
Bestätigt: Eine übersichtliche, dynamisch ermittelte Systemübersicht im mIRC-Statusfenster zeigt Botversion, SystemDat-Version, Ergebnisse der Verzeichnis-, Modul-, Kampf- und Lizenzinitialisierung, BotName, BotAdmin, BattleChan sowie Fehler- und Warnungsanzahl. Keine Kennwörter anzeigen. Fehlende Module führen gemäß bisheriger Festlegung zu eingeschränkter Betriebsbereitschaft. Vorgesehene Statusmeldungen: betriebsbereit, eingeschränkt betriebsbereit und bei zwingenden fehlenden Komponenten Initialisierung abgebrochen. Die IRC-Verbindung bleibt dem Betreiber überlassen. Die genaue Darstellung und Zählerimplementierung werden bei der Programmierung festgelegt. Keine Scriptimplementierung oder Laufzeitprüfung.

## NickServ-Helfer identifytonickserv
Verbindliche Nutzervorlage für `systemaliasses.als`:

```mirc
identifytonickserv {
  var %bot.pass $readini(system.dat, system, botpass)
  if (%bot.pass != $null) && (%bot.pass != none) { /.msg nickserv identify %bot.pass }
}
```

Unverändert dokumentiert. Durch die ausdrücklich vom Nutzer gelieferte Ausbesserung werden sowohl leere Werte als auch `none` ausgeschlossen. Alle anderen Kennwortwerte werden zur Authentifizierung an NickServ gesendet; die tatsächliche Kennwortprüfung übernimmt NickServ. Keine Scriptimplementierung oder Laufzeitprüfung.

## Automatischer Kanalbeitritt
Bestätigt: Kolosseum darf `%battlechan` erst betreten, wenn der aktuelle Nickname tatsächlich dem gewünschten Nickname entspricht (`$me == %bot.name`). Ist der Nickname beim CONNECT bereits korrekt, beginnt der zweisekündige Aufschub unmittelbar nach der Prüfung. Muss der Nickname geändert werden, beginnt der zweisekündige Aufschub erst nach der tatsächlichen Bestätigung des erfolgreichen Nickname-Wechsels durch den IRC-Server. Eine bloße Anforderung des Nickname-Wechsels reicht nicht aus. Der Join-Timer darf daher nicht bedingungslos beim CONNECT gestartet werden. Ein vor dem Join erfolgender Disconnect muss einen noch ausstehenden Join-Timer abbrechen. Noch keine Scriptimplementierung oder Laufzeitprüfung.

## Automatisches Kampfsystem und Keep-Alive
Zurückgestellt: Automatische Kampfverwaltung und Keep-Alive werden vorerst nicht beim ON CONNECT gestartet. Zunächst werden Verbindungsaufbau, Nickname-Prüfung und Kanalbeitritt als stabiles Fundament umgesetzt und manuell getestet. Erst nach erfolgreichen manuellen Kampftests wird die spätere Timer-Steuerung erneut besprochen. Die folgenden bisherigen Timer- und Codeentwürfe bleiben bis dahin ausschließlich als Entwicklungsreferenz erhalten und sind nicht Bestandteil des aktuellen CONNECT-Ablaufs.

Bisherige Nutzervorgabe (vorerst nicht aktivieren):

```mirc
; Einen „Keep-Alive“-Timer starten.
/.timerAutomatedBattleTimerCheck 0 300 /system.autobattle.timercheck
```

```mirc
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
; Ein Timer führt dies alle 5
; Minuten aus. Dies startet
; den Bot neu, falls er hängen bleibt.
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
system.autobattle.timercheck {
  if (%battleisopen = on) { return }
  if (%battleis = on) { return }
  if ($readini(system.dat, system, automatedbattlesystem) = off) { return }

  var %battlestart.timer.secs $timer(battlestart).secs
  if (%battlestart.timer.secs = $null) { $clear_battle }
}
```

Der Helfer stößt bei fehlendem BattleStart-Timer und nicht aktivem bzw. offenem Kampf die Wiederherstellung des Kampfablaufs an; er startet nicht unmittelbar mIRC neu. Der Konfigurationsschlüssel AutomatedBattleSystem=on ist inzwischen bestätigt. Das Snippet prüft ausdrücklich auf off, nicht auf on.

### clear_battle
Zentraler Koordinationshelfer gemäß Nutzervorgabe, der weitere spezialisierte Helfer aufruft: Kampftimer durch clear_timers beenden, Schatzgoblin im Kampf prüfen und mit einer später festzulegenden Wahrscheinlichkeit Schatzdungeon auslösen, Kampfinformationen entfernen, gesetzte Kampfvariablen durch clear_variables bereinigen, erreichtes Kopfgeld prüfen, temporäre Kampftextdateien entfernen, bei aktiviertem automatischem Kampfsystem nächsten Kampf durch weitere Helfer ankündigen, Eroberungszusammenfassung aufrufen, Shop-NPC-Status einschließlich Entführungen prüfen, neues Kopfgeld festlegen, Auktionshausstatus und Drachen-Events prüfen. Weitere Aufgaben folgen mit den jeweiligen Spielsystemen. Die Reihenfolge und Abgrenzung gegenüber system_cleanup beim Disconnect sind noch festzulegen, insbesondere damit bei Verbindungsabbruch keine neuen Kämpfe oder Ereignisse ausgelöst werden.

### clear_timers
Unveränderte Nutzervorgabe:

```mirc
alias clear_timers {
  /.timerBattleStart off
  /.timerBattleNext off
  /.timerBattleBegin off
}
```

Weitere Kampftimer werden später ergänzt. Vorgeschlagen: Keep-Alive-Timer bei gewöhnlicher Kampfbereinigung weiterlaufen lassen, bei Disconnect hingegen beenden. Keine Änderung der gelieferten Snippets, keine Scriptimplementierung oder Laufzeitprüfung.

## Automatischer Kampfkreislauf
Bestätigt: `[system] AutomatedBattleSystem=on` ist der Standardwert und wurde in system.dat.default ergänzt. `$clear_battle` ruft bei aktiviertem automatischem Kampfsystem den Helfer `$system.start.newbattle` auf. Dieser startet den Ankündigungstimer BattleStart; seine konkrete Implementierung und Zeitparameter werden später festgelegt. Die fünfminütige Prüfung durch system.autobattle.timercheck bleibt unverändert: Bei offenem oder aktivem Kampf, deaktiviertem System oder vorhandenem BattleStart-Timer erfolgt keine erneute Bereinigung. Fehlt der Timer und sind die übrigen Voraussetzungen erfüllt, ruft sie clear_battle erneut auf, welches die Bereinigung und den nächsten Ankündigungszyklus koordiniert. Keine Änderung der Nutzersnippets, keine Scriptimplementierung oder Laufzeitprüfung. Die SystemDat-Version bleibt während der Entwicklung der noch unveröffentlichten initialen Vorlage unverändert bei 0.1.

## Zeitsteuerung automatischer Kämpfe
Bestätigt: Feste konfigurierbare Zeitabstände, keine zufällige Verzögerung. `[system] TimeBetweenBattles` bestimmt die Wartezeit bis zur nächsten Kampfankündigung, wenn kein Spieler beigetreten ist. `[system] TimeToEnter` bestimmt die Beitrittszeit für `!enter`. Nach Ablauf der Beitrittszeit wird die Anmeldung geschlossen; ohne Teilnehmer erfolgt eine entsprechende Kanalmeldung mit der Wartezeit bis zur nächsten Ankündigung. Anschließend beginnt der nächste Ankündigungszyklus. Sekunden als Einheit bestätigt; beide Standardwerte betragen 120 Sekunden. TimeBetweenBattles gilt auch nach einem erfolgreich abgeschlossenen Kampf. Verbindliche Entwicklungsregel: Alle neu festgelegten Systemeinstellungen werden in system.dat.default und bei der späteren Implementierung in system_defaults_check berücksichtigt, damit fehlende Schlüssel bei der Konfigurationsmigration ergänzt werden. Die beiden neuen Schlüssel werden nach Festlegung ihrer Standardwerte in die Vorlage aufgenommen. Keine Scriptimplementierung oder Änderung bestehender Snippets.

## Verbindliche Standardzeiten
`TimeBetweenBattles=120` und `TimeToEnter=120` unter `[system]` in system.dat.default ergänzt. Beide Werte sind Sekunden und individuell konfigurierbar. Bei der späteren Implementierung von system_defaults_check müssen fehlende Schlüssel mit diesen Standardwerten ergänzt werden; vorhandene individuelle Werte bleiben erhalten. Auch nach einem erfolgreich abgeschlossenen Kampf gilt TimeBetweenBattles. SystemDat-Version bleibt bei 0.1 während der Entwicklung der initialen Vorlage. Keine Scriptimplementierung oder Laufzeitprüfung.

## Durchgehender automatischer Kampfzyklus
Bestätigt: Nach erfolgreichem Kampfabschluss und Bereinigung durch `$clear_battle` startet über `$system.start.newbattle` erneut der Ankündigungstimer BattleStart mit dem Wert TimeBetweenBattles. Derselbe Wartezeitwert gilt, wenn kein Spieler beigetreten ist. Nach Ablauf der Wartezeit erfolgt die Kampfankündigung und `%battleisopen` wird auf on gesetzt. TimeToEnter bestimmt ausschließlich die Dauer der Beitrittsphase für `!enter`. Nach deren Ablauf wird der Beitritt geschlossen. Der Kreislauf wiederholt sich bei aktiviertem automatischem Kampfsystem; die fünfminütige Überwachung bleibt als Absicherung bestehen. Keine zusätzlichen Zeitschlüssel erforderlich. Keine Scriptimplementierung oder Laufzeitprüfung.

## Manuelle Kampfankündigung
Bestätigt: Der administrative Befehl `!start bat` ist für die manuelle Kampfankündigung bei `AutomatedBattleSystem=off` vorgesehen. Zugriffslevel 50 gemäß administrativem Berechtigungskonzept. Vorgeschlagen: Umsetzung in battlecontrol.mrc, Wiederverwendung der regulären Ankündigungshelfer und Beitrittszeit TimeToEnter. Noch abzustimmen: unmittelbare Ankündigung oder Wartezeit, Verhalten bei bereits offenem oder aktivem Kampf und genaue Befehlsimplementierung. Keine Scriptimplementierung oder Konfigurationsänderung.

## Ausführung von !start bat
Bestätigt: Nach Eingabe von `!start bat` bei deaktivierter automatischer Kampfankündigung wird der zuständige Helfer aufgerufen. Dieser veranlasst die Ankündigungsmeldung, Monstergenerierung und weitere notwendige Berechnungen. Der Befehl selbst dient als Auslöser. Die genaue interne Ablauflogik, Helferbezeichnung und weitere Aufgaben werden bewusst erst bei der Entwicklung des Kampfsystems festgelegt. Keine zusätzlichen Anforderungen vorwegnehmen. Keine Scriptimplementierung oder Konfigurationsänderung.


## ON CONNECT: Bestehende Kämpfe und globale Kampfstatistik
Nutzervorgabe: Einmalige Prüfung fünf Sekunden nach CONNECT:

```mirc
/.timerCheckForExistingBattle 1 5 /control.battlecheck
```

Bereitgestellte Codevorlage (Befehle und Bedingungen unverändert; erläuternde Kommentare separat dokumentiert):

```mirc
alias control.battlecheck {
  if (%battleis = on) {
    if ($readini($txtfile(battle2.txt), BattleInfo, Monsters) = $null) { $clear_battle }
    else { $next }
  }
  if (%battleis = off) { $clear_battle }
}
```

Bei aktivem Kampf ohne Monster erfolgt clear_battle, andernfalls next; bei inaktivem Kampf erfolgt ebenfalls clear_battle. next koordiniert Runden und ruft spezialisierte Helfer auf, führt keine eigene Schadensberechnung durch. Offener Abgleich: battle2.txt gegenüber bereits geplanter battle.dat; Fortsetzung nach unerwartetem Abbruch gegenüber bisheriger Systembereinigung; zwei separate if-Bedingungen bleiben unverändert, auch falls clear_battle den Status ändert.

Der Helfer recalc_totalbattles wird beim ON CONNECT mittels $recalc_totalbattles aufgerufen. Originale Codevorlage:

```mirc
recalc_totalbattles {
 var %total.battles 0

 var %total.wins $readini(battlestats.dat, battle, TotalWins)
 if (%total.wins = $null) { var %total.wins 0 }

 var %total.losses $readini(battlestats.dat, battle, TotalLoss)
 if (%total.losses = $null) { var %total.losses 0 }

 var %total.draws $readini(battlestats.dat, battle, TotalDraws)
 if (%total.draws = $null) { var %total.draws 0 }

 inc %total.battles %total.wins
 inc %total.battles %total.losses
 inc %total.draws %total.draws

 writeini battlestats.dat battle TotalBattles %total.battles

 var %total.npcwins $readini(battlestats.dat, AIbattles, npc) 
 var %total.monwins $readini(battlestats.dat, AIBattles, monster)
 if (%total.npcwins = $null) { var %total.npcwins 0 }
 if (%total.monwins = $null) { var %total.monwins 0 }
 var %total.aibattles $calc(%total.npcwins + %total.monwins)
 writeini battlestats.dat AIBattles totalBattles %total.aibattles 

 if (%total.battles = 0) { var %total.battles 1 }
 var %number.of.gamedays $round($calc(%total.battles / 8),0)
 writeini battlestats.dat battle GameDays %number.of.gamedays
}
```

battlestats.dat verwaltet globale Kampfstatistiken und KI-Kampfstatistiken. Spieltage werden aus der Kampfanzahl geteilt durch acht und gerundet berechnet. Auffälligkeit: inc %total.draws %total.draws verdoppelt die lokale Unentschiedenanzahl statt sie zu TotalBattles zu addieren; Änderung nur nach ausdrücklicher Genehmigung. Keine Datei battlestats.dat angelegt, keine Implementierung oder Laufzeitprüfung.

## Festlegungen zu battlestats.dat
Der Nutzer hat eine Änderung an recalc_totalbattles ausdrücklich abgelehnt; das ursprüngliche Snippet bleibt vollständig unverändert, einschließlich `inc %total.draws %total.draws`. battlestats.dat dient globalen Kampfstatistiken und speichert zusätzlich das aktuelle Kopfgeldmonster und die Kopfgeldbelohnung. Vorgeschlagene Struktur für das Kopfgeld: `[Bounty]` mit `Monster=` und `Reward=`; genaue Schlüsselbezeichnungen und Belohnungsformat sind noch abzustimmen. Weitere Daten werden erst bei konkretem Bedarf ergänzt. Keine Datendatei erstellt und kein Script implementiert.

## Währung der Kopfgeldbelohnung
Bestätigt: Kopfgeldbelohnungen werden ausschließlich in RedOrbs vergeben. Vorgeschlagen ist ein ganzzahliger Betrag unter `[Bounty] Reward`, mit `0` als Ausgangswert und leerem `Monster` bei fehlendem Kopfgeld. Die endgültige Dateistruktur ist noch zu bestätigen. Keine Datendatei erstellt und kein Script verändert.

## Verbindliche Anfangsstruktur der battlestats.dat
Die vom Nutzer genehmigte Datei `battlestats.dat` wurde im Hauptverzeichnis mit folgender Struktur angelegt:

```ini
[battle]
TotalWins=0
TotalLoss=0
TotalDraws=0
TotalBattles=0
GameDays=0

[AIBattles]
npc=0
monster=0
totalBattles=0

[Bounty]
Monster=
Reward=0
```

10 Schlüssel in 3 Sections. Reward bezeichnet ausschließlich RedOrbs. Weitere Einträge erst bei konkretem Bedarf. Der Helfer recalc_totalbattles bleibt unverändert. Keine MSL-Implementierung oder Laufzeitprüfung.

## ON JOIN: Begrüßung neuer Besucher
Bestätigt: Nur Nutzer ohne vorhandene Charakterdatei erhalten beim Kanalbeitritt eine freundliche Begrüßung mit kurzer Anweisung zur Registrierung über `!neuer charakter`. Bereits registrierte Spieler erhalten diese Registrierungsmeldung nicht; für sie gilt die bisher vorgesehene Ausgabe von Charaktername, optionalem CustomTitle und Charakterbeschreibung. Der Nachrichtentext wird später zentral in translation.dat verwaltet und über display.message ausgegeben. Genaue Formulierung, Behandlung archivierter Charaktere und weitere JOIN-Prüfungen werden später abgestimmt. Das ursprüngliche JOIN-Snippet bleibt unverändert. Keine Scriptimplementierung.

## ON JOIN: Korrigierte administrative Modusvergabe
Der Nutzer hat die ursprüngliche separate Voice-Vergabe beim JOIN ausdrücklich korrigiert. Verbindliche neue Codevorgabe, unverändert:

```mirc
if ($istok(%bot.admin,$nick,46) = $true) {  .auser 50 $nick | mode %battlechan +oa $nick }
```

Die separate Anweisung `mode %battlechan +v $nick` entfällt beim JOIN. Normale Spieler erhalten Voice weiterhin erst nach erfolgreicher Anmeldung. Die neue Vorgabe ersetzt die entsprechenden Anweisungen im historischen JOIN-Snippet. Offene Abgleiche: sichere Identitätsprüfung und erforderliche Kanalmodusparameter bzw. Berechtigungen des Bots. Keine eigenmächtige Korrektur der neuen Vorgabe. Keine Scriptimplementierung oder Laufzeitprüfung.

## Verbindliche Administratorvariable
Bestätigt: `%bot.admin` ist die einheitliche globale Variable für die Administratorenliste. Sie wird beim ON START aus `[system] BotAdmin` mittels `set %bot.admin $readini(system.dat, system, BotAdmin)` geladen. ON JOIN nutzt dieselbe Variable in `$istok(%bot.admin,$nick,46)`. Mehrere Nicknames werden durch Punkt (Tokenwert 46) getrennt. Frühere Bezeichnungen `%bot.owner`, `%bot.owners` und `%bot.admins` in historischen Snippets sind nicht maßgeblich. Die ausdrücklich genehmigte Anpassung der aktuellen JOIN-Codevorgabe betrifft ausschließlich die Variablenbezeichnung; alle übrigen Befehle bleiben unverändert. Keine Scriptimplementierung oder Laufzeitprüfung.

## ON JOIN: Charakterpflicht für Administratoren
Bestätigt: Die Administratorprüfung bleibt innerhalb der Abfrage einer vorhandenen Charakterdatei. Ein in `%bot.admin` eingetragener Administrator muss einen eigenen Spielcharakter besitzen, bevor beim JOIN Level 50 und die vorgesehenen Kanalmodi vergeben werden. Ohne Charakterdatei erfolgt keine administrative Berechtigungsvergabe beim JOIN. Die bestehende Codevorgabe bleibt unverändert. Sichere Identitätsprüfung und Behandlung einer unmittelbar zuvor erfolgten Charakterregistrierung bleiben offen. Keine Scriptimplementierung oder Laufzeitprüfung.

## ON JOIN: Archivierte Charaktere
Bestätigt: Beim Kanalbeitritt wird zunächst auf einen aktiven Spielercharakter geprüft. Fehlt dieser, wird das Zapped-Verzeichnis nach einem archivierten Charakter des Nutzers durchsucht. Bei einem Treffer erhält der Nutzer statt der Registrierungsmeldung einen Hinweis auf die Archivierung und die Wiederherstellung durch einen Administrator. Ohne aktiven oder archivierten Charakter erfolgt die normale Besucherbegrüßung mit !neuer charakter. Die Archivprüfung ist rein lesend; keine automatische Wiederherstellung oder Änderung archivierter Dateien. Die Zuordnung soll anhand des gespeicherten ursprünglichen Charakternamens erfolgen, nicht durch blindes Abschneiden des zufälligen Dateinamensuffixes. Nachrichtentexte später in translation.dat, Ausgabe über display.message. Keine Änderung der Nutzersnippets, keine Scriptimplementierung oder Laufzeitprüfung.

## ON JOIN: Eigener Kanalbeitritt
Bestätigt: Kolosseum ignoriert seinen eigenen Kanalbeitritt vollständig. Keine Begrüßungs- oder Registrierungsmeldung. Vorgesehene Prüfung unmittelbar zu Beginn des JOIN-Events, vor der Benutzerlistenverwaltung: `if ($nick = $me) { return }`. Bestehende Nutzersnippets bleiben unverändert; keine Scriptimplementierung oder Laufzeitprüfung.

## ON JOIN: Keine Meldungen für registrierte Spieler
Verbindliche Korrektur der bisherigen JOIN-Planung: Registrierte Spieler erhalten beim Kanalbeitritt weder eine Begrüßung noch eine Charakterbeschreibung noch eine private Anmeldeerinnerung. Auch administrative Berechtigungsprüfungen benötigen keine Begrüßungsmeldung. Die bisherigen Regelungen für neue Besucher, archivierte Charaktere und den eigenen Bot bleiben bestehen. Diese Festlegung ersetzt frühere Vorschläge zur Ausgabe von Charaktername, CustomTitle und Charakterbeschreibung beim JOIN. Die Charakterbeschreibung beim Kampfbeitritt ist davon nicht betroffen. Die konkrete Anpassung des historischen JOIN-Snippets erfolgt bei der Implementierung; keine eigenmächtige Codeänderung oder Laufzeitprüfung.

## Abschluss ON JOIN und ON PART
Die Planung des ON JOIN ist vom Nutzer abgeschlossen. Für ON PART gilt ausschließlich folgende unveränderte Codevorgabe:

```mirc
on 1:PART:%battlechan:.auser 1 $nick | .flush 1
```

Keine zusätzlichen Aktionen oder Meldungen im PART-Event. Behandlung eines Spielers, der während eines laufenden Kampfes den Kanal verlässt, bleibt für die spätere Kampfsystemplanung offen. Keine Scriptimplementierung oder Laufzeitprüfung.

## Abschluss ON QUIT
Bestätigt: Das ON QUIT-Event enthält ausschließlich die unveränderte Anweisung `.auser 1 $nick | .flush 1`. Keine weiteren Aktionen oder Verabschiedungsmeldungen. Die Bereinigung bei einem Verbindungsabbruch des Bots wird getrennt im ON DISCONNECT behandelt. Diese Festlegung präzisiert frühere allgemeine Aussagen zur Systembereinigung beim Quit. Keine Scriptimplementierung oder Laufzeitprüfung.

## Abschluss ON DISCONNECT und weitere Events
Der Nutzer hat keine weiteren Aufgaben für ON DISCONNECT vorgesehen; die konzeptionelle Planung ist abgeschlossen.

### ON DNS (Entwicklungsreserve)
Unveränderte Nutzervorlage:

```mirc
on *:DNS: { 
  if ($isfile($char($nick)) = $true) { 
    var %lastip.address $iaddress
    if (%lastip.address != $null) { writeini $char($nick) info lastIP $iaddress }
  }
  set %ip.address. [ $+ [ $nick ] ] $iaddress
}
```

Der konkrete Verwendungszweck ist laut Nutzer noch offen. Vor einer Einbindung muss die Aktualisierung von LastIP mit der bisherigen Regel (erst nach erfolgreichem Login) abgeglichen werden. DNS-Auflösung ist kein zuverlässiger Identitätsnachweis. Vorgeschlagen ist die vorläufige Behandlung als Entwicklungsreserve.

### ON NICK
Unveränderte Nutzervorlage:

```mirc
on 3:NICK: { .auser 1 $nick | mode %battlechan -v $newnick | .flush 1 }
```

Vorgesehen zur Behandlung von Nicknamewechseln angemeldeter Spieler. Verhalten bei Administratoren mit Level 50 und tatsächliche Event-Level-Semantik sowie Benutzerlistenbereinigung vor Implementierung abklären. Keine eigenmächtige Codeänderung, keine Scriptimplementierung oder Laufzeitprüfung.

## ON NICK: Administrator-Ausnahme
Bestätigt: Ein bisheriger Administrator darf Level 50 beim Nicknamewechsel behalten, sofern der neue Nickname sowohl in der Administratorliste als auch als Spielercharakter registriert ist. Andernfalls verliert er Level 50. Maßgeblich ist `$newnick`; die verbindliche Administratorvariable bleibt `%bot.admin`, geladen aus `[system] BotAdmin` in system.dat (Tokenwert 46). Vorgesehene Prüfungen: `$istok(%bot.admin,$newnick,46)` und `$isfile($char($newnick))`. Die genaue Übertragung der Berechtigung, Kanalmodi und sichere Identitätsprüfung werden später abgestimmt. Das bisherige ON-NICK-Snippet bleibt unverändert. Keine Scriptimplementierung oder Laufzeitprüfung.

## Abschluss ON EXIT
Verbindliche unveränderte Nutzervorgabe:

```mirc
on 1:EXIT: { .auser 1 $nick | .flush 1 | .flush 3 | .flush 50 | .flush 100 }
```

Keine zusätzliche Systembereinigung im ON EXIT. Der Nutzer verweist auf die Initialisierung durch system_defaults_check beim START und die vorgesehenen Prüfungen und Timer beim CONNECT. Die frühere Empfehlung, system_cleanup zusätzlich beim EXIT aufzurufen, ist verworfen. Die genaue Bedeutung von Level 100 und die Event-spezifische Verfügbarkeit von $nick bleiben für die spätere Besprechung offen; keine eigenmächtige Codeänderung. Keine Scriptimplementierung oder Laufzeitprüfung.

## Interne Entwicklungsverwaltung (Level 100)
Bestätigt: Die vom Nutzer selbst entwickelte IRC-To-do-Verwaltung wird wieder in Kolosseum aufgenommen, unabhängig von GitHub Issues. Level 100 dient ausschließlich dieser internen Verwaltung. Das vorhandene Nutzersnippet bleibt Grundlage und darf nicht eigenmächtig verändert werden. Befehle: !RPGtodo, add, del (Bestätigung innerhalb von 5 Sekunden), fertig, fixed, list sowie list fixed, list fertig und list neu. Dateien: kolosseum-todo.txt und todo-befehle.txt. Die vier Helfer sortlist, todo-fix, todo-fertig und todo-neu wurden vom Nutzer bereitgestellt. Eigenständiges optionales Modul todo.mrc im Hauptverzeichnis und beide Textdateien unter txts sind bestätigt. Berechtigungsvergabe für Level 100 und Anpassung an zentrale Nachrichtenverwaltung später abstimmen. Keine Scriptimplementierung oder Änderung der Nutzervorlage.

## Vollständige To-do-Filterhelfer
Die bereitgestellten Helfer todo-fix, todo-fertig und todo-neu durchsuchen die Listendatei mit einer while-Schleife und geben Einträge mit der jeweiligen IRC-formatierten Statuskennzeichnung sowie deren Anzahl aus. Originalcode bleibt unverändert als Vorlage. todo.mrc wird später in der tokenbasierten Modulprüfung als optionales Modul berücksichtigt. Pfadanpassung von kolosseum-todo.txt an txts sowie etwaige Sicherheits- und Nachrichtenanpassungen nur nach ausdrücklicher Genehmigung. Keine Scripte oder Textdateien angelegt, keine Laufzeitprüfung.

## Vergabe von Zugriffslevel 100
Option A bestätigt: Level 100 für die interne To-do-Verwaltung wird ausschließlich manuell durch den Betreiber über die mIRC-Benutzerliste vergeben. Keine automatische Vergabe an Bot-Administratoren, keine separate Entwicklerliste in system.dat und keine neuen Konfigurationsschlüssel. Die vorhandene EXIT-Codevorgabe mit `.flush 100` bleibt unverändert. Die Auswirkungen der hierarchischen mIRC-Event-Level auf andere Befehle sind bei der Implementierung zu prüfen. Keine Scriptimplementierung oder Laufzeitprüfung.

## Administrative Systembefehle: Autobattle
Bestätigt: `!autobattle on`, `!autobattle off` und `!autobattle status` in `control.mrc`, Zugriffslevel 50. On und off aktivieren bzw. deaktivieren das automatische Kampfsystem dauerhaft über `[system] AutomatedBattleSystem` in system.dat; status zeigt die aktuelle Einstellung. Kein neuer Konfigurationsschlüssel erforderlich. Das konkrete Verhalten bereits laufender Ankündigungstimer, offener Anmeldephasen und aktiver Kämpfe beim Umschalten wird noch abgestimmt. Nachrichtentexte werden gemäß Projektarchitektur extern verwaltet. Keine Scriptimplementierung oder Laufzeitprüfung.

## Korrektur der Autobattle-Befehlsstruktur: Toggle
Bestätigt: `!autobattle` schaltet die vorhandene Einstellung um; `!autobattle status` zeigt sie unverändert an. Die früher vorgesehenen separaten on/off-Argumente entfallen. Modul control.mrc, Level 50. Unveränderte Nutzervorlage für den Umschaltabschnitt (einschließlich abschließender Klammer des umgebenden Blocks):

```mirc
 if ($readini(system.dat, system, automatedbattlesystem) = off) { 
   writeini system.dat system automatedbattlesystem on
   $display.message($readini(translation.dat, system, AutomatedBattleOn), global)
   if (%battleis = off) { $clear_battle }
 }
 else {
   writeini system.dat system automatedbattlesystem off
   $display.message($readini(translation.dat, system, AutomatedBattleOff), global)
 }
 }
```

Übersetzungsschlüssel unter [system]: AutomatedBattleOn und AutomatedBattleOff. Konkrete Texte und Statusmeldung noch festzulegen. Beim Ausschalten enthält das Snippet keine Timerabschaltung; Verhalten bereits gestarteter Ankündigungstimer bleibt zu klären. Keine eigenmächtige Codeänderung, keine Scriptimplementierung oder Laufzeitprüfung.

## Abschluss Autobattle-Befehlsplanung
Bestätigt: Die separate Statusabfrage `!autobattle status` entfällt ebenso wie die früher vorgeschlagenen on/off-Argumente. Ausschließlich `!autobattle` (Level 50, control.mrc) bleibt als Umschaltbefehl bestehen. Das Nutzersnippet bleibt unverändert. Beim Ausschalten erfolgt keine zusätzliche Timerabschaltung im Befehl; clear_battle berücksichtigt die Einstellung beim nächsten Bereinigungszyklus und startet bei deaktiviertem System keinen neuen Ankündigungstimer. Ein bereits laufender Ankündigungstimer wird durch den Umschaltbefehl selbst nicht beendet. Eine allgemeine Statusübersicht könnte später den Autobattle-Status anzeigen; noch nicht beschlossen. Keine Scriptimplementierung oder Laufzeitprüfung.

## Administrativer Systemstatus
Bestätigt: `!botstatus` in control.mrc, Zugriffslevel 50, Ausgabe ausschließlich privat über die zentrale Nachrichtenvermittlung. Vorgesehener Helfer `$system.status` in systemaliasses.als. Dynamische Übersicht über Botversion, SystemDat-Version, Betriebszeit, Anzahl registrierter aktiver Spielercharaktere und angemeldeter Spieler, AutomatedBattleSystem, %battleis, %battleisopen, verbleibende Zeit bis zur nächsten Kampfankündigung (falls Timer vorhanden) und Betriebsbereitschaft. Keine Änderung von Einstellungen durch die Abfrage. Keine Zugangsdaten ausgeben. Die konkrete Ermittlung der Werte, Darstellung und Übersetzungsschlüssel werden bei der Implementierung festgelegt. Kein neuer Konfigurationsschlüssel erforderlich. Keine Scriptimplementierung oder Laufzeitprüfung.

## Administrative Konfigurationsverwaltung
Bestätigt: `!system list`, `!system get <Schlüssel>` und `!system set <Schlüssel> <Wert>` in control.mrc mit Zugriffslevel 50. Nur ausdrücklich freigegebene Schlüssel sind zugänglich. Vorgesehene erste Freigabeliste: TimeBetweenBattles=120, TimeToEnter=120, MaxCharacters=2, EnableDNSCheck=true, EnableAutoZap=true, AutoZapDays=180. Zeitwerte in Sekunden bzw. AutoZapDays in Tagen; positive Ganzzahlen und true/false als vorgeschlagene Validierung. Die konkreten Grenzwerte und Freigabe weiterer Schlüssel bleiben offen. Änderungen nach Prüfung dauerhaft mittels writeini in system.dat speichern; Rückmeldungen über translation.dat und display.message. Keine Kennwörter, Versionsnummern oder geschützten Pfade über diesen Befehl ändern. AutomatedBattleSystem wird weiterhin über !autobattle umgeschaltet. AutoZap archiviert Charaktere, keine endgültige Löschung. Wirksamkeit bei bereits laufenden Timern und Ausgabeziel noch abzustimmen. Keine neuen Konfigurationsschlüssel, keine Scriptimplementierung oder Laufzeitprüfung.

## Wirksamkeit administrativer Konfigurationsänderungen
Bestätigt: TimeBetweenBattles gilt beim nächsten Start des Ankündigungstimers, TimeToEnter bei der nächsten Anmeldephase, MaxCharacters bei der nächsten Charakterregistrierung, EnableDNSCheck bei der nächsten DNS-Prüfung sowie EnableAutoZap und AutoZapDays bei der nächsten Inaktivitätsprüfung. Bereits laufende Timer werden nicht durch !system set verändert; bestehende Charaktere bleiben durch die Einstellungsänderung selbst unangetastet. clear_battle koordiniert weiterhin die reguläre Bereinigung, beendet über clear_timers die bisherigen Kampftimer und veranlasst über system.start.newbattle den nächsten Ankündigungszyklus mit den aktuellen Konfigurationswerten. Keine zusätzliche Timerverwaltung im Konfigurationsbefehl. Keine Scriptimplementierung oder Laufzeitprüfung.

## Ausgabe von !system
Bestätigt: Ausgaben von !system erfolgen ausschließlich privat an den jeweiligen Administrator. Bei !system list werden keine internen Schlüsselnamen angezeigt, sondern verständliche Beschreibungen der jeweiligen Einstellungen mit ihren aktuellen Werten und gegebenenfalls Einheiten. Die internen Schlüssel bleiben für !system get und !system set maßgeblich. Beschreibungstexte werden gemäß Projektarchitektur in translation.dat verwaltet; konkrete Übersetzungsschlüssel und Darstellung folgen bei der Implementierung. Eine separate Befehlsreferenz mit den zulässigen Schlüsseln ist ein möglicher späterer Hilfetext, nicht Bestandteil der Listenausgabe. Keine Scriptimplementierung oder Konfigurationsänderung.

## Verbindliche Befehlshilfe
Bestätigt: Sämtliche Befehlserklärungen werden als separate Hilfedateien unter `help-files/` geführt und später durch `help.mrc` aufgerufen. `!system list` zeigt verständliche Beschreibungen und aktuelle Werte; `!help system` erklärt die Bedienung und zulässigen Schlüssel. Vorgesehene Dateien nach bestehender Namenskonvention: `!system.help`, `!autobattle.help`, `!botstatus.help`. Der Nutzer hat bereits einen eigenen Entwurf für den Help-Befehl vorbereitet; dessen genaue Verarbeitung wird bei der späteren Besprechung von help.mrc festgelegt. Alle übrigen bisherigen Vereinbarungen bleiben unverändert. Keine Hilfedateien oder Scripts angelegt.

## Administrativer Modul-Reload
Bestätigt: `!reload <Dateiname>` wird als zusätzliche Komfortfunktion in control.mrc vorgesehen, Zugriffslevel 50. Nur bekannte Kolosseum-Module anhand der vorhandenen Tokenlisten zulassen, Dateiexistenz prüfen, während eines aktiven Kampfes kein Neuladen. control.mrc und systemaliasses.als werden zunächst ausgenommen. Private Erfolgs- oder Fehlermeldungen über die zentrale Nachrichtenvermittlung und gegebenenfalls error.log. Hilfedatei unter help-files gemäß bestehender Konvention. Behandlung einer offenen Beitrittsphase und genaue Ladeoperation bei der Implementierung klären. Keine neuen Systemschlüssel, keine Scriptimplementierung oder Laufzeitprüfung.

## Beenden des Bots
Bestätigt: Die vorgeschlagenen Befehle !disconnect und !shutdown werden nicht umgesetzt. Das Trennen der IRC-Verbindung und das Beenden von mIRC bleiben dem Betreiber überlassen, analog zum Verbindungsaufbau. Bestehende Event- und Bereinigungsvorgaben bleiben unverändert. Keine Scriptimplementierung oder Konfigurationsänderung.

## Administrativer Kampfabschluss und endbat
Nutzervorgabe: `!end bat` anstelle des vorgeschlagenen `!stop bat`. Der Befehl leert `%player.list` und ruft `$endbat($3)` auf. Vorgesehenes administratives Zugriffslevel 50. Der Helfer dient dem allgemeinen Kampfabschluss. Verbindliche Reihenfolge:

1. Siegesserie mittels `$return_winningstreak` über `set` in einer globalen Variable sichern.
2. `$clear_timers` aufrufen.
3. Wenn `%battleis` auf off steht, `halt` ausführen.
4. Anzeigen, dass der Kampf vorbei ist.
5. Ergebnis anhand `$1` verarbeiten: victory -> `$battle.end.victory`; defeat oder failure -> `$battle.end.failure`; draw -> `$battle.end.draw`.
6. Spätere Shenron-Integration prüfen und bei Bedarf über `$db.shenronwish.turncheck` deaktivieren.
7. Bei 1-gegen-1-KI-Duell Auszahlungen vornehmen (spätere Funktion).
8. Monstern Einfluss gewähren über `$battle.reward.influence(monsterforces)` (spätere Funktion).
9. Existierenden eigenen zufälligen Dungeon prüfen und bei positivem Ergebnis entfernen.
10. Temporäre Variablen mittels unset löschen, `%battleis` auf off setzen und `$clear_battle` aufrufen.

Die genaue Schreibweise der Siegesserienvariable, Behandlung eines fehlenden oder unbekannten Ergebnisparameters bei !end bat, Ausgabe und konkrete Implementierung der späteren Spielsysteme bleiben abzustimmen. Die Reihenfolge wird nicht eigenmächtig verändert. Keine Scriptimplementierung oder Laufzeitprüfung.

## Verbindlicher Ablauf für zukünftige Versionsupdates (08.12.2026)
Die folgenden Regeln sind die aktuell bestätigte Vorgehensweise und präzisieren die ursprünglichen Planungsnotizen in den vorherigen Abschnitten.

### Getrennte Versionsstände
- `version.ver` ist die zentrale Quelle für beide aktuellen Versionsnummern:
  - `[versions] Bot`: Version des Kolosseum-Programms.
  - `[versions] systemdat`: Version der Systemkonfiguration.
- `system.dat` enthält unter `[version] SystemDatVersion` die Version der Konfigurationsstruktur, die in dieser Installation bereits eingerichtet wurde.
- `system.dat.default` enthält unter `[version] SystemDatVersion` denselben aktuellen Wert wie `[versions] systemdat` in `version.ver`. So erhalten Neuinstallationen unmittelbar den aktuellen Stand.

### Wann werden Versionsnummern erhöht?
- Neue Funktionen, Codeänderungen und Fehlerkorrekturen werden durch eine Erhöhung der Programmversion bei der entsprechenden Veröffentlichung kenntlich gemacht.
- Die Systemdat-Version bleibt bei reinen Codeänderungen unverändert.
- Die Systemdat-Version wird nur erhöht, wenn sich die Konfigurationsstruktur oder die vorgesehenen Konfigurationseinträge ändern. Das betrifft insbesondere neue, geänderte oder zu entfernende Schlüssel.

### Vorgehen bei einer Änderung an system.dat
1. Die Systemdat-Version in `version.ver` erhöhen.
2. `system.dat.default` um die neue bzw. geänderte Standardkonfiguration ergänzen und dessen `SystemDatVersion` auf denselben Wert setzen.
3. Die Migrationsroutine in `systemaliasses.als` anpassen, damit bestehende Installationen aktualisiert werden.
4. Bei der Migration fehlende Einträge mit Standardwerten ergänzen. Bereits vorhandene individuelle Einstellungen bleiben erhalten und werden nicht pauschal überschrieben.
5. Nach erfolgreicher Migration die installierte Version in `system.dat` unter `[version] SystemDatVersion` auf den aktuellen Wert setzen.
6. Die Aktualisierung mit einer älteren vorhandenen `system.dat` testen.

### Verhalten beim Start
`system_defaults_check` vergleicht die installierte `SystemDatVersion` mit dem Wert aus `$system.dat.version`, der aus `version.ver` gelesen wird. Nur bei einer Abweichung wird die Migrationsroutine ausgeführt. Stimmen die Versionen überein, ist keine Migration notwendig. Kann die zentrale Systemdat-Version nicht gelesen werden und liefert der Versionshelfer den Fehlerwert `0`, wird die Migration abgebrochen.

**Grundregel:** Die Programmversion beschreibt den Entwicklungsstand des Bots. Die Systemdat-Version beschreibt ausschließlich den Aufbau der Konfiguration. Beide Versionsstände werden unabhängig voneinander gepflegt.

## Verbindliches Sicherheitskonzept: separates Administrator-Login (09.12.2026)
Diese Festlegung hat Vorrang vor früheren ON-JOIN- und ON-NICK-Notizen zur automatischen Administratorberechtigung.

Die Administratorliste `%bot.admin` bleibt erhalten, wird aber ausschließlich als Zulassungsliste verwendet. Ein Nickname auf dieser Liste erhält weder beim Betreten des Kanals noch durch einen Nicknamewechsel automatisch Level 50.

Administrative Rechte werden erst nach erfolgreichem separatem Administrator-Login vergeben. Dafür müssen gleichzeitig gelten:
1. Der aktuelle IRC-Nickname steht in `%bot.admin`.
2. Für diesen Nickname ist ein Administratorkonto eingerichtet und zugeordnet.
3. Das zugehörige Kennwort wird korrekt geprüft.

Nach erfolgreichem Login erhält das Konto vorläufig Level 50. Level 100 bleibt der bestehenden internen To-do-Verwaltung vorbehalten und wird weiterhin ausschließlich manuell vergeben. Ein Nickname ohne passende Zulassung und ohne Administratorkonto kann sich nicht selbst registrieren oder Administratorrechte erlangen.

Die Anmeldung gilt nur für die aktuelle IRC-Verbindung. Bei Disconnect, Verbindungsabbruch, Bot-Neustart oder Nicknamewechsel wird die aktive Administratorberechtigung aufgehoben. Nach einem Nickwechsel ist eine erneute Anmeldung erforderlich; sie ist nur möglich, wenn der neue Nickname ebenfalls in `%bot.admin` steht und dem Administratorkonto zugeordnet ist. `ON JOIN` darf keine Administratorrechte mehr vergeben. NickServ bleibt ein optionaler zusätzlicher Schutz und ersetzt diese Prüfung nicht.

Administratorkennwörter werden nicht im Klartext gespeichert. Vorgesehen sind gesalzene Kennworthashes in einem persistenten Speicher außerhalb des GitHub-Repositories. Eine Laufzeit-Hash-Tabelle kann die Daten aus diesem lokalen Speicher laden, ist aber nicht der dauerhafte Speicher. Das konkrete Hashverfahren, Kontenverwaltung, Kennwortänderung, Schutz vor Login-Raten und die genaue Speichertechnik sind noch offen und werden vor der Implementierung festgelegt. Zugangsdaten und Kennworthashes dürfen nicht in Logs oder im öffentlichen Quellcode erscheinen.

Diese Vorgabe ersetzt insbesondere die früheren ON-NICK-Notizen zur automatischen Erteilung oder Beibehaltung von Level 50 anhand der Administratorliste. Das neue Login-System ist beschlossen, aber noch nicht implementiert oder getestet.

