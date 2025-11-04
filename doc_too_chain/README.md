# docToolchain - Anleitung

Diese Anleitung beschreibt, wie Sie mit docToolchain arc42-Architekturdokumentation erstellen, HTML/PDF generieren, nach Confluence publizieren und Präsentationen mit RevealJS erstellen.

## Inhaltsverzeichnis

1. [Voraussetzungen](#voraussetzungen)
2. [HTML/PDF Generierung](#htmlpdf-generierung)
3. [Nach Confluence publizieren](#nach-confluence-publizieren)
4. [RevealJS Präsentationen erstellen](#revealjs-präsentationen-erstellen)
5. [Bausteine aus der Architektur in Präsentationen einbauen](#bausteine-aus-der-architektur-in-präsentationen-einbauen)
6. [Projektstruktur](#projektstruktur)

---

## Voraussetzungen

- Docker installiert und lauffähig
- Zugriff auf Confluence (für Publishing)
- Confluence API-Token (für Publishing)

### Confluence API-Zugang verifizieren

```bash
./dtcw docker verifyConfluenceApiAccess \
  -PconfluenceUser=<IHRE_EMAIL> \
  -PconfluencePass=<IHR_API_TOKEN>
```

---

## HTML/PDF Generierung

### HTML generieren

```bash
./dtcw docker generateHTML
```

**Ausgabe:** `build/html5/arc42-template.html`

### PDF generieren

```bash
./dtcw docker generatePDF
```

**Ausgabe:** `build/pdf/arc42-template.pdf`

### HTML und PDF gleichzeitig generieren

```bash
./dtcw docker generateHTML generatePDF
```

### Generierte Dateien prüfen

```bash
# HTML-Dateien anzeigen
ls -lh build/html5/

# PDF-Dateien anzeigen
ls -lh build/pdf/
```

---

## Nach Confluence publizieren

### Konfiguration prüfen

Stellen Sie sicher, dass in `docToolchainConfig.groovy` folgende Einstellungen korrekt sind:

```groovy
confluence.with {
    input = [
        [ file: "build/html5/arc42-template.html" ],
    ]
    
    api = 'https://ihre-domain.atlassian.net/wiki'
    spaceKey = 'IHR_SPACE_KEY'
}
```

### Nach Confluence publizieren

```bash
./dtcw docker publishToConfluence \
  -PconfluenceUser=ihre.email@domain.com \
  -PconfluencePass=IHR_CONFLUENCE_API_TOKEN
```

### Was wird publiziert?

Das Skript erstellt automatisch:
- Eine Hauptseite mit dem Dokumentationstitel
- Unterseiten für jedes Hauptkapitel (basierend auf `==` Überschriften)
- Lädt alle referenzierten Bilder als Attachments hoch
- Erstellt eine hierarchische Struktur basierend auf der Dokumentengliederung

### Confluence API-Token erstellen

1. Gehen Sie zu: https://id.atlassian.com/manage-profile/security/api-tokens
2. Klicken Sie auf "Create API token"
3. Geben Sie einen Namen ein (z.B. "docToolchain")
4. Kopieren Sie den generierten Token

---

## RevealJS Präsentationen erstellen

### 1. Präsentationsdatei anlegen

Erstellen Sie eine neue `.adoc` Datei in `src/docs/`, z.B. `presentation.adoc`:

```asciidoc
= Meine Präsentation
:revealjsdir: https://cdn.jsdelivr.net/npm/reveal.js@3.9.2
:revealjs_theme: black
:revealjs_slideNumber: true
:revealjs_history: true
:revealjs_center: true
:revealjs_transition: slide
:source-highlighter: highlightjs

== Erste Folie

Inhalt der ersten Folie

== Zweite Folie

* Bullet Point 1
* Bullet Point 2
```

### 2. Konfiguration anpassen

Fügen Sie in `docToolchainConfig.groovy` die Präsentation hinzu:

```groovy
inputFiles = [
    [file: 'arc42-template.adoc',    formats: ['html','pdf']],
    [file: 'presentation.adoc',      formats: ['revealjs']],
]
```

### 3. Präsentation generieren

```bash
./dtcw docker generateDeck
```

**Ausgabe:** `build/decks/presentation.html`

### 4. Präsentation öffnen

```bash
# Im Browser öffnen (macOS):
open build/decks/presentation.html

# Mit lokalem Webserver:
cd build/decks
python3 -m http.server 8000
# Dann im Browser: http://localhost:8000/presentation.html
```

### RevealJS Navigation

- **Pfeiltasten** (← → ↑ ↓): Zwischen Slides navigieren
- **Space**: Nächste Slide
- **Esc**: Übersicht aller Slides
- **S**: Präsentator-Modus mit Notizen
- **F**: Vollbild-Modus

### Verfügbare Themes

Ändern Sie das Theme mit `:revealjs_theme:`:

- `black` (Standard)
- `white`
- `league`
- `beige`
- `sky`
- `night`
- `serif`
- `simple`
- `solarized`

### Eigenes Custom Theme erstellen

Sie können Ihr eigenes Theme mit CSS erstellen. Ein vollständiges Beispiel finden Sie im **ambiHome-Theme**.

#### Beispiel: ambiHome Custom Theme

Dieses Projekt enthält bereits ein fertiges Custom Theme basierend auf dem Design von ambihome.com:

**Dateien:**
- `src/docs/themes/ambihome-theme.css` - Das Custom Theme
- `src/docs/ambihome-presentation.adoc` - Beispiel-Präsentation mit dem Theme

**Features des ambiHome-Themes:**
- Original **MrEavesXLModern** Schriftart (direkt von ambihome.com)
- Firmenfarben: Dark Gray (#303030), Orange (#fb4012)
- Custom CSS-Klassen: `.title-slide`, `.dark-box`, `.highlight-box`, `.button`
- Logo-Wasserzeichen Support
- Responsive Design

**Verwendung:**

```asciidoc
= Meine Präsentation
:revealjsdir: https://cdn.jsdelivr.net/npm/reveal.js@3.9.2
:revealjs_customtheme: themes/ambihome-theme.css
:revealjs_slideNumber: true
:revealjs_history: true

[.title-slide]
== Titel mit speziellem Styling

[.highlight-box]
== Orange Highlight Box

Wichtiger Inhalt hervorgehoben
```

**Theme-Verzeichnis konfigurieren:**

In `docToolchainConfig.groovy`:

```groovy
resourceDirs = [
    [source: 'themes', target: 'themes']
]
```

**Eigenes Theme erstellen:**

Um Ihr eigenes Theme zu erstellen, können Sie `src/docs/themes/ambihome-theme.css` als Vorlage verwenden und anpassen:

1. Kopieren Sie `ambihome-theme.css` zu `my-theme.css`
2. Passen Sie CSS-Variablen an (Farben, Schriftarten, etc.)
3. Fügen Sie das neue Theme zu `inputFiles` in `docToolchainConfig.groovy` hinzu
4. Referenzieren Sie das Theme in Ihrer `.adoc` Datei mit `:revealjs_customtheme: themes/my-theme.css`
5. Generieren Sie mit `./dtcw docker generateDeck`

**Wichtige CSS-Variablen für Anpassungen:**

```css
:root {
  /* Farben */
  --r-background-color: #ffffff;
  --r-main-color: #303030;
  --r-heading-color: #303030;
  --r-link-color: #fb4012;
  
  /* Schriftarten */
  --r-main-font: "MrEavesXLModern", serif;
  --r-heading-font: "MrEavesXLModern", serif;
  --r-main-font-size: 38px;
  
  /* Abstände */
  --r-block-margin: 20px;
  --r-heading-margin: 0 0 20px 0;
}
```

**Siehe auch:** `src/docs/themes/ambihome-theme.css` für das vollständige Theme mit allen Styling-Optionen.

---

## Bausteine aus der Architektur in Präsentationen einbauen

### Bilder aus der Dokumentation verwenden

Alle Bilder aus `src/docs/images/` können in Präsentationen eingebunden werden:

```asciidoc
== Bausteinsicht

image::05_building_blocks-DE.png[width=600]

Die Bausteinsicht zeigt die statische Struktur
```

### AsciiDoc-Dateien inkludieren

Sie können Teile der Architekturdokumentation direkt einbinden:

```asciidoc
== Qualitätsanforderungen

include::src/10_quality_requirements.adoc[lines=1..20]
```

### Spezifische Abschnitte referenzieren

Mit Tags können Sie spezifische Bereiche markieren und einbinden:

**In der Architekturdokumentation (`src/01_introduction_and_goals.adoc`):**

```asciidoc
// tag::goals[]
Die wichtigsten Ziele:

* Skalierbarkeit
* Wartbarkeit
* Performance
// end::goals[]
```

**In der Präsentation:**

```asciidoc
== Projektziele

include::src/01_introduction_and_goals.adoc[tag=goals]
```

### Diagramme und Code-Beispiele

```asciidoc
== Architekturdiagramm

image::08-concepts-DE.drawio.png[width=700]

== Code-Beispiel

[source,java]
----
public class Service {
    public void process() {
        // Implementation
    }
}
----
```

### Schrittweise Inhalte aufdecken

```asciidoc
== Vorteile der Architektur

[%step]
* Modular aufgebaut
* Gut testbar
* Leicht erweiterbar
* Technologieunabhängig
```

### Vertikale Slides (Sub-Slides)

```asciidoc
== Hauptthema

=== Detail 1

Erste Detailansicht

=== Detail 2

Zweite Detailansicht
```

### Notizen für Präsentatoren

```asciidoc
== Folie mit Notizen

Sichtbarer Inhalt

[.notes]
--
Diese Notizen sind nur im Präsentator-Modus sichtbar (Taste 'S')
--
```

### Erweiterte Präsentations-Features

**Zwei-Spalten-Layout:**

```asciidoc
== Vergleich

[.columns]
====
[.column]
--
*Vorher*

* Monolith
* Schwer wartbar
--

[.column]
--
*Nachher*

* Microservices
* Modular
--
====
```

**Hintergrundfarbe ändern:**

```asciidoc
[background-color="navy"]
== Wichtige Folie

Hervorgehobener Inhalt
```

**Hintergrundbild:**

```asciidoc
[background-image="images/architecture-diagram.png"]
== Architektur-Übersicht
```

---

## Projektstruktur

```
doc_too_chain/
├── dtcw                              # docToolchain Wrapper-Script
├── docToolchainConfig.groovy         # Hauptkonfiguration
├── src/
│   └── docs/
│       ├── arc42-template.adoc       # Hauptdokumentation
│       ├── presentation.adoc         # Präsentation
│       ├── images/                   # Bilder und Diagramme
│       └── src/                      # arc42 Kapitel
│           ├── 01_introduction_and_goals.adoc
│           ├── 02_architecture_constraints.adoc
│           ├── 03_context_and_scope.adoc
│           ├── 04_solution_strategy.adoc
│           ├── 05_building_block_view.adoc
│           ├── 06_runtime_view.adoc
│           ├── 07_deployment_view.adoc
│           ├── 08_concepts.adoc
│           ├── 09_architecture_decisions.adoc
│           ├── 10_quality_requirements.adoc
│           ├── 11_technical_risks.adoc
│           └── 12_glossary.adoc
└── build/
    ├── html5/                        # Generierte HTML-Dateien
    ├── pdf/                          # Generierte PDF-Dateien
    └── decks/                        # Generierte Präsentationen
```

---

## Tipps und Best Practices

### Bilder optimieren

- Verwenden Sie aussagekräftige Dateinamen
- Optimieren Sie Bildgrößen (max. 1920px Breite)
- Bevorzugen Sie SVG für Diagramme
- PNG für Screenshots, JPG für Fotos

### Dokumentation aktuell halten

```bash
# Alles neu generieren
./dtcw docker generateHTML generatePDF generateDeck

# Und direkt nach Confluence publizieren
./dtcw docker publishToConfluence \
  -PconfluenceUser=<EMAIL> \
  -PconfluencePass=<TOKEN>
```

### Versionierung

Committen Sie folgende Dateien in Git:
- `src/docs/**/*.adoc` (Quelldateien)
- `src/docs/images/**` (Bilder)
- `docToolchainConfig.groovy` (Konfiguration)
- `dtcw` (Wrapper-Script)

Ignorieren Sie in `.gitignore`:
- `build/` (Generierte Ausgaben)
- `.gradle/` (Build-Cache)

### Kontinuierliche Dokumentation

Integrieren Sie docToolchain in Ihre CI/CD-Pipeline:

```yaml
# Beispiel: GitHub Actions
- name: Generate Documentation
  run: |
    ./dtcw docker generateHTML generatePDF
    
- name: Publish to Confluence
  run: |
    ./dtcw docker publishToConfluence \
      -PconfluenceUser=${{ secrets.CONFLUENCE_USER }} \
      -PconfluencePass=${{ secrets.CONFLUENCE_TOKEN }}
```

---

## Troubleshooting

### "docker: invalid reference format"

**Problem:** Das Docker-Image wird nicht korrekt referenziert.

**Lösung:** Verwenden Sie `./dtcw docker <task>` ohne explizite Image-Angabe.

### "File not found" Fehler bei Confluence-Publishing

**Problem:** Die HTML-Datei existiert nicht oder der Pfad ist falsch.

**Lösung:** 
1. Prüfen Sie `confluence.input` in `docToolchainConfig.groovy`
2. Führen Sie zuerst `generateHTML` aus
3. Stellen Sie sicher, dass der Dateiname übereinstimmt

### Bilder werden nicht in PDF eingebunden

**Problem:** Relative Pfade sind falsch oder Bilder fehlen.

**Lösung:**
1. Prüfen Sie, ob Bilder in `src/docs/images/` existieren
2. Verwenden Sie relative Pfade: `image::05_building_blocks-DE.png[]`
3. Konfigurieren Sie `imageDirs` in `docToolchainConfig.groovy`

### Präsentation lädt nicht im Browser

**Problem:** Browser blockiert lokale Dateien.

**Lösung:** Verwenden Sie einen lokalen Webserver:
```bash
cd build/decks
python3 -m http.server 8000
```

---

## Weitere Ressourcen

- **docToolchain Dokumentation:** https://doctoolchain.org
- **arc42 Template:** https://arc42.org
- **AsciiDoc Syntax:** https://docs.asciidoctor.org/asciidoc/latest/
- **RevealJS Dokumentation:** https://revealjs.com
- **Confluence REST API:** https://developer.atlassian.com/cloud/confluence/rest/

---

## Lizenz

Dieses Projekt verwendet:
- docToolchain (MIT License)
- arc42 Template (CC BY-SA 4.0)
- RevealJS (MIT License)
