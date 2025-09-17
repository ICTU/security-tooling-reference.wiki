# ZAP algemeen
ZAP is een open source tool die fungeert als een kleine, geautomatiseerde penetratietest in de pipeline. Het is een tool die, net als bij testautomatiseringsscripts, een serie acties uitvoert op de system-onder-test (SUT) om te onderzoeken of deze applicatie beveiligingskwetsbaarheden heeft. Het is niet representatief voor een echte penetratietest, maar dit kan wel een goede voorbereiding zijn. 
ZAP is bedoeld voor zowel mensen die geen specialist zijn op het gebied van applicatiebeveiliging, die een beveiligingsscan aan de pipeline willen toevoegen, als professionele penetratietesters die ter plekke een eerste analyse willen doen. 
ZAP staat voor Zed Attack Proxy en werkt dus als een proxy, een tussenlaag. Het opereert, net als een man-in-the-middel-aanval (MITM), tussen de browser en het testobject (SUT). 

ZAP kan geconfigureerd worden om een stappenplan (in ZAP heet dit een [Automation plan](#Automation-plan)) uit te voeren vanuit de CI/CD-pijplijn. Dit plan kan onderstaande acties uitvoeren.
- Vooraf gedefinieerde acties uit met behulp van een Zest-script.
- De API van de applicatie scannen met behulp van de OpenAPI-specificaties.
- Een spiderscan uitvoeren om alle blootgestelde bronnen te ontdekken.
- Actieve en passieve beveiligingsscans uitvoeren op de API en de bronnen die zijn ontdekt tijdens de spiderscan.
- Rapporten genereren in zowel computer leesbare (XML) als menselijk leesbare (HTML) formaten, zodat deze toegankelijk zijn in Quality-time.
## Geschiedenis en achtergrond
ZAP is ontstaan als een fork van Paros Proxy en is sinds 2010 uitgegroeid tot een van de meest gebruikte open source webapplicatie securityscanners. Het is vooral populair onder QA-engineers, ethical hackers en DevOps-teams vanwege de combinatie van open source en uitgebreide functionaliteit.
Meer info: [zie de Wikipedia-pagina van ZAP](https://en.wikipedia.org/wiki/ZAP_(software))
## Belangrijkste kenmerken
- Ondersteuning voor zowel handmatige als geautomatiseerde security tests
- Passieve en actieve scans op webapplicaties
- Integratie met CI/CD (bijv. Jenkins, GitHub Actions)
- REST API voor scripting en externe aansturing
- Plugin-architectuur met uitbreidingen voor o.a. Selenium, HUD, Docker
# ZAP client
De ZAP-client wordt gebruikt voor ad hoc onderzoeken en het maken van testautomatisering (automation plan) die later gebruikt kan worden in een pipeline. Deze  standalone applicatie heeft een zeer steile leercurve en werkt niet intuïtief. Dit is de aanleiding om deze wiki op te zetten. 
Meer info [Download en installatie](ZAP%20-%20Probleemoplossing.md#Download%20en%20installatie)
# Automation plan
Het automatiseren van ZAP kan het best gedaan worden met een zogenaamd automation plan. Dit is een **.yaml-script** dat je kan uitvoeren in je pipeline. Door het gebruiken van een automation plan kun je ook rapportages genereren.

Een automation plan bevat omgevingsvariabelen (`env`) en taken (`jobs`). De jobs zijn de afzonderlijke stappen die uitgevoerd worden. Een script job importeert een scriptbestand, bijvoorbeeld om een locatie of configuratiebestand in te laden.

Onderstaande onderdelen zitten doorgaans in een automation plan.
- De application context (URL's, authentication, session management)
- Verschillende scan jobs (passive scan, script execution, OpenAPI scanning, spider scanning, etc.)
- Instellingen voor report generation
-
❌ hier moet een link komen naar how to automation plan

# Acties / jobs
ZAP kent meerdere acties (vaak scans genoemd), de belangrijkste zijn: passive scan en active scan. Waarbij de eerste een onderzoek is om te kijken welke URL's en links er te vinden zijn en de tweede is meer een aanval op die URL's. Active scan is dus een verwarrende naamgeving.

- OpenAPI - scant OpenAPI-specificaties (net zoals Swagger dit doet)
- spider
- [AJAX](https://nl.wikipedia.org/wiki/Asynchronous_JavaScript_and_XML) spider
- sequence. active scan = uitvoer van het ZEST script ❌ dit moet beter worden verwoord, hoe staat een sequence in relatie met een active scan?
# Omgevingsvariabelen in ZAP

Binnen het **ZAP Automation Framework** kun je gebruikmaken van omgevingsvariabelen om je automation plannen flexibeler en herbruikbaar te maken. Deze variabelen worden gedefinieerd in het `env:`-gedeelte van je YAML-configuratie.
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
    
- De interpolatie gebeurt **eenmalig** bij het laden van het automation-plan; dynamische aanpassing tijdens runtime is niet mogelijk.

Meer informatie: [Officiële bronnen](ZAP%20-%20Referenties%20en%20Links.md#Officiële%20bronnen)

# Zest - ZAP's eigen automation
## Wat is ZEST?

**Zest** is een scripttaal ontwikkeld door Mozilla, specifiek voor security testing. Het is ontworpen om eenvoudig leesbare en herbruikbare scripts te maken die het gedrag van een gebruiker of aanvaller simuleren binnen ZAP. De doorontwikkeling van Zest wordt momenteel gedaan in de ZAP-repo en inmiddels niet meer in de repo van Mozilla.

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

[Officiële bronnen](/ZAP%20-%20Referenties%20en%20Links.md#Officiële%20bronnen)

1. [Bronnen kaal](ZAP - Referenties en Links) ❌ 
2. [Bronnen alleen extensie](ZAP - Referenties en Links.md) ❌ 
3. [Bronnen alleen URI](ZAP%20-%20Referenties%20en%20Links) ✅ ✅ 
4. [Bronnen URI en extensie](ZAP%20-%20Referenties%20en%20Links.md) ✅ ❌ 
5. [Bronnen slash](/ZAP - Referenties en Links) ❌ 
6. [Bronnen slash en extensie](/ZAP - Referenties en Links.md) ❌ 
7. [Bronnen URI en slash](/ZAP%20-%20Referenties%20en%20Links) ✅ ❌ 
8. [Bronnen URI en extensie en slash](/ZAP%20-%20Referenties%20en%20Links.md) ✅ ❌ 





9. [Bronnen alleen URI - met hash en spaties](ZAP%20-%20Referenties%20en%20Links#community-en-ondersteuning) ✅ ✅ 
10. [Bronnen alleen URI - met hash en hyphens](ZAP---Referenties-en-Links#community-en-ondersteuning) ✅ ✅ 











