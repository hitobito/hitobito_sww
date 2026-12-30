# Hitobito SWW Changelog

## Unreleased

* Die bisherige "Adressinformation 1" wird neu als "c/o-Adresse" geführt. Für weitere Adressangaben gibt es neu das Feld "Adresszusatz", bestehende Werte ohne c/o-Angabe werden dorthin übernommen (hitobito_sww#292)
* Die Mitgliedernummer (`member_number`) ist neu ein eigenes, suchbares Datenbankfeld auf der Person, wird automatisch vergeben (hitobito_sww#256)
* Titel und Text bestehender Mahnungen können mit "Mahnungstexte aktualisieren" an die aktuellen Rechnungseinstellungen angepasst werden (hitobito_sww#428)

## Version 2.10

* Es gibt nun auf den Hauptgruppen eine Statistik über Anlässe und Teilnahmen (hitobito_sww#345)
* Hauptleitung und Leitung von Anlässen können neu auf die Register "Anmeldungen" und "Einladungen" zugreifen (hitobito_sww#384)
* Das Kurse und Qualifikationen Feature ist auf "Schweizer Wanderwege" und auf den Fachorganisationen aktiviert (hitobito_sww#387)
* Rollen mit Berechtigung `layer_and_below_full` (z.B. `Support`) erhalten vollen Zugriff auf Anlässe (Warteliste etc.) (hitobito_sww#383)

## Version 2.9

* Auf den Personentabellen und Rechnungstabellen kann nun die Spalte "Haushalts-ID" angezeigt sowie danach sortiert (hitobito_sww#324)
* Das "Mitarbeiter/innen" Tab auf dem Personenprofil wird nicht mehr angezeigt (hitobito_sww#337)
* Auf dem Personenprofil ist nun eine Funktion "Aufteilen" verfügbar, um Familienprofile in Einzelpersonen mit gemeinsamem Haushalt aufzuteilen (hitobito_sww#268)
* Anwender können ihren eigenen Namen und ihre Haupt-E-Mail-Adress nicht mehr selbständig ändern, um die Datenqualität zu verbessern (hitobito_sww#307)

## Version 2.8

* Deaktivierung des Features "Familienmitglieder", da der Fokus auf Haushalten liegt (hitobito_sww#295)
* Die Personenattribute "Benutzerdefininierte Anrede" und "Namenszusatz" werden nicht mehr angezeigt und können nicht mehr neu hinzugefügt werden. (hitobito_sww#308 und hitobito_sww#309)
* CSV Export von Aktivmitgliedern von Genève Rando für Droptours (hitobito_sww#317)
* Antworten und Zusätzlichen Angaben von Anmeldungen nach 12 Monaten löschen (hitobito_sww#320)

## Version 2.7

- In den Rechnungseinstellungen kann jetzt für das Logo unten links die Option "Logo auf allen Seiten anzeigen" aktiviert werden (hitobito_sww#279)
- In den Rechnungseinstellungen kann jetzt eine Kopfzeile konfiguriert werden (hitobito_sww#278)
- Benutzern im Benutzerkonten-Layer können jetzt die Rolle "Staging User" zugewiesen werden, womit das Passwort beim Staging-Sync nicht zurückgesetzt wird (hitobito_sww#284)

## Version 2.6

- Für geführte Wanderungen kann neu eine kompakte Teilnehmerliste zum Ausdrucken exportiert werden (hitobito_sww#243)

## Version 2.6

- Es kann neu pro Gruppe ein Mailabsendername für Anlass E-Mails gesetzt werden (hitobito_sww#195)
- Auf Rechnungen wird neu das Datum der Mahnung verwendet, sobald diese eine Mahnung hat (hitobito_sww#200)
- Die Mitgleidernummer wird neu auch beim Zusammenführen von Duplikaten übernommen (hitobito_sww#138)

## Version 2.4

- Personen mit Leiter Rolle in einem Gremium können den Reiter Anmeldungen auf Anlässen des Gremiums sehen (hitobito_sww#183)

## Version 2.1
- Cardo als Schriftart für alle PDFs (hitobito_sww#142)
- Rückzahlungen können erfasst werden (hitobito_sww#151)

## Version 1.31
- Bei der Selbstregistrierung kann neu auch das Land ausgefüllt werden (hitobito_sww#140)
- Rechnungslogo kann über dem Einzahlungsschein gerendert werden (#hitobito_sww#144)

## Version 1.28
- Umbennenen von Person Haupt-E-Mail zu E-Mail. Beim CSV Export wird die Spalte ebenfalls renamed! (hitobito_sww#126)

## Version 1.28
- Personen mit Support Rolle im Dachverband können sämtliche Abos in allen Gruppen sehen (hitobito_sww#94)
- Personen mit Support Rolle im Dachverband können sämtliche Rechnungen und Komponenten des Rechnungsmoduls in allen Ebenen verwalten (hitobito_sww#30)
- Drucken eines Mitgliederausweises mittels Rechnungslauf (hitobito_sww#63)
- Neu ist es möglich in den Gruppeneinstellungen die Position der Addresse und Mitgliederausweisen beim Brief- und Rechnungsdruck zu definieren (hitobito_sww#68)
- Im XLSX Export des Buchungsbeleg werden neu die Metadaten: Aktueller Layer, Datumsbereich von bis, Druckdatum & Benutzer als Kopfzeilen exportiert (hitobito_sww#81)

## Version 1.27
- Drucken eines Mitgliederausweises mittels Brief oder Rechnungsbrief (hitobito_sww#27)
