## Validatie (later verwijderen)

|              | status ❌ ⚠️ ✅ |
| ------------ | ------------- |
| Taal         | ✅             |
| Instructies  | ❌             |
| (Dead) Links |               |

Zoals de naam aangeeft is ZAP een proxy. Om een applicatie te testen moet al het webverkeer via deze proxy lopen. Met de installatie van ZAP wordt ook de proxy op dezelfde machine geïnstalleerd. Vervolgens kan het verkeer van een browser door deze proxy heen worden geleid.

In dit hoofdstuk wordt uitgelegd hoe je de basis van ZAP installeert en de basisfuncties gaat gebruiken. 
# Stap 1 — Installeer ZAP
Er zijn verschillende manieren om ZAP te installeren en te gebruiken. 
- Stand-alone desktop-applicatie met GUI, handig voor **exploratief testen** en het opnemen van **Sequences**.  
- **Docker** gebruik je vooral voor **automatisering, pipelines en consistentie**.

In deze handleiding wordt de Desktop-applicatie gebruikt. 
[Download ZAP en installeer ZAP](ZAP---Praktische-gids-(how-to-en-oplossingen)#download-en-installatie) 
# Stap 2 — Proxy instellen
- Gebruik de geïntegreerde browser van de ZAP GUI of; ❌ dan krijg ik een `PR_CONNECT_RESET_ERROR`
- Zet je browser (Firefox/Chromium) op `http://localhost:8090`. ❌ dan krijg ik: `Kan geen verbinding maken`  
- ❌ moet je hier niet met de manual explore pagina werken?
- Bezoek de webapplicatie of webpagina → requests verschijnen in **History**.  
- ZAP functioneert als **MITM-proxy**: alle verkeer wordt zichtbaar en kan later opnieuw worden afgespeeld.  
![Geïntegreerde ZAP-Browser](img/ZAP_Browser.png "De browser die geïntegreerde is in ZAP en standaard via de proxy loopt")
*De browser die geïntegreerde is in ZAP en standaard via de proxy loopt.*
# Stap 3 — Context maken
- Rechtsklik op de site in **Sites** → *Include in Context → New Context*.  ❌ waarom zou ik dit moeten doen dan? dat leg je niet uit
- Definieer:
  - **IncludePaths / ExcludePaths** (regex ondersteund)  
  - (Optioneel) **Authentication** + **Users** + **Session Management**  
- Test je instellingen met de **Authentication Tester**.  
![Context_Aanmaken](img/Context_aanmaken.png "Hier maak je de context aan, dit is de centrale configuratie die ZAP vertelt wat er bij een applicatie hoort en hoe deze werkt.")
*Hier maak je de context aan, dit is de centrale configuratie die ZAP vertelt wat er bij een applicatie hoort en hoe deze werkt.*
# Stap 4 — Verkennen
- **Spider**: ontdekt links op basis van HTML-structuur.  
- **Ajax Spider**: gebruikt een echte browser en is geschikt voor SPA’s (React/Angular/Vue).  
- **OpenAPI import**: laad je API-spec om endpoints in scope te krijgen.  

# Stap 5 — Actieve scan
- Rechtsklik op een context of node → *Attack → Active Scan*.  
- Kies **scan-policy** en stel **limieten** in:  
  - `maxScanDurationInMins`  
  - `maxRuleDurationInMins`  
  - `threadsPerHost`  

# Stap 6 — Rapportage
- *Report → Generate Report* → kies `traditional-html` en/of `traditional-xml`.  


# Stap 7 — Automation Plan genereren
- Open het tabblad **Automation** → *Generate Plan* → exporteer als `af-plan.yaml`.  
- Headless uitvoeren:
```bash
zap.sh -cmd -autorun /zap/wd/af-plan.yaml
```
![Automation Panel](img/Automation_Panel.png "Het Automation Panel waar je gemaakte automation plans kan inzien en exporteren")
*Het Automation Panel waar je gemaakte automation plans kan inzien en exporteren.*

⚠️ **Belangrijk**: stel **exit-criteria** in (via `exitStatus` job) om te voorkomen dat scans onbeperkt draaien of CI/CD altijd slaagt.  
