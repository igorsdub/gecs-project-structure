#!/usr/bin/bash
# Plots word counts of text files as a histogram in commmand line using YouPlot.
# Usage: bash scripts/plot_counts.sh <filename>
# Example: bash scripts/plot_counts.sh counts/dracula.dat

if [ "$#" -ne 1 ]; then
    echo "Usage: $0 <filename>"
    exit 1
fi

FILENAME=$1

if [ ! -f "$FILENAME" ]; then
    echo "File not found!"
    exit 1
fi

head -n 20 "$FILENAME" | sort -n | awk '
{
    label = $2
    value = $1 + 0
    labels[NR] = label
    values[NR] = value
    if (value > max) {
        max = value
    }
}
END {
    width = 50
    printf "%s\n", FILENAME
    for (i = 1; i <= NR; i++) {
        barlen = (max > 0) ? int((values[i] / max) * width + 0.5) : 0
        bar = ""
        for (j = 0; j < barlen; j++) {
            bar = bar "#"
        }
        count = sprintf("%s", values[i])
        spacer = ""
        for (j = 0; j < barlen; j++) {
            spacer = spacer " "
        }
        printf "%-20s %s\n", spacer, count
        printf "%-20s | %-50s\n", labels[i], bar
    }
}' FILENAME="$FILENAME"
