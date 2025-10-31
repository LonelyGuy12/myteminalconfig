# File: ~/important/terminalcustom/setup_weeb_profiles.sh
# Run: chmod +x this_file && ./this_file
#!/bin/zsh

BG_FOLDER="$HOME/important/terminalcustom/backgrounds"
BASE_PROFILE="WeebBase"
PREFIX="WeebBG_"

echo "=== Weeb Terminal Setup ==="

# Check for base profile
BASE_ID=$(osascript -e "
tell application \"Terminal\"
  repeat with p in profiles
    if name of p is \"$BASE_PROFILE\" then return id of p
  end repeat
end tell" 2>/dev/null)

if [[ -z "$BASE_ID" ]]; then
    echo "❌ ERROR: Base profile '$BASE_PROFILE' not found!"
    echo "  1. Open Terminal → Settings → Profiles"
    echo "  2. Click + → duplicate any profile"
    echo "  3. Rename to EXACTLY: '$BASE_PROFILE'"
    echo "  4. Window → Background → check 'Image'"
    echo "  5. Pick any image, set Blend to 0.6"
    echo "  6. Close Settings, then re-run this script"
    exit 1
fi

echo "✅ Base profile found: $BASE_PROFILE"

# Remove old generated profiles
echo "🗑️  Cleaning old profiles..."
osascript -e "
tell application \"Terminal\"
  repeat with p in profiles
    if name of p starts with \"$PREFIX\" then delete p
  end repeat
end tell" >/dev/null 2>&1

# Create profiles for each image
echo "🎨 Creating profiles for images..."
count=0
for img in "$BG_FOLDER"/*.{jpg,jpeg,png,gif}(N); do
    [[ -f "$img" ]] || continue
    name="${PREFIX}$(printf "%03d" $((count + 1)))"
    
    osascript <<EOF >/dev/null 2>&1
tell application "Terminal"
  duplicate profile id $BASE_ID to end
  set name of last profile to "$name"
  set background image of last profile to POSIX file "$img"
end tell
EOF
    
    echo "  ✓ Created: $name → $img"
    ((count++))
done

echo "✅ Setup complete! Created $count background profiles."
echo ""
echo "🔄 Now restart Terminal or run: source ~/.zshrc"
echo "📱 New tabs will inherit random backgrounds every $INTERVAL seconds"