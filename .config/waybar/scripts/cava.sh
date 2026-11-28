
#!/usr/bin/env bash

CONFIG="$HOME/.config/cava/config"

while true; do
    if ! playerctl status 2>/dev/null | grep -q '^Playing$'; then
        sleep 2
        continue
    fi

    cava -p "$CONFIG" 2>/dev/null | while IFS= read -r frame; do
        IFS=';' read -ra values <<< "$frame"

        bars=""
        symbols=(" " "▁" "▂" "▃" "▄" "▅" "▆" "█")

        for value in "${values[@]}"; do
            level=$((value * 8 / 1000))
            (( level > 7 )) && level=7
            (( level < 0 )) && level=0
            bars+="${symbols[$((level + 1))]}"
        done

        printf '{"text":"%s"}\n' "$bars"
    done

    sleep 1
done

