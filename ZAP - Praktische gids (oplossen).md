# Download en installatie

Een OS-specifieke variant van de ZAP Desktop Tool kan opgehaald worden van:
https://www.zaproxy.org/download/

Voor het opstarten van de tool is een Java JRE nodig (en niet een JDK) vanaf versie 11 anders volgt de melding: . 
![](img/jre.png)

# Bekende beperkingen

Naast HTTP GET, HTTP POST en HTTP PUT zijn er nog meer [request methods](https://en.wikipedia.org/wiki/HTTP#Request_methods) zoals HTTP PATCH. ZAP ondersteunt dit (nog, 2025) niet.

Wanneer je PATCH in een sequence probeert te gebruiken, stopt de sequence bij de overview. Als je PATCH via een andere route probeert te implementeren, krijg je de volgende foutmelding:

```
java.lang.IllegalArgumentException: Method not supported: PATCH
```

# ZAP icm Kibana
hoe je een user agent in ZAP kan instellen en dit met Kibana kan uitlezen zodat je het ZAP-verkeer eruit kan filteren

# Portabiliteit en omgevingsvariabelen
ZAP scripts zijn niet zonder meer te verhuizen. De omgevingsvariabelen (env) zijn lokaal anders dan in de pipeline. Hiermee moet je rekening houden wanneer je een automation plan maakt.

- **Environment Variables**: The ZAP Automation Framework does not automatically interpolate environment variables inside YAML fields like urls or includePaths. Unlike some systems (e.g., shell or Docker Compose), ZAP treats ${RELEASE_NAME} as a literal string unless you're using it within a Zest script or in explicitly handled places like env.parameters.

- **Logging in Zest Scripts**: Logging doesn't work directly in Zest scripts. For Zest, you can:
  - Use ZestActionPrint to a variable
  - Then log that variable via a secondary mechanism (e.g., scan rule or script output)
  - Zest itself doesn't push logs to stdout in headless mode
- 


## ZAP Scan in GitLab CI/CD

The ZAP scan is integrated into the GitLab CI/CD pipeline as a job in the `.gitlab-ci.yml` file. And does the following:

1. Runs in the "zap" stage of the pipeline.
2. Uses the zaproxy/zaproxy:stable Docker image.
3. Executes for both merge requests and the main branch.
4. Sets environment variables based on the context (merge request or main branch)
5. Performs variable replacements in the configuration files.
6. Runs the ZAP scan using the zap.sh command with the zap-scan.yaml automation plan.
7. Stores the reports as artifacts, which can be accessed from the GitLab UI.

### The automation plan

The ZAP scan is configured using the zap-scan.yaml` file, which defines:
- The application context (URLs, authentication, session management)
- Various scan jobs (passive scan, script execution, OpenAPI scanning, spider scanning, etc.)
- Report generation settings

## Additional Notes



## Running the zap scan locally with the run-zap-scan.sh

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


### Usage
To run a ZAP scan locally:

```bash
  ./run-zap-scan.sh -r mr155
```
After running the script, the scan reports can be found in the `./zap-temp/reports` directory.

### Debugging

The script includes commented-out code for debugging purposes. To enter the ZAP container for debugging:

1. Uncomment the debugging section in the script
2. Run the script
3. You will be placed in a shell inside the ZAP container
