# Botinitialisierung

## Erstkonfiguration
Das bereitgestellte ON START-Snippet dient als Referenz für die spätere Neuentwicklung in `control.mrc`. Vorgesehen sind Startmeldung, Titelleiste, Prüfung der Systemdatei, interaktive Abfrage fehlender Einstellungen, System-Defaults-Helfer, Verzeichnisprüfung und Initialisierung. Die genaue Reihenfolge und Behandlung abgebrochener Eingaben bleiben abzustimmen. BotName und BotPass wurden als zusätzliche Konfigurationsschlüssel vorgeschlagen, aber noch nicht ergänzt. NickServ-Anmeldung über ON CONNECT ist ein Vorschlag. Das NickServ-Kennwort darf nicht in Startmeldungen ausgegeben oder veröffentlicht werden. Administrative Identität darf nicht allein anhand eines frei wählbaren Nicknames authentifiziert werden. Die unterstützte mIRC-Version wird später festgelegt.

## Lizenzintegrität
Bestätigt: Die Datei `key` im Hauptverzeichnis enthält einen kodierten Urheberrechtshinweis. Beim Start prüft der Helfer `license_check` in `systemaliasses.als` die Integrität mittels SHA-256. Fehlende oder beschädigte Dateien werden mit dem vorgesehenen Inhalt wiederhergestellt. Aufruf über `control.mrc`. Die offizielle MIT-Lizenzdatei bleibt unverändert erhalten. Die Integritätsprüfung ist kein Aktivierungsmechanismus oder Kopierschutz. Kodierung ist keine Verschlüsselung; die Prüfung verhindert keine absichtlichen Quellcodeänderungen. Der genaue kanonische Inhalt, das Kodierungsformat und die Berechnung der Prüfsumme werden bei der Implementierung festgelegt. Noch keine Script- oder Konfigurationsänderung.

## Verbindliche Handhabung von BotPass
Das ursprüngliche START-Snippet sieht bereits ein optionales NickServ-Kennwort vor. Bei fehlendem oder leerem BotPass wird das Kennwort interaktiv abgefragt. Bleibt die Eingabe leer, wird `none` gespeichert; beim nächsten Start erfolgt deshalb keine erneute Abfrage. Der Schreibfehler `%bosspass` ist zu `%botpass` zu korrigieren. Das Kennwort darf nicht in Klartext-Statusmeldungen ausgegeben werden. Die NickServ-Anmeldung erfolgt getrennt im ON CONNECT-Event, sofern das Kennwort weder `none` noch leer ist. Das GHOST-Beispiel ist exakt nach Nutzervorgabe zu übernehmen; die zuvor vorgeschlagene Änderung der Operatoren wurde ausdrücklich abgelehnt. GHOST, Nickname-Wechsel und identifytonickserv werden bei der späteren Besprechung von ON CONNECT konkretisiert. Keine Script- oder Konfigurationsänderung.

## Verbindliche Codevorgabe für ON CONNECT
Vom Nutzer bereitgestellte MSL-Snippets dürfen nicht eigenmächtig geändert werden. Änderungen erfordern seine ausdrückliche Erlaubnis. Auffälligkeiten dürfen separat angesprochen werden.

```mirc
; Gegebenenfalls einen Geist entfernen und Passwort senden
var %bot.pass $readini(system.dat, System, botpass)
if ($me != %bot.name) && (%bot.pass != none) || (%bot.pass != $null) { /.msg NickServ GHOST %bot.name %bot.pass | /.timerNick 1 3 nick %bot.name }
$identifytonickserv
```

Die Operatoren und Schreibweise sind unverändert zu übernehmen. Der Helfer `$identifytonickserv` ist später gemeinsam zu entwickeln. Die Codevorgabe wurde dokumentiert, aber noch nicht implementiert oder praktisch getestet.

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
