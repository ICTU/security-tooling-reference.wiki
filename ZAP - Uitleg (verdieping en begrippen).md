# ZAP algemeen
ZAP is een open source tool die fungeert als een kleine, geautomatiseerde penetratietest in de pipeline. Het is een tool die, net als bij testautomatiseringsscripts, een serie acties uitvoert op de system-onder-test (SUT) om te onderzoeken of deze applicatie beveiligingskwetsbaarheden heeft. Het is niet representatief voor een echte penetratietest maar dit kan wel een goede voorbereiding zijn. Het is bedoeld voor zowel mensen die nieuw zijn op het gebied van applicatiebeveiliging als professionele penetratietesters die ter plekke een eerste analyse willen doen.
ZAP staat voor Zed Attack Proxy en werkt dus als een proxy. Het opereert, net als een man-in-the-middel-aanval (MITM), tussen de browser en het testobject. 

ZAP kan geconfigureerd worden om een stappenplan (automation plan) uit te voeren vanuit de CI/CD-pijplijn. Het kan onderstaande acties uitvoeren.
- Voer vooraf gedefinieerde reeksen acties uit met behulp van een Zest-script.[Zest-script](ZAP%20-%20Praktische%20gids%20(how-to%20en%20oplossingen).md)
- [ZAP - Praktische gids (how-to en oplossingen)](ZAP%20-%20Praktische%20gids%20(how-to%20en%20oplossingen).md)
- De API van de applicatie scannen met behulp van de OpenAPI-specificaties.
- Een spiderscan uitvoeren om alle blootgestelde bronnen te ontdekken.
- Actieve en passieve beveiligingsscans uitvoeren op de API en de bronnen die zijn ontdekt tijdens de spiderscan.
- Rapporten genereren in zowel machinaal leesbare (XML) als menselijk leesbare (HTML) formaten, zodat deze toegankelijk zijn in Quality-time.
## Geschiedenis en achtergrond
ZAP is ontstaan als een fork van Paros Proxy en is sinds 2010 uitgegroeid tot een van de meest gebruikte open source webapplicatie securityscanners. Het is vooral populair onder QA-engineers, ethical hackers en DevOps-teams vanwege de combinatie van open source en uitgebreide functionaliteit.
Meer info: https://en.wikipedia.org/wiki/ZAP_(software)
## Belangrijkste kenmerken
- Ondersteuning voor zowel handmatige als geautomatiseerde security tests
- Passieve en actieve scans op webapplicaties
- Integratie met CI/CD (bijv. Jenkins, GitHub Actions)
- REST API voor scripting en externe aansturing
- Plugin-architectuur met uitbreidingen voor o.a. Selenium, HUD, Docker
# ZAP client
De ZAP-client wordt gebruikt voor ad hoc onderzoeken en het maken van testautomatisering (automation plan) die later gebruikt kan worden in een pipeline. Deze  standalone applicatie heeft een zeer steile leercurve en werkt niet inuïtief. Dit is de aanleiding om deze wiki op te zetten. 
Meer info [Download en installatie](ZAP%20-%20Praktische%20gids%20(how-to%20en%20oplossingen).md#Download%20en%20installatie)
# Automation plan
Het automatiseren van ZAP kan het best gedaan worden door middel van een zogenaamd automation plan. Dit is een **.yaml-script** dat je kan uitvoeren in je pipeline. Door het gebruiken van een automation plan kun je ook rapportages genereren.

In een automation plan zitten omgevingsvariabelen (env) en jobs. De jobs zijn de stappen die worden uitgevoerd.
script = een job die het script importeert (meer om de locatie in te laden)

Onderstaande onderdelen zitten doorgaans in een automation plan.
- De application context (URLs, authentication, session management)
- Verschillende scan jobs (passive scan, script execution, OpenAPI scanning, spider scanning, etc.)
- Instellingen voor report generation

# Acties / jobs
ZAP kent meerdere acties (vaak scans genoemd), de belangrijkste zijn: passive scan en active scan. Waarbij de eerste een onderzoek is om te kijken welke URL's en links er te vinden zijn en de tweede is meer een aanval op die URL's. Active scan is dus een verwarrende naamgeving.

- open api - scant swagger
- spider
- ajax spider
- sequence. active scan = uitvoer van het ZEST script
# Omgevingsvariabelen in ZAP

Binnen het **ZAP Automation Framework** kun je gebruikmaken van omgevingsvariabelen om je automation plans flexibeler en herbruikbaar te maken. Deze variabelen worden gedefinieerd in het `env:`-gedeelte van je YAML-configuratie.
### Gebruik

Omgevingsvariabelen worden ingesteld in het `parameters`-veld van de `env`-sectie, bijvoorbeeld:

```yaml
env:
  parameters:
    release_name: "v1.2.3"
    base_url: "https://test.example.org"


# Zest - ZAP's eigen automation
## Wat is ZEST?

**Zest** is een scripttaal ontwikkeld door Mozilla, specifiek voor security testing. Het is ontworpen om eenvoudig leesbare en herbruikbare scripts te maken die het gedrag van een gebruiker of aanvaller simuleren binnen ZAP.

Zest-scripts zijn:
- **Menselijk leesbaar** en gebaseerd op JSON-structuur
- **Herhaalbaar** en dus goed inzetbaar voor regressietests
- **Geïntegreerd** met ZAP: je kunt ze opnemen in automation plans, aanpassen via de ZAP-GUI en uitvoeren als onderdeel van scans

Zest wordt vaak gebruikt voor:
- Het automatisch uitvoeren van testscenario’s
- Het aanroepen van specifieke URL's met aangepaste headers of cookies
- Het controleren van verwachte responses en statuscodes
- Het vastleggen van testlogica op een declaratieve manier

Zest ondersteunt conditionele logica (zoals if-statements), logging, loops, en integratie met andere ZAP-functies zoals scan rules en contexten.

Meer informatie: [Officiële bronnen](ZAP%20-%20Referentiemateriaal-(Informatie).md#Officiële%20bronnen)
```

Deze variabelen kun je vervolgens gebruiken in andere delen van het plan via `${variabelenaam}`:

```yaml
jobs:
  - type: passiveScan-config
  - type: requestor
    parameters:
      requests:
        - url: "${base_url}/login"

```

### Belangrijk om te weten

- Variabelen worden **alleen vervangen** op plekken waar ZAP dit expliciet ondersteunt, zoals bij `url`, `name`, `includedPaths` en andere parameterwaarden.
    
- In velden waar variabelen niet automatisch worden geïnterpreteerd (zoals binnen bepaalde scripts), moet je dit handmatig oplossen.
    
- De interpolatie gebeurt **eenmalig** bij het laden van het automation plan; dynamische aanpassing tijdens runtime is niet mogelijk.

Meer informatie: [Officiële bronnen](ZAP%20-%20Referenties%20en%20Links.md#Officiële%20bronnen)

# Zest - ZAP's eigen automation
## Wat is ZEST?

**Zest** is een scripttaal ontwikkeld door Mozilla, specifiek voor security testing. Het is ontworpen om eenvoudig leesbare en herbruikbare scripts te maken die het gedrag van een gebruiker of aanvaller simuleren binnen ZAP.

Zest-scripts zijn:
- **Menselijk leesbaar** en gebaseerd op JSON-structuur
- **Herhaalbaar** en dus goed inzetbaar voor regressietests
- **Geïntegreerd** met ZAP: je kunt ze opnemen in automation plans, aanpassen via de ZAP-GUI en uitvoeren als onderdeel van scans

Zest wordt vaak gebruikt voor:
- Het automatisch uitvoeren van testscenario’s
- Het aanroepen van specifieke URL's met aangepaste headers of cookies
- Het controleren van verwachte responses en statuscodes
- Het vastleggen van testlogica op een declaratieve manier

Zest ondersteunt conditionele logica (zoals if-statements), logging, loops, en integratie met andere ZAP-functies zoals scan rules en contexten.

Meer informatie: [Officiële bronnen](ZAP%20-%20Referenties%20en%20Links.md#Officiële%20bronnen)