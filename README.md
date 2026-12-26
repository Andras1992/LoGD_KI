# LoGD_KI

Dieses Projekt aktualisiert die deutsche Version **Legend of the Green Dragon (LoGD) 0.9.7+jt ext** für den Betrieb mit modernen PHP-Versionen. Die ursprüngliche Spielversion stammt aus dem Jahr 2004.

## Projektstand

Das Spielgerüst ist lokal spielbar. Die Modernisierung konzentriert sich darauf, alte PHP-Stellen robuster zu machen und Warnungen sowie Laufzeitfehler zu beheben. Wegen des Alters des Spiels können weiterhin einzelne Fehler oder Darstellungsprobleme auftreten.

## Datenbank

Der Ordner `database` enthält `logd_schema_public.sql`, einen bereinigten Dump für eine öffentliche Ablage:

- Er enthält die Struktur der Spieltabellen, einschließlich der leeren `accounts`-Tabelle.
- Er enthält feste Spieldaten für Rüstungen, Kreaturen, Reittiere, Wortfilter, Rätsel, Sprüche und Waffen.
- Er enthält keine Spielerkonten und keine persönlichen oder spielbezogenen Daten wie Nachrichten, Logs, Häuser, Gegenstände oder Einstellungen.
- Importiere den Dump in eine lokale MariaDB- oder MySQL-Datenbank namens `logd`.

## Changelog

### Aktuelle Änderungen

- Einen bereinigten SQL-Dump für GitHub ergänzt. Die Datenbankstruktur und benötigte feste Spieldaten sind enthalten, Account-Datensätze dagegen nicht.
- Alte PHP-Aufrufe gegen fehlende Formular- und URL-Werte abgesichert, damit normale Seitenaufrufe ohne optionale Parameter keine unnötigen Warnungen auslösen.
- Ungültige oder unvollständige Daten beim Laden sicherer behandelt, damit sie nicht zu Folgefehlern oder Abstürzen führen.
- Fehler in mehreren Spielbereichen behoben, darunter Kampf, Wald, Dorf, Gasthaus, Häuser, Nachrichten und Verwaltung.
- Fehler bei Seitenzahlen, Sortierung und numerischen Berechnungen abgefangen.

### Ausgangsversion

- Deutsche LoGD-Version 0.9.7+jt ext, letzter ursprünglicher Release vom 12. September 2004.
- Grundlage ist das bestehende LoGD-Projekt; die hier beschriebenen PHP-Korrekturen und der öffentliche Datenbankdump sind die späteren Projektänderungen.
