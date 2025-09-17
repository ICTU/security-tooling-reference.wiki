## Validatie (later verwijderen)

|              | status 2025-09-17 ❌ ⚠️ ✅ |
| ------------ | ------------------------ |
| Taal         |                          |
| Instructies  |                          |
| (Dead) Links |                          |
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
