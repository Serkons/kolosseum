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
