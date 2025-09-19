## Validatie (later verwijderen)

|              | status  ❌ ⚠️ ✅ |
| ------------ | -------------- |
| Taal         | ✅              |
| Instructies  | ❌              |
| (Dead) Links | ✅              |
### B. Sequences opnemen (Zest)
Voor **stateful flows** (login, checkout, transacties) die spiders vaak missen.

1. **Opnemen**: *Scripts → Sequences → Record Sequence*. Doorloop scenario → stop → sla `.zst`.  
2. **Requests toevoegen**: via *Add to Script from History*.  
3. **Variabiliseren**: vervang vaste URL’s door `${base_url}`.  
4. **Debug**: voeg *Action → Print* toe; output zichtbaar in GUI.  
5. **Integreren in plan**:
```yaml
- type: script
  parameters:
    engine: Zest
    name: login-flow
    type: sequence
    file: "/zap/wd/sequences/login-flow.zst"
```

---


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