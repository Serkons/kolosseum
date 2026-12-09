# Verbindliche Projektentscheidungen

## 28.11.2026 – Projektgründung
- Projektname: Kolosseum.
- Öffentliches GitHub-Repository mit MIT-Lizenz.
- IRC und mIRC Scripting Language (MSL); Discord zunächst ausgeschlossen.
- Ausschließlich PvE; kein PvP.
- Rundenbasierter Kampf mit grundsätzlich einer Aktion pro Teilnehmer und Runde.
- Spieleraktionen ausschließlich manuell; Monsteraktionen automatisch.
- Erster Prototyp ausschließlich 1 gegen 1, ohne Registrierung oder Komfortfunktionen.
- Schrittweise Entwicklung und praktische Tests vor Erweiterungen.
- Dokumentation und Quellcodekommentare auf Deutsch.

## 28.11.2026 – Architekturregeln
- Getrennte MRC-Module mit jeweils klar abgegrenzter Verantwortung; keine monolithische Skriptdatei.
- IRC-Kommunikation, Kampflogik und Datenzugriff getrennt halten.
- Keine fest eingebauten spielerseitigen Ausgabetexte im Quellcode. Textphrasen werden aus einer gesonderten `translation.dat` gelesen.
- Waffen, Ausrüstung, Fähigkeiten und Skills erhalten später externe Datenbestände statt fest eingebauter Definitionen.
- Für dateibasierten Zugriff sind insbesondere `$read`, `$readini`, `/write` und `/writeini` vorgesehen.
- Endgültige Modulnamen, Dateipfade und Datenformate werden gemeinsam festgelegt; die bisherige Struktur ist ein Vorschlag.

## 08.12.2026 – Verbindliche Versions- und Updateverwaltung
- Kolosseum verwendet zwei voneinander unabhängige Versionsstände: die Programmversion und die Version der Systemkonfiguration.
- Die zentrale Datei `version.ver` ist die maßgebliche Quelle. `[versions] Bot` enthält die aktuelle Programmversion und `[versions] systemdat` die aktuelle Version des Aufbaus von `system.dat`.
- Die installierte Konfigurationsversion wird in der jeweiligen `system.dat` unter `[version] SystemDatVersion` gespeichert. Der Wert in `system.dat.default` muss bei neuen Installationen der aktuellen `systemdat`-Version aus `version.ver` entsprechen.
- Änderungen am Programmcode, neue Funktionen und Fehlerkorrekturen werden über die Programmversion kenntlich gemacht. Sie erfordern für sich allein keine Erhöhung der Systemdat-Version.
- Die Systemdat-Version wird ausschließlich erhöht, wenn sich die Struktur oder der vorgesehene Inhalt der Konfiguration ändert, beispielsweise durch neue, geänderte oder zu entfernende Konfigurationseinträge.
- Bei jeder Erhöhung der Systemdat-Version wird die Migrationsroutine in `systemaliasses.als` passend erweitert. Sie ergänzt fehlende Einträge mit Standardwerten und erhält bereits vorhandene individuelle Einstellungen. Bestehende Werte werden nicht pauschal durch Vorlagenwerte überschrieben.
- Nach erfolgreicher Migration wird `[version] SystemDatVersion` in der installierten `system.dat` auf die aktuelle Version aus `version.ver` gesetzt. Ist die installierte Version bereits aktuell, ist keine Konfigurationsmigration erforderlich.
- Für neue Installationen müssen `version.ver` und `system.dat.default` zueinander passen. Die Versionsnummern werden nicht unabhängig voneinander an mehreren Stellen gepflegt.
- Vor jeder Veröffentlichung wird geprüft, ob eine Codeänderung nur die Programmversion oder zusätzlich die Systemdat-Version betrifft. Änderungen an der Konfigurationsstruktur werden mit einer Migration für bestehende Installationen getestet.

