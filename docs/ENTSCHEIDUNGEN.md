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
