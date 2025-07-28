# Instructies om lokaal de ZAP scan te draaien met behulp van de ZAP Desktop Tool en een automation plan

## Installatie

Een OS specifieke variant van de ZAP Desktop Tool kan opgehaald worden van:
https://www.zaproxy.org/download/

Voor het opstarten van de tool is een Java JRE nodig (en niet een JDK) vanaf versie 11 anders volgt de melding: ![jre.png](docs/jre.png). 
![[jre.png]]
![hallo](alerts.png)
## Contexten

Als de tool is opgestart wordt het volgende scherm getoond: ![zap.png](docs/zap.png). 

Zoals is te zien bestaat het scherm uit twee delen, in het bovenste deel kunnen scans handmatig opgestart worden tegen een draaiende applicatie. In het onderste deel kan een automation plan opgesteld worden die dan vervolgens ook opgestart kan worden.  ![automated.png](docs/automated.png) 

Een automation plan maakt gebruik van één of meerdere contexten. Een context representeert de (web)applicatie welke gescand moet worden en bevat o.a. één of meerdere urls. Tijdens de scan kan ZAP aanvullende urls vinden die met behulp van reguliere expressies meegenomen of uitgesloten kunnen worden van de scan.

Voordat begonnen kan worden met het maken van een automation plan moet er eerst een context aangemaakt worden. Dat kan op verschillende manieren:

Via 'New Context' ![context.png](docs/context.png) kan een nieuwe context aangemaakt worden die daarna door dubbel klikken op de zojuist aangemaakt context aangepast/uitgebreid kan worden: ![context-edit.png](docs/context-edit.png) Bijvoorbeeld door het toevoegen van urls.

Een andere manier is om via het 'Tools menu' met de 'Authentication Tester': ![authentication-tester.png](docs/authentication-tester.png) een context aan te maken met authenticatie settings. De tool zoekt uit wat de beste settings zijn en voegt die toe aan de context.

## Automation

Als er een context is aangemaakt kan die gebruikt worden voor het maken van een automation plan via het Automation tabblad ![automation.png](docs/automation.png)

In het Automation tabblad kan een nieuw plan aangemaakt ![new-plan.png](docs/new-plan.png) worden waarin één (of meerdere) contexten en een job geselecteerd moeten worden. Na opslaan worden het plan met de gekozen contexten en jobs getoond: ![plan-created.png](docs/plan-created.png) 

De verschillende onderdelen van het plan moeten misschien nog aangevuld worden en dat kan door dubbel klikken op een onderdeel en dat aan te passen ![plan-edited.png](docs/plan-edited.png)

Het automation plan kan nu uitgevoerd worden door op de 'Run Plan' knop te klikken ![plan-run.png](docs/plan-run.png)

Via het Alerts tabblad kunnen de bevindingen van de scan ingezien worden: ![plan-alerts.png](docs/alerts.png) Omdat bij een nieuwe scan nieuwe alerts bij de reeds bestaande komen is het advies om de alerts voor een nieuwe scan op te schonen. 

Daarnaast kan het plan verder uitgebreid worden met een nieuwe job via de 'Add Job' button. Tenslotte kan het plan opgeslagen worden.

### Aandachtspunten

Zoals gesteld dient in het bovenste deel van het scherm de contexten gedefinieerd te worden en kunnen die dan gebruikt worden in het onderste Automation deel van het scherm. Echter, de overgenomen context in een Automation plan is een kopie van de oorspronkelijke context en geen referentie dus een aanpassing in een van beiden komt niet terug in de ander. De vervelende bijkomstigheid hierbij is is dat de Automation plan context minder aanpassingsmogelijkheden heeft. ![automation-context-edit.png](docs/automation-context-edit.png)
Het advies hierbij is dan ook om de context op voorhand zo goed mogelijk te configureren voordat het gebruikt wordt in een Automation plan.

Dit geldt ook voor andere zaken bijvoorbeeld het configureren van een Active Scan via het 'Tools' menu.

Een ander aspect van de Tool is dat de context(en) in een Automation plan bij het laden van het plan. indien nog niet aanwezig in het bovenste deel, pas daar worden getoond als het plan gedraaid heeft.

## Wijzigingen

Het wijzigen van een automation plan kan op verschillende manieren. Met behulp van de tool kunnen zaken aangepast worden, het plan kan daarna (opnieuw) opgeslagen worden in de vorm van een Yaml formaat bestand. Of door het aanpassen van een bestaand Yaml bestand buiten de tool om. De tool kan gebruikt worden om te controleren of de aanpassingen correct zijn door het aangepaste plan te laden.

Het toevoegen van nieuwe urls (aan de contexten) kan op de boven beschreven manier (dus via de tool of handmatig de Yaml aanpassen). Het voordeel van de tool is dat urls met een regex meteen worden gecontroleerd tijdens het opslaan. 

Zoals eerder aangegeven hebben de contexten in een Automation plan minder aanpassingsmogelijkheden dan die in het bovenste deel van de tool (alleen urls en includes/excludes paden zijn wijzigbaar). Zaken als authenticatie kunnen niet aangepast worden in het automation deel van de tool. In de Yaml zelf kan dat wel maar dat kan lastig/foutgevoelig zijn. Een nieuwe context maken in het bovenste deel en die dan toevoegen aan de bestaande Automation plan kan ook niet. Dit kan alleen bij een nieuw plan. Een nieuwe context aanmaken in het Automation deel kan maar alleen met urls (dus geen authenticatie).

De beste manier (tot nu toe) voor het aanpassen/uitbreiden van een context in een automation plan via de Tool is het aanmaken van een uitgebreide context in het bovenste deel. Zorgen dat alles goed staat (bijv met de Authentication Tester). Een nieuw Automation plan maken met de zojuist aangemaakte context, opslaan en handmatig de context uit de nieuwe yaml kopieren naar de bestaande yaml en die weer laden in de tool.

## Aanvullend

Een andere handige tool, naast de 'Authentication Tester' is de 'Regular Expression Tester': ![regex-tester.png](docs/regex-tester.png). Deze tool wordt standaard niet geïnstalleerd maar dat kan via de 'Manage Add-ons' optie toegevoegd worden: ![addons.png](docs/addons.png).