## 09.12.2026 – Separates Administrator-Login als Sicherheitsvoraussetzung
Die bisherige automatische Vergabe administrativer Zugriffsrechte allein anhand eines Nicknames aus `%bot.admin` wird verworfen. Ein IRC-Nickname ist kein ausreichender Identitätsnachweis: Ein fremder Nutzer könnte bei abwesendem Administrator dessen nicht geschützten Nickname übernehmen und durch einen Kanalbeitritt sonst unberechtigt Administratorrechte erhalten.

Verbindliche neue Architekturentscheidung:
- `%bot.admin` bleibt als Zulassungsliste bestehen. Ein Nickname auf dieser Liste ist eine notwendige, aber ausdrücklich keine hinreichende Voraussetzung für administrative Rechte.
- Administratorrechte werden ausschließlich nach einem erfolgreichen separaten Administrator-Login vergeben.
- Für den Login müssen alle Prüfungen erfolgreich sein: aktueller Nickname steht in `%bot.admin`, ein dazugehöriges Administratorkonto ist vorhanden und das zugehörige Kennwort wird korrekt nachgewiesen.
- Ein Nutzer ohne passenden Eintrag in `%bot.admin` oder ohne angelegtes Administratorkonto kann sich nicht als Administrator anmelden. Ein Nickname allein darf kein Administratorkonto erzeugen oder ersetzen.
- Nach erfolgreicher Anmeldung erhält der Administrator vorläufig Zugriffslevel 50. Level 100 bleibt der bestehenden, ausschließlich manuell vergebenen internen To-do-Verwaltung vorbehalten.
- Die Administratoranmeldung gilt nur für die aktuelle IRC-Verbindung. Bei Disconnect, Verbindungsabbruch, Bot-Neustart und Nicknamewechsel wird die aktive Administratorberechtigung zurückgesetzt. Nach einem Nicknamewechsel ist eine erneute Anmeldung erforderlich, sofern der neue Nickname ebenfalls in `%bot.admin` steht und dem Administratorkonto zugeordnet ist.
- Ein Kanalbeitritt allein (`ON JOIN`) darf keine Administratorrechte vergeben. Kanalereignisse können höchstens zur Erkennung bzw. Überwachung verwendet werden.
- Administrative Befehle müssen eine gültige aktive Administratorberechtigung voraussetzen. Die bloße Anwesenheit im Kanal oder ein Standardzugriffslevel von mIRC stellt keine Anmeldung dar.
- NickServ kann einen zusätzlichen Schutz für IRC-Nicknames bieten, ist aber keine Voraussetzung und ersetzt das Kolosseum-Administrator-Login nicht.

Sicherheits- und Speichergrundsätze:
- Administratorkennwörter dürfen niemals im Klartext in GitHub, im Quellcode, in öffentlichen Konfigurationsdateien oder in Logs gespeichert werden.
- Es werden nur geeignete, gesalzene Kennworthashes gespeichert. Das konkrete Hashverfahren und die technische Umsetzung werden vor der Implementierung festgelegt.
- Persistente Administrator-Kontodaten werden außerhalb des GitHub-Repositories auf dem Betreiber-System gespeichert. Eine zur Laufzeit verwendete Hash-Tabelle kann daraus im Arbeitsspeicher aufgebaut werden; sie ist nicht selbst der dauerhafte Speicher.
- Kontenerstellung, Zuordnung zur Administratorliste, Kennwortänderung, Fehlversuche und Schutz gegen wiederholtes Raten werden vor der Implementierung gesondert spezifiziert.

Diese Entscheidung ersetzt alle früheren Planungen, nach denen `ON JOIN` oder ein Nicknamewechsel allein anhand von `%bot.admin` Level 50 vergeben bzw. erhalten sollte. Das bisherige automatische Administratorverfahren wird nicht implementiert. Das separate Administrator-Login ist zunächst eine Architekturentscheidung; es ist noch nicht implementiert oder praktisch getestet.

