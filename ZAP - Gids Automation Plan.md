## Validatie (later verwijderen)

|              | status ❌ ⚠️ ✅ |
| ------------ | ------------- |
| Taal         | ✅             |
| Instructies  | ❌             |
| (Dead) Links | ✅             |

# Automation Plan met quality gate
Een compleet plan dat **verkenning, scanning, rapportage en quality gates** combineert:

```yaml
env:
  parameters:
    base_url: "https://test.example.org"
contexts:
  - name: app
    urls: ["${base_url}"]
    includePaths: ["${base_url}.*"]

jobs:
  - type: passiveScan-config
    parameters:
      maxAlertsPerRule: 1000

  - type: activeScan-config
    parameters:
      maxScanDurationInMins: 30
      maxRuleDurationInMins: 5
      threadPerHost: 2

  - type: openapi
    parameters:
      context: app
      targetUrl: "${base_url}"
      apiUrl: "${base_url}/v3/api-docs"

  - type: spider
    parameters:
      context: app
      url: "${base_url}"
      maxDuration: 5

  - type: ajaxSpider
    parameters:
      context: app
      url: "${base_url}"
      maxDuration: 5

  - type: activeScan
    parameters:
      context: app

  - type: report
    name: html
    parameters:
      template: traditional-html
      reportDir: /zap/wd/reports
      reportTitle: "ZAP Scan"

  - type: report
    name: xml
    parameters:
      template: traditional-xml
      reportDir: /zap/wd/reports

  - type: exitStatus
    parameters:
      warnLevel: Low
      errorLevel: Medium
```

# Runnen in Docker:
```bash
docker run --rm -t -u zap   -v "$PWD":/zap/wd   ghcr.io/zaproxy/zap-stable:latest   zap.sh -cmd -autorun /zap/wd/af-plan.yaml
```


<!-- standaard link-definities -->
<!-- De onderstaande linkdefinities kunnen op iedere pagina worden gebruikt. Je kunt deze wijzigen in templates/_ZAP-links.md. Deze links worden toegevoegd door update-zap-links.sh --> 

[Checklist Klaar voor CI CD]: ZAP---Checklist---Klaar-voor-CI-CD "ZAP Checklist Klaar voor CI CD"
[Gids Automation Plan]: ZAP---Gids-Automation-Plan "ZAP Gids Automation Plan"
[Installatie]: ZAP---Gids-Installatie "ZAP Gids Installatie"
[Gids Kibana]: ZAP---Gids-Kibana "ZAP Gids Kibana"
[Pipeline integratie]: ZAP---Gids-Pipeline-integratie "ZAP Gids Pipeline integratie"
[ZEST]: ZAP---Gids-ZEST "ZAP Gids ZEST"
[Probleemoplossing]: ZAP---Probleemoplossing "ZAP Probleemoplossing"
[Referenties en Links]: ZAP---Referenties-en-Links "ZAP Referenties en Links"
[ Officiële bronnen]: ZAP---Referenties-en-Links#officiële-bronnen "ZAP Officiële bronnen"
[Stap-voor-stap script maken]: ZAP---Stap-voor-stap-ZAP-script-maken "ZAP Stap-voor-stap script maken"
[Verdieping en begrippen]: ZAP---Verdieping-en-begrippen "ZAP Verdieping en begrippen"