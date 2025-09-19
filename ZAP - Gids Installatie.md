## Validatie (later verwijderen)

|              | status ❌ ⚠️ ✅ |
| ------------ | ------------- |
| Taal         | ✅             |
| Instructies  | ❌             |
| (Dead) Links | ✅             |

# Download en installatie voor desktop

Een OS-specifieke variant van de ZAP Desktop Tool kan worden opgehaald van:
https://www.zaproxy.org/download/

Voor het opstarten van de tool is Java JRE versie 11 of hoger nodig (geen JDK). Anders verschijnt de volgende melding:

![](img/jre.png)

# Installatie en gebruik via Docker

```bash
docker run --rm -it   -u zap   -p 8090:8090 -p 8091:8091   -v "$PWD":/zap/wd   ghcr.io/zaproxy/zap-stable:latest sh
```
- Poort **8090** = proxy  
- Poort **8091** = API  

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