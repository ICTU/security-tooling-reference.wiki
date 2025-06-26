# ZAP algemeen
ZAP is een open source tool die fungeert als een kleine, geautomatiseerde penetratietest in de pipeline. Het is een tool die, net als bij testautomatiseringsscripts, een serie acties uitvoert op de applicatie-onder-test (SUT) om te onderzoeken of deze applicatie beveiligingskwetsbaarheden heeft.
ZAP staat voor Zed Attach Proxy en werkt dus als een proxy. Het opereert, net als een man-in-the-middel-aanval (MITM), tussen de browser en het testobject. ^ab416b

# ZAP client
De ZAP-standalone-client heeft een steile leercurve. Belangrijk om te weten is dat deze tool twee doelen dient: het ad-hoc uitvoeren van een onderzoek/aanval en het bouwen van een geautomatiseerde test die later wordt gebruikt in bv een pipeline-script.

# Automation plan
Dit laatste kan het best gedaan worden door middel van een zogenaamd automation plan. Dit is een .yaml-script dat je kan uitvoeren in je pipeline.

## Acties
ZAP kent meerdere acties (vaak scans genoemd), de belangrijkste zijn: passive scan en active scan. Waarbij de eerste een onderzoek is om te kijken welke URLS en links er te vinden zijn en de tweede is meer een aanval op die URL's. Active scan is dus een verwarrende naamgeving.

## env

## ZEST