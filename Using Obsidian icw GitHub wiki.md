# pull wiki repo
pull repo locally using git clone

create git ignore (.[gitignore](https://docs.github.com/en/get-started/git-basics/ignoring-files))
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

 git remote set-url origin git@github.com:ICTU/security-tooling-reference.wiki

# config Obsidian
Install GIT plugin

change settings in Obsidian

1. In the Obsidian settings, go to ‘Files and links’ under ‘Options’ and change the setting ‘new link format’ to ‘absolute path in vault’.
2. In the same window disable the setting 'use wikilinks'.

GitHub can make use of the standard markdown links, which does remove the ‘!’. When using this setting with absolute paths, the lack of forward slash in the path does not seem to matter.



![](img/Pasted%20image%2020250728154335.png)



# GitHub Flavoured MarkDown Tips

## Links

```markdown
[link](/uri "title")
```

```html
<p><a href="/uri" title="title">link</a></p>
```

## Link reference definition

```markdown
[foo]: /url "title"

[foo]
```

```html
<p><a href="/url" title="title">foo</a></p>
```

## Images

```markdown
![foo](/url "title")
```

```html
<p><img src="/url" alt="foo" title="title" /></p>
```

## Image Caption

<figure>

![Alternative Text](https://www.google.com/logos/doodles/2025/fathers-day-2025-sept-7-6753651837110805-2x.png "Title of the image")
<figcaption>hello this is the caption</figcaption>
</figure>

More info:
https://github.github.com/gfm/

https://help.obsidian.md/obsidian-flavored-markdown