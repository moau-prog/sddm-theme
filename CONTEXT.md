# SDDM Frieren Theme - Quick Context
Use this file to reference project info without re-explaining in chat.

## Project Info
- **Name**: SDDM Frieren Theme
- **Location**: ~/Projects/sddm-theme/
- **GitHub**: https://github.com/moau-prog/sddm-theme
- **Status**: Public, Live
- **Commits**: 2

## Key Files
- Main.qml - Main theme logic
- Themes/theme.conf - Configuration
- Components/AuthorCredit.qml - Watermark (PROTECTED)
- install.sh - Installation script
- README.md - Documentation

<!-- coderabbit-ai-generated:v1 -->

<!-- coderabbit-ai-generated-section:v1:5893648206661765871c552c4edfb04d78c08be536dc95134f0b4af66896b586 -->

## Current Config
- Background: Frieren image
- Resolution: display size by default; configurable in Themes/theme.conf
- Font: Cinzel
- Header: "FRIEREN\nBeyond Journey's End"
- ForceLastUser: false (empty username field)


<!-- /coderabbit-ai-generated:v1 -->

## Protection
- GPL-3.0 License
- Watermark: "by moau-prog" (5 seconds)
- Cannot be removed (in AuthorCredit.qml)

## Common Tasks
- Preview: `sddm-greeter-qt6 --test-mode --theme ~/Projects/sddm-theme`
- Install: `sudo ./install.sh`
- Edit config: `sudo nano /usr/share/sddm/themes/sddm-theme/Themes/theme.conf`

## Git Commands
- Push: `git push origin main`
- Status: `git status`
- Commit: `git add . && git commit -m "message"`

---
**How to use this file:**
When starting a new chat, say:
"Read CONTEXT.md and [your task]"
Example: "Read CONTEXT.md and update the background color"
