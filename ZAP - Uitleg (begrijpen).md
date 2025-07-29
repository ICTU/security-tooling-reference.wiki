# ZAP algemeen
ZAP is een open source tool die fungeert als een kleine, geautomatiseerde penetratietest in de pipeline. Het is een tool die, net als bij testautomatiseringsscripts, een serie acties uitvoert op de applicatie-onder-test (SUT) om te onderzoeken of deze applicatie beveiligingskwetsbaarheden heeft. Het is niet representatief voor een echte penetratietest maar dit kan wel een goede voorbereiding zijn. Het is bedoeld voor zowel mensen die nieuw zijn op het gebied van applicatiebeveiliging als professionele penetratietesters.
ZAP staat voor Zed Attach Proxy en werkt dus als een proxy. Het opereert, net als een man-in-the-middel-aanval (MITM), tussen de browser en het testobject. 

De ZAP-scanner is geconfigureerd om een automatiseringsplan uit te voeren vanuit de ci/cd-pijplijn. Het voert het volgende uit:
- Voer vooraf gedefinieerde reeksen acties uit met behulp van een Zest-script.
- De API van de applicatie scannen met behulp van de OpenAPI-specificaties.
- Een spiderscan uitvoeren om alle blootgestelde bronnen te ontdekken.
- Actieve en passieve beveiligingsscans uitvoeren op de API en de bronnen die zijn ontdekt tijdens de spiderscan.
- Rapporten genereren in zowel machinaal leesbare (XML) als menselijk leesbare (HTML) formaten, zodat deze toegankelijk zijn in Quality-time.
## Geschiedenis en achtergrond
ZAP is ontstaan als een fork van Paros Proxy en is sinds 2010 uitgegroeid tot een van de meest gebruikte open source webapplicatie securityscanners. Het is vooral populair onder QA-engineers, ethical hackers en DevOps-teams vanwege de combinatie van gebruiksgemak en functionaliteit.
Meer info: https://en.wikipedia.org/wiki/ZAP_(software)
## Belangrijkste kenmerken
- Ondersteuning voor zowel handmatige als geautomatiseerde security tests
- Passieve en actieve scans op webapplicaties
- Integratie met CI/CD (bijv. Jenkins, GitHub Actions)
- REST API voor scripting en externe aansturing
- Plugin-architectuur met uitbreidingen voor o.a. Selenium, HUD, Docker
# ZAP client
De ZAP-standalone-client heeft een steile leercurve. Belangrijk om te weten is dat deze tool twee doelen dient: het ad-hoc uitvoeren van een onderzoek/aanval en het bouwen van een geautomatiseerde test die later wordt gebruikt in bv een pipeline-script.

# Automation plan
Dit laatste kan het best gedaan worden door middel van een zogenaamd automation plan. Dit is een **.yaml-script** dat je kan uitvoeren in je pipeline. Door het gebruiken van een automation plan kun je ook rapportages genereren.

In een automation plan zitten omgevingsvariabelen (env) en jobs. De jobs zijn de stappen die worden uitgevoerd.
script = een job die het script importeert (meer om de locatie in te laden)

# Acties / jobs
ZAP kent meerdere acties (vaak scans genoemd), de belangrijkste zijn: passive scan en active scan. Waarbij de eerste een onderzoek is om te kijken welke URLS en links er te vinden zijn en de tweede is meer een aanval op die URL's. Active scan is dus een verwarrende naamgeving.

- open api - scant swagger
- spider
- ajax spider
- sequence. active scan = uitvoer van het ZEST script
# env - omgevingsvariabelen

# ZEST - ZAP's eigen automation