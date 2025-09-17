## Validatie (later verwijderen)

|              | status ❌ ⚠️ ✅ |
| ------------ | ------------- |
| Taal         |  ✅            |
| Instructies  |               |
| (Dead) Links |               |

# Portabiliteit en omgevingsvariabelen

Bij het werken met ZAP Automation Plans is het belangrijk om rekening te houden met portabiliteit. Scripts die lokaal goed functioneren, kunnen in een CI/CD-omgeving onverwachte problemen opleveren. Dit komt voornamelijk doordat omgevingsvariabelen (environment variables) anders zijn ingericht op een ontwikkelmachine dan in een pipeline-omgeving.

## Omgevingsvariabelen in YAML

Het ZAP Automation Framework interpreteert **géén** omgevingsvariabelen automatisch in YAML-velden zoals `urls` of `includePaths`. In tegenstelling tot bijvoorbeeld shellscripts of Docker Compose, wordt een waarde als `${RELEASE_NAME}` door ZAP beschouwd als een letterlijke string, tenzij je deze gebruikt in:

- een Zest-script, of
- een expliciet ondersteund veld zoals `env.parameters`

Houd hier dus rekening mee bij het verplaatsen of hergebruiken van automation plans tussen verschillende omgevingen.

⚠️ Variabelen in sequence worden niet overgenomen uit automation plan.

Je moet daarom een shell-script maken met `envsubst`
  
![](Pasted%20image%2020250728160826.png)

# ZAP scan in GitLab CI/CD

De ZAP-scan is geïntegreerd in de GitLab CI/CD-pipeline als een job in het bestand `.gitlab-ci.yml`. Deze taak doet het volgende:

1. Draait in de *zap*-stage van de pipeline.  
2. Gebruikt het Docker-image `zaproxy/zaproxy:stable`.  
3. Wordt uitgevoerd voor zowel merge requests als de main-branch.  
4. Stelt omgevingsvariabelen in op basis van de context (merge request of main-branch).  
5. Vervangt variabelen in de configuratiebestanden.  
6. Start de ZAP-scan met het commando `zap.sh` en het automation plan `zap-scan.yaml`.  
7. Slaat de rapporten op als artefacten, die toegankelijk zijn via de GitLab-UI.  
# Lokaal uitvoeren van de ZAP-scan met run-zap-scan.sh

The `run-zap-scan.sh` script is used to run ZAP scans locally.

```bash
  ./run-zap-scan.sh -r mr155
```

The following actions are executed
1. Creates a temporary directory structure for ZAP scan outputs
2. Sets environment variables (RELEASE_NAME, ZEST_SCRIPT, ENCODING_SCRIPT)
3. Substitutes environment variables in configuration files
4. Runs the ZAP scan using Docker with the zaproxy/zap-stable image
5. Outputs the scan results to the temporary directory
## Gebruik
To run a ZAP scan locally:

```bash
  ./run-zap-scan.sh -r mr155
```
After running the script, the scan reports can be found in the `./zap-temp/reports` directory.

## Debuggen

The script includes commented-out code for debugging purposes. To enter the ZAP container for debugging:

1. Uncomment the debugging section in the script
2. Run the script
3. You will be placed in a shell inside the ZAP container