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
