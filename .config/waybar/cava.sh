#!/usr/bin/env bash
# Audio visualizer for waybar. Prints JSON, hides itself when silent.

bars=(▁ ▂ ▃ ▄ ▅ ▆ ▇ █)
silent="▁▁▁▁▁▁▁▁▁▁"

# map digits 0-7 to block characters, drop the ; separators
dict="s/;//g;"
for i in "${!bars[@]}"; do
    dict+="s/$i/${bars[i]}/g;"
done

config_file="${XDG_RUNTIME_DIR:-/tmp}/waybar-cava-config"
cat > "$config_file" <<'CFG'
[general]
bars = 10
framerate = 30

[output]
method = raw
raw_target = /dev/stdout
data_format = ascii
ascii_max_range = 7
CFG

# kill cava when waybar reloads or this script exits
trap 'pkill -P $$' EXIT

last=""
# one long-lived sed, no forks per frame
cava -p "$config_file" | sed -u "$dict" | while IFS= read -r line; do
    if [[ "$line" == "$silent" ]]; then
        out='{"text": "", "class": "idle"}'
    else
        out="{\"text\": \"$line\", \"class\": \"active\"}"
    fi
    [[ "$out" == "$last" ]] && continue
    last="$out"
    printf '%s\n' "$out"
done
