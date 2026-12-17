#!/bin/bash
# Envoie automatiquement le site vers GitHub dès que ses fichiers changent.
# Activer    : bash activer-auto.sh
# Désactiver : bash activer-auto.sh stop
DIR="$(cd "$(dirname "$0")" && pwd)"
PLIST="$HOME/Library/LaunchAgents/be.theball.apercu.plist"
LOG="$HOME/Library/Logs/theball-publication.log"
launchctl bootout "gui/$(id -u)" "$PLIST" 2>/dev/null
if [ "$1" = "stop" ]; then rm -f "$PLIST"; echo "Publication automatique désactivée."; exit 0; fi
mkdir -p "$HOME/Library/LaunchAgents" "$HOME/Library/Logs"
cat > "$PLIST" <<PL
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0"><dict>
  <key>Label</key><string>be.theball.apercu</string>
  <key>ProgramArguments</key><array>
    <string>/bin/bash</string><string>-c</string>
    <string>sleep 5; /bin/bash "$DIR/publier.sh" "Mise à jour automatique"</string>
  </array>
  <key>WatchPaths</key><array><string>$DIR</string><string>$DIR/index.html</string></array>
  <key>StartInterval</key><integer>600</integer>
  <key>RunAtLoad</key><true/>
  <key>EnvironmentVariables</key><dict>
    <key>PATH</key><string>/opt/homebrew/bin:/usr/local/bin:/usr/bin:/bin</string>
    <key>GIT_TERMINAL_PROMPT</key><string>0</string>
  </dict>
  <key>StandardOutPath</key><string>$LOG</string>
  <key>StandardErrorPath</key><string>$LOG</string>
</dict></plist>
PL
launchctl bootstrap "gui/$(id -u)" "$PLIST" && echo "Publication automatique activée."
