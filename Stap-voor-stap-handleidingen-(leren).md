# Getting started

Zoals de naam aangeeft is ZAP een proxy, om een applicatie te testen zal het web verkeer door deze proxy moeten lopen. De installatie van ZAP zorgt dat deze proxy op de geïnstalleerde machine draait, je kan vervolgens een browser door deze proxy laten lopen, (localhost:8080). 
In de menu balk boven in zit ook een browser knop, als je deze gebruikt opent ZAP een browser die automatisch via ZAP loopt in een nieuw scherm: 
![[Pasted image 20250702152045.png]]
![Web_browser](https://github.com/user-attachments/assets/1351e42e-33f2-4d11-9589-47c2bd6e46da)
<img width="771" alt="Pasted image 20250702153406" src="https://github.com/user-attachments/assets/842da24f-4545-4bbd-b607-055e22932952" />
<img width="650" alt="Pasted image 20250702153700" src="https://github.com/user-attachments/assets/5e4a5722-da96-42ca-98d1-82552732977c" />
![Pasted image 20250702154208](https://github.com/user-attachments/assets/4a288500-2753-4762-81a1-294dbbcd21a2)


Verkeer dat via de proxy loopt, verschijnt onder het tabblad **Sites** en **History** in ZAP. Alleen dit verkeer wordt geanalyseerd en gescand.



Voor een volledige scan is het cruciaal dat ZAP de volledige structuur van de webapplicatie ontdekt. Hiervoor bestaan twee technieken:

##### Spider 

- Rechtsklik op het domein → _Attack → Spider Site_.
- Laat standaardinstellingen staan → _Start Scan_.

##### AJAX Spider

- Installeer de **AJAX Spider Add-on** via de Marketplace.
- Gebruik dezelfde stappen als hierboven, maar kies _AJAX Spider_.

> op dit moment is het advies om beide spiders te gebruiken. 

ZAP kent twee manieren om te scannen de active scan en de passive scan. 

Passieve scanning gebeurt automatisch wanneer verkeer via ZAP loopt. Deze vorm analyseert headers, cookies en responses zonder zelf verkeer te genereren of de server te belasten. Deze scan gebeurd dus op al het verkeer dat door de proxy loopt, en is niet invasief op de server. 

Active scanning voert gecontroleerde 'aanvallen' uit op de web applicatie die je aan het testen bent, deze voert aanvallen uit zoals bijvoorbeeld SQL Injection, XSS, en path traversal, etc, etc. De active scan creëert verkeer en belast hiermee de server. 

#### Contexten 

Het is handig om voor jouw applicaite die je onderzoekt een context aan te maken. Een **context** is een centrale configuratie die ZAP vertelt hoe een applicatie werkt: welke URL er wel en niet bij horen  wie gebruikers zijn, en hoe bijvoorbeeld de login werkt, Contexten zijn daarnaast essentieel voor:

- Geauthenticeerde scans
- Verschillende gebruikersrollen
- Sessiebeheer

####  Instellen van een context

1. Rechtsklik op site → _Include in Context → [nieuwe context]
2. Ga naar _Contexts_ (linksonder) → dubbelklik op je context
3. Stel in:
    -  **IncludePaths**: definieer de URL's die bij de context horen 
    - **Authentication**: bijvoorbeeld _form-based_ met login-URL en parameters
    - **Users**: deffinier users die gebruikt kunnen worden bij de scan. 
    - **Session Management**: zoals bijvoorbeeld cookie based (default)

Zo kun je een nieuwe context aanmaken of een site toevoegen aan een context. 
![[Pasted image 20250702153406.png]]

Als je deze context hebt gemaakt kun je onder de die context alle instellingen plaatsen die je bij die site/ applicatie / set van sites / applicaties. 
![[Pasted image 20250702153700.png]]

Als je de scan en de context via deze GUI heb gevuld met de instellingen die je nodig hebt dan kun je in het panel beneden: 
![[Pasted image 20250702154208.png]]
het automation plan zien in de GUI, maar ook het plan exporteren als een yaml file. 
##### Refferentie YAML file

`env:
  contexts:
    - name: "ICTU-Test"
      urls:
        - "http://testphp.vulnweb.com"
      includePaths:
        - "http://testphp.vulnweb.com.*"
      authentication:
        method: "form"
        parameters:
          loginUrl: "http://testphp.vulnweb.com/login.php"
          loginRequestBody: "uname={%username%}&pass={%password%}&login=login"
        verification:
          loggedInRegex: "Logout"
          loggedOutRegex: "Login"
      sessionManagement:
        method: "cookie"
      users:
        - name: "demo-user"
          credentials:
            username: "test"
            password: "test"

jobs:
  - type: passiveScan-config
    parameters:
      maxAlertsPerRule: 0

  - type: spider
    parameters:
      context: "ICTU-Test"
      user: "demo-user"
      maxDuration: 2

  - type: ajaxSpider
    parameters:
      context: "ICTU-Test"
      user: "demo-user"
      maxDuration: 2

  - type: activeScan
    parameters:
      context: "ICTU-Test"
      user: "demo-user"
      policy: "Default Policy"
      maxRuleDurationInMins: 2

  - type: report
    parameters:
      template: "traditional-html"
      reportDir: "./zap-reports"
      reportFile: "ictu-zap-report.html"`