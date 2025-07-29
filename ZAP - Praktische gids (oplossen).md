tips van Frank:

hoe je een user agent in ZAP kan instellen en dit met Kibana kan uitlezen zodat je het ZAP-verkeer eruit kan filteren

Dat de environment variables lokaal anders zijn dan in de pipeline en dat je hiermee rekening houdt wanneer je het automation plan maakt.

# Bekende beperkingen

Naast HTTP GET, HTTP POST en HTTP PUT zijn er nog meer [request methods](https://en.wikipedia.org/wiki/HTTP#Request_methods) zoals HTTP PATCH. ZAP ondersteunt dit (nog, 2025) niet.

Wanneer je PATCH in een sequence probeert te gebruiken, stopt de sequence bij de overview. Als je PATCH via een andere route probeert te implementeren, krijg je de volgende foutmelding:

```
java.lang.IllegalArgumentException: Method not supported: PATCH
```


## Installatie

Een OS specifieke variant van de ZAP Desktop Tool kan opgehaald worden van:
https://www.zaproxy.org/download/

Voor het opstarten van de tool is een Java JRE nodig (en niet een JDK) vanaf versie 11 anders volgt de melding: . 
![](img/jre.png)

#### Where do I get the Zap scanner editor?

Go to https://www.zaproxy.org/download/ and find the right distribution for your OS.
Note: You need JRE version 11 or higher.

