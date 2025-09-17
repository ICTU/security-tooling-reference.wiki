
## Voorbereiden van Obsidian icm Git
Eerst moet je via de terminal de repo lokaal binnenhalen met `git clone`.

In de repo staat een git-ignore-bestand. Zorg dat je dubbelcheckt of je die daadwerkelijk heb binnengehaald.  (zie ook [gitignore](https://docs.github.com/en/get-started/git-basics/ignoring-files))
```
# macOS system files
.DS_Store
.AppleDouble
.LSOverride
.Spotlight-V100
.Trashes
__MACOSX/

# ignore local-only files in this folder
/LOCAL-ONLY/

# Obsidian editor config
.obsidian/
.obsidian/workspace.json
.obsidian/core-plugins.json

# VS Code workspace settings
.vscode/

# Temporary or backup files
*.swp
*.swo
*.tmp
*~

# Windows system files
Thumbs.db
ehthumbs.db
Desktop.ini

# Windows hidden folders (optional)
$RECYCLE.BIN/
System Volume Information/

# Windows backup and temporary files
*.bak
*.tmp
*.log

# Windows-specific Git lock files
*.lock
```

## Zorg 
`git remote set-url origin git@github.com:ICTU/security-tooling-reference.wiki`

# Configuratie van Obsidian
Installeer de community plug-in GIT.

Wijzig onderstaande instellingen in Obsidian

1. In the Obsidian settings, go to ‘Files and links’ under ‘Options’ and change the setting ‘new link format’ to ‘absolute path in vault’.
2. In the same window disable the setting 'use wikilinks'.

GitHub can make use of the standard markdown links, which does remove the ‘!’. When using this setting with absolute paths, the lack of forward slash in the path does not seem to matter.



![](img/Pasted%20image%2020250728154335.png)

[ZAP - Probleemoplossing](ZAP%20-%20Probleemoplossing.md)
[ZAP - Gids Automation Plan](ZAP%20-%20Gids%20Automation%20Plan.md)
![](img/zap.png)

![](img/zap.png)
# GitHub Flavoured MarkDown Tips
De GitHub-wiki werkt met een bijzondere versie van MarkDown namelijk GFM (GitHub Flavoured MarkDown). Hieronder staan wat tips over het gebruik van bepaalde elementen zodat ze werken op zowel de GitHub-wiki als in Obsidian.
## Links

```markdown
[linktekst](/uri#fragment-identifier "titel")
```

```html
<p><a href="/uri#fragment-identifier" title="titel">linktekst</a></p>
```
## Interne Links
Let op: voor het maken van een correcte interne link (dus naar andere pagina's op dezelfde wiki) die werkt in ZOWEL GitHub-wiki als Obsidian een link aan onderstaande voorwaarden voldoen:
- spaties zijn vervangen door `%20` of `-`. → **voorkeur voor `-` ivm leesbaarheid**
- hoofdletters → blijven meestal behouden (maar het is verstandig om de exacte paginatitel te checken)
- speciale tekens (zoals `?`, `,`, `/`) → vaak verwijderd of omgezet → **bij voorkeur speciale tekens vermijden omdat het dan niet werkt in Obsidian!**
- geen slash aan het begin van het adres
- geen extensie (zoals `.md` op het eind)
- de `#fragment-identifier` is altijd met kleine letters en de spaties zijn **altijd hyphens**

9. [Bronnen alleen URI - met hash en spaties](ZAP%20-%20Referenties%20en%20Links#community-en-ondersteuning) ✅ ✅ 
10. [Bronnen alleen URI - met hash en hyphens](ZAP---Referenties-en-Links#community-en-ondersteuning) ✅ ✅ 

[[Hoe gebruik je Obsidian icm GitHub-wiki?]]


### Voorbeeld
```markdown
[linktekst](/uri#heading-reference "title")

[Voorbeeld-link naar deze pagina](Hoe%20gebruik%20je%20Obsidian%20icm%20GitHub-wiki%3F#Interne%20Links "Klik hier om het voorbeeld uit te proberen.")

[Voorbeeld-link naar deze pagina](Hoe-gebruik-je-Obsidian-icm-GitHub-wiki%3F#interne-links "Klik hier om het voorbeeld uit te proberen.")

[Voorbeeld-link naar deze pagina](Hoe%20gebruik%20je%20Obsidian%20icm%20GitHub-wiki%3F#interne-links "Klik hier om het voorbeeld uit te proberen.")

```
### Resultaat
[Voorbeeld-link naar deze pagina](Hoe%20gebruik%20je%20Obsidian%20icm%20GitHub-wiki%3F#Interne%20Links "Klik hier om het voorbeeld uit te proberen.")

[Voorbeeld-link naar deze pagina](Hoe-gebruik-je-Obsidian-icm-GitHub-wiki%3F#interne-links "Klik hier om het voorbeeld uit te proberen.")

[Voorbeeld-link naar deze pagina](Hoe%20gebruik%20je%20Obsidian%20icm%20GitHub-wiki%3F#interne-links "Klik hier om het voorbeeld uit te proberen.")

## Link reference definitie
Het gebruik van **link reference definitions** in Markdown (zoals gedefinieerd in de GitHub Flavored Markdown specificatie) heeft vooral voordelen voor **leesbaarheid en onderhoudbaarheid** van je tekst.

```markdown
[foo]: /url "title"

[foo]
```

```html
<p><a href="/url" title="title">foo</a></p>
```

## Afbeeldingen

```markdown
![foo](/url "title")
```

```html
<p><img src="/url" alt="foo" title="title" /></p>
```


Example:


![Alternative Text](https://www.google.com/logos/doodles/2025/fathers-day-2025-sept-7-6753651837110805-2x.png "Title of the image")


# Meer informatie
https://github.github.com/gfm/

https://help.obsidian.md/obsidian-flavored-markdown