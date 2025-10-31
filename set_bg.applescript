on run(args)
tell application "Terminal"
set imagePath to item 1 of args
set allWindows to every window
repeat with aWindow in allWindows
set allTabs to every tab of aWindow
repeat with aTab in allTabs
try
set background image of current settings of aTab to POSIX file imagePath
end try
end repeat
end repeat
end tell
end run