# Software Documentation Export - Evaluation

Evaluierung und Vergleich von Tools zum Export von AsciiDoc-Dokumentation nach Confluence.

## 📁 Projektstruktur

- **[confluence_publisher/](confluence_publisher/README.md)** - Confluence Publisher Setup und Tests
- **[doc_too_chain/](doc_too_chain/README.md)** - docToolchain Setup mit arc42 Template

## 🔧 Getestete Tools

### 1. Confluence Publisher

**Repository:** [confluence-publisher/confluence-publisher](https://github.com/confluence-publisher/confluence-publisher)

**Ansatz:** Spezialisiertes Tool für AsciiDoc → Confluence Export

#### Vorteile ✅
- Dediziertes Tool nur für Confluence-Export
- Einfaches Docker-Setup
- Hierarchische Seitenstruktur aus Ordnerstruktur
- Gute Cross-Page-Link-Unterstützung
- Leichtgewichtig und fokussiert
- Wenig Konfigurationsaufwand

#### Nachteile ❌
- Nur Confluence-Export (keine anderen Formate)
- Keine Präsentationserstellung
- Kein Rundumpaket für Dokumentation
- Weniger Features für komplexe Dokumentations-Workflows

📖 **[Zur Confluence Publisher Anleitung →](confluence_publisher/README.md)**

---

### 2. docToolchain

**Repository:** [docToolchain/docToolchain](https://github.com/docToolchain/docToolchain)

**Ansatz:** Umfassendes Dokumentations-Framework mit vielen Export-Optionen

#### Vorteile ✅
- Vielseitig: HTML, PDF, Confluence, RevealJS-Präsentationen
- arc42-Template-Integration
- Umfangreiche Dokumentations-Pipeline
- Gradle-basiert mit guter Erweiterbarkeit
- Aktive Community und gute Dokumentation
- CI/CD-freundlich
- Präsentationen aus Architekturdokumentation erstellen

#### Nachteile ❌
- Komplexere Konfiguration
- Größerer Setup-Aufwand
- Mehr Abhängigkeiten
- Docker-Image größer
- Längere Build-Zeiten

📖 **[Zur docToolchain Anleitung →](doc_too_chain/README.md)**

---

## 📊 Vergleichstabelle

| Feature | Confluence Publisher | docToolchain |
|---------|---------------------|--------------|
| **Confluence Export** | ✅ Fokussiert | ✅ Gut integriert |
| **HTML Export** | ❌ | ✅ |
| **PDF Export** | ❌ | ✅ |
| **Präsentationen** | ❌ | ✅ RevealJS |
| **Setup-Komplexität** | 🟢 Einfach | 🟡 Mittel |
| **Konfiguration** | 🟢 Minimal | 🟡 Umfangreich |
| **Docker-Support** | ✅ | ✅ |
| **Ordner-Hierarchie** | ✅ Automatisch | ⚠️ Konfiguriert |
| **Cross-Page-Links** | ✅ | ✅ |
| **arc42-Template** | ⚠️ Manuell | ✅ Integriert |
| **Build-Zeit** | 🟢 Schnell | 🟡 Langsamer |
| **Erweiterbarkeit** | 🟡 Begrenzt | 🟢 Sehr gut |
| **Community** | 🟡 Kleiner | 🟢 Größer |

## 🎯 Empfehlung

### Nutze **Confluence Publisher**, wenn:
- ✅ Du nur nach Confluence exportieren musst
- ✅ Einfachheit und Geschwindigkeit Priorität haben
- ✅ Die Ordnerstruktur deine Seitenhierarchie definiert
- ✅ Du ein schlankes, fokussiertes Tool bevorzugst

### Nutze **docToolchain**, wenn:
- ✅ Du mehrere Output-Formate brauchst (HTML, PDF, Confluence)
- ✅ Du Präsentationen aus der Dokumentation erstellen willst
- ✅ Du das arc42-Template verwendest
- ✅ Du eine umfassende Dokumentations-Pipeline aufbauen willst
- ✅ CI/CD-Integration wichtig ist

## 🚀 Schnellstart

### Confluence Publisher
```bash
cd confluence_publisher
cp .env.example .env
# .env mit Confluence-Zugangsdaten füllen
./publish.sh
```

### docToolchain
```bash
cd doc_too_chain

# HTML/PDF generieren
./dtcw docker generateHTML generatePDF

# Nach Confluence publizieren
./dtcw docker publishToConfluence \
  -PconfluenceUser=<EMAIL> \
  -PconfluencePass=<API_TOKEN>

# Präsentation erstellen
./dtcw docker generateDeck
```

## 📝 Weitere Ressourcen

- **Confluence Publisher Doku:** https://github.com/confluence-publisher/confluence-publisher
- **docToolchain Doku:** https://doctoolchain.org
- **arc42 Template:** https://arc42.org
- **Confluence API Token:** https://id.atlassian.com/manage-profile/security/api-tokens
