# pull wiki repo
pull repo locally using git clone

create git ignore
```
# macOS system files
.DS_Store
.AppleDouble
.LSOverride
.Spotlight-V100
.Trashes
__MACOSX/

# Obsidian editor config
.obsidian/

# VS Code workspace settings
.vscode/

# Temporary or backup files
*.swp
*.swo
*.tmp
*~

# Thumbnails or cache
Thumbs.db
ehthumbs.db
```

 git remote set-url origin git@github.com:ICTU/security-tooling-reference.wiki

# config Obsidian
Install GIT plugin

change settings in Obsidian

1. In the Obsidian settings, go to ‘Files and links’ under ‘Options’ and change the setting ‘new link format’ to ‘absolute path in vault’.
2. In the same window disable the setting 'use wikilinks'.

GitHub can make use of the standard markdown links, which does remove the ‘!’. When using this setting with absolute paths, the lack of forward slash in the path does not seem to matter.



![](img/Pasted%20image%2020250728154335.png)
