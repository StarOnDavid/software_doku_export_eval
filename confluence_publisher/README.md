# AsciiDoc to Confluence Export - Test Setup

## Übersicht

Dieses Repository enthält Test-Dokumentation für den Export von AsciiDoc nach Confluence.

## Verzeichnisstruktur

```
.
├── README.adoc                          # Diese Datei
├── index.adoc                           # Hauptseite (Top-Level)
├── index/                               # Unterseiten-Ordner
│   ├── architecture.adoc                # Architektur-Seite (Level 2)
│   ├── architecture/                    # Weitere Unterseiten
│   │   └── backend.adoc                 # Backend-Details (Level 3)
│   └── tutorials.adoc                   # Tutorial-Seite (Level 2)
└── CLAUDE/                              # Recherche-Ergebnisse
    └── 01_confluence_publisher_evaluation.md
```

## Getestete Features

### ✅ Hierarchische Seitenstruktur

Die Ordnerstruktur demonstriert:

* Top-Level-Seite: `index.adoc`
* Level-2-Seiten: `index/architecture.adoc`, `index/tutorials.adoc`
* Level-3-Seite: `index/architecture/backend.adoc`

### ✅ Interne Links (Anker)

Alle Seiten enthalten Beispiele für:

* Explizite Anker mit `[[anchor-id]]`
* Verweise auf Anker mit `<<anchor-id>>`
* Implizite Anker aus Überschriften

### ✅ Cross-Page-Links

Links zwischen verschiedenen Seiten mit:

* Relativen Pfaden: `<<index/architecture.adoc#,Architektur>>`
* Navigation nach oben: `<<../index.adoc#,Hauptseite>>`
* Links zu spezifischen Ankern: `<<architecture.adoc#components,Komponenten>>`

### ✅ Standard AsciiDoc Features

* Code-Blöcke mit Syntax-Highlighting
* Tabellen
* Listen (geordnet und ungeordnet)
* Admonitions (NOTE, TIP, WARNING, etc.)
* Formatierung (fett, kursiv, Code)

## Confluence Publisher Setup (Docker)

### Schnellstart

1. **Konfiguration erstellen:**

   ```bash
   cp .env.example .env
   # .env bearbeiten und Confluence-Zugangsdaten eintragen
   ```

2. **Minimale Konfiguration in `.env`:**

   ```bash
   ROOT_CONFLUENCE_URL=https://your-domain.atlassian.net
   USERNAME=your-email@example.com
   PASSWORD=your-api-token
   SPACE_KEY=YOUR_SPACE
   ANCESTOR_ID=123456789
   ```

3. **Publizieren:**

   ```bash
   ./publish.sh
   ```

### Alternative: Docker Compose

```bash
docker-compose up
```

### Alternative: Direkter Docker-Befehl

```bash
docker run --rm \
    -v "$(pwd):/var/asciidoc-root-folder:ro" \
    -e ROOT_CONFLUENCE_URL="https://your-domain.atlassian.net" \
    -e USERNAME="your-email@example.com" \
    -e PASSWORD="your-api-token" \
    -e SPACE_KEY="YOUR_SPACE" \
    -e ANCESTOR_ID="123456789" \
    confluencepublisher/confluence-publisher:0.19.0
```

> **WICHTIG:** Verwende ein **API-Token** als Password, nicht dein Confluence-Passwort!  
> Erstelle eins unter: https://id.atlassian.com/manage-profile/security/api-tokens

> **TIPP:** Die komplette Docker-Dokumentation mit allen Optionen findest du in  
> `CLAUDE/02_docker_setup.md`

## Lokale Preview mit AsciiDoctor

Um die Dokumentation lokal zu rendern:

```bash
# HTML generieren
asciidoctor index.adoc

# Alle Dateien konvertieren
find . -name "*.adoc" -type f -exec asciidoctor {} \;

# Mit Browser öffnen
open index.html
```

> **HINWEIS:** Cross-Page-Links funktionieren in der HTML-Preview, müssen aber für Confluence angepasst werden.

## Test-Szenarien

### 1. Hierarchie-Test

Prüfe in Confluence, dass folgende Struktur erstellt wird:

```
Software Documentation Export - Test (index.adoc)
├── Architektur-Übersicht (architecture.adoc)
│   └── Backend-Details (backend.adoc)
└── Tutorials (tutorials.adoc)
```

### 2. Interne Links

Teste auf jeder Seite:

* Klick auf interne Anker funktioniert
* Navigation innerhalb der Seite
* Sprungmarken in der Seite

### 3. Cross-Page-Links

Teste Navigation zwischen Seiten:

* Von Hauptseite zu Unterseiten
* Von Unterseiten zurück zur Hauptseite
* Von Level-3-Seite zu anderen Ebenen
* Links zu spezifischen Ankern auf anderen Seiten

### 4. Formatierung

Prüfe, dass korrekt konvertiert wird:

* Code-Blöcke mit Syntax-Highlighting
* Tabellen mit Formatierung
* Admonition-Boxen (NOTE, TIP, WARNING)
* Listen-Verschachtelung

## Bekannte Limitierungen

> **WARNUNG:** Folgende Features werden NICHT unterstützt:

* **Bidirektionale Sync:** Änderungen in Confluence können nicht zurück zu AsciiDoc synchronisiert werden
* **Automatischer Edit-Schutz:** Confluence-Seiten müssen manuell geschützt werden
* **Kommentare:** Confluence-Kommentare werden nicht in AsciiDoc übernommen

## Nächste Schritte

1. **Test durchführen:**
   * Maven/Docker Setup konfigurieren
   * Nach Confluence publizieren
   * Alle Test-Szenarien durchgehen

2. **Edit-Schutz einrichten:**
   * Space-Level-Berechtigungen setzen
   * Oder: Confluence REST API für automatische Restrictions nutzen

3. **docToolchain evaluieren:**
   * Vergleich mit alternativer Lösung
   * Unterschiede dokumentieren

## Weiterführende Informationen

Siehe `CLAUDE/01_confluence_publisher_evaluation.md` für detaillierte Evaluationsergebnisse.
