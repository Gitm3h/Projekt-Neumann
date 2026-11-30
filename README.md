# Lager - und Kassensystem - Spedition Neumann

Webbasiertes Lager- und Kassensystem (Warenwirtschaft + Kasse/POS) für die Spedition Neumann.
Laravel 13. MariaDB.

## Anwendung starten

### Variante A -Docker
Voraussetzung: Docker Desktop.
```bash
git clone <https://temp.it-hub.cc/Mahmoud/ProjektNeumann.git> ProjektNeumann
cs ProjektNeumann
./setup.sh
```
Dann im Browser **http://localhost** öffnen.

### Variante B - lokal ohne Docker
Voraussetzung: PHP 8.3+, Composer, Node.js, MariaDB.
```bash
pc .env.example .env
# in .env: DB_HOST=127.0.0.1 + DB-Zugangsdaten setzen; Datenbank "projektneumann" anlegen
composer install
php artisan key:generate
php artisan migrate --seed
npm intall && npm run build
php artisan serve
```
Dann **http://localhost:8000** öffnen.

## Schon eingerichtet? Nur noch starten:
```bash
php artisan serve        # lokal   -> http://localhost:8000
./vendor/bin/sail up     # Docker  -> http://localhost
```

## Live-Demo

**https://projekt-neumann-demo.onrender.com**

Kostenlose Demo auf Render. Der Dienst schläft nach 15 Minuten Inaktivität; der erste Aufruf braucht etwa eine Minute.

Demo-Zugänge:

| Rolle | E-Mail | Passwort |
| --- | --- | --- |
| Administrator | administrator1@neumann.de | P@ssw0rt098 |
| Kassenkraft | kassenkraft1@neumann.de | P@ssw0rt098 |
| Lagermitarbeiter | lagermitarbeiter1@neumann.de | P@ssw0rt098 |
| Spediteur | spediteur1@neumann.de | P@ssw0rt098 |
| Kunde | kunde@test.de | Kunde1Test! |

> Öffentliche Demo mit Testdaten. Jeder Besucher kann Daten ändern oder löschen. Keine echten Kunden- oder Geschäftsdaten eintragen.

## Eigene Demo deployen (Render)

Ein-Klick-Deploy einer eigenen Instanz:

**https://render.com/deploy?repo=https://github.com/Gitm3h/Projekt-Neumann**

Der Link liest `render.yaml` und legt einen Docker-Web-Service plus kostenlose PostgreSQL-Datenbank an. Voraussetzung: Render-Konto und Zugriff auf das GitHub-Repository. Die Datenbank weicht bewusst von MariaDB ab, damit die Demo ohne zusätzlichen Datenbank-Account läuft.

Hinweise zur kostenlosen Demo:
- Der Dienst schläft nach 15 Minuten Inaktivität. Der erste Aufruf braucht etwa eine Minute.
- Die kostenlose Render-PostgreSQL-Datenbank läuft 30 Tage nach Erstellung ab (14 Tage Kulanz). Danach neu deployen oder auf einen bezahlten Plan wechseln.
- Demo-Daten und Demo-Zugänge werden beim ersten Start automatisch angelegt.

## Hinweise
- Nur für das interne Netzwerk gedacht (kein offizielles Deployment).
- UI-Sprache Deutsch, Code-Bezeichner Englisch.




