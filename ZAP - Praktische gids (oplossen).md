tips van Frank:

hoe je een user agent in ZAP kan instellen en dit met Kibana kan uitlezen zodat je het ZAP-verkeer eruit kan filteren

Dat de environment variables lokaal anders zijn dan in de pipeline en dat je hiermee rekening houdt wanneer je het automation plan maakt.

# Bekende beperkingen

Naast HTTP GET, HTTP POST en HTTP PUT zijn er nog meer [request methods](https://en.wikipedia.org/wiki/HTTP#Request_methods) zoals HTTP PATCH. ZAP kan hiermee (nog, 2025) niet mee omgaan.

https://github.com/zaproxy/community-scripts

### Known limitations

**Important: PATCH HTTP method is not supported in ZAP sequences (bvd-happy-flow.zst).**

When attempting to use PATCH in a sequence, the sequence will stop at the overview. If you try to implement PATCH via another route, you will encounter the following error:

```
java.lang.IllegalArgumentException: Method not supported: PATCH
```
