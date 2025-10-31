# File: ~/important/terminalcustom/make_bg_profiles.sh
# -------------------------------------------------
#!/bin/zsh
# Run once: chmod +x ~/important/terminalcustom/make_bg_profiles.sh

BG_FOLDER="$HOME/important/terminalcustom/backgrounds"
BASE_PROFILE="WeebBase"      # <-- create this profile manually first
PREFIX="WeebBG_"             # generated profiles will be named WeebBG_001, …

# 1. Create a clean base profile (do this manually once in Terminal → Settings → Profiles)
#    – Background → Image → pick any image (will be overwritten)
#    – Name it exactly "WeebBase"
#    – Export it (optional) so we can duplicate it

# Find the base profile ID
BASE_ID=$(osascript -e "
tell application \"Terminal\"
  repeat with p in profiles
    if name of p is \"$BASE_PROFILE\" then return id of p
  end repeat
end tell
")

[[ -z "$BASE_ID" ]] && { print "Base profile '$BASE_PROFILE' not found!"; exit 1; }

# 2. Remove old generated profiles
osascript -e "
tell application \"Terminal\"
  repeat with p in profiles
    if name of p starts with \"$PREFIX\" then delete p
  end repeat
end tell
" >/dev/null 2>&1

# 3. Create a profile for every image
i=1
for img in "$BG_FOLDER"/*.(jpg|jpeg|png|gif)(N); do
  [[ -f "$img" ]] || continue
  name="${PREFIX}$(printf "%03d" $i)"
  osascript <<EOF >/dev/null
tell application "Terminal"
  duplicate profile id $BASE_ID to end
  set name of last profile to "$name"
  set background image of last profile to POSIX file "$img"
end tell
EOF
  ((i++))
done

print "Created $((i-1)) background profiles."