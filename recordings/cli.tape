# Records the raw CLI take. Needs Docker running and a conda environment named "ersilia".
# Run from the repository root: vhs recordings/cli.tape
# Then cut the take to under 20 seconds: bash recordings/cli-cut.sh recordings/cli-raw.mp4
Output recordings/cli-raw.mp4
Set Shell "bash"
Set FontFamily "Menlo"
Set FontSize 21
Set Width 1600
Set Height 900
Set Padding 44
Set TypingSpeed 45ms
Set PlaybackSpeed 1.5
Set Theme { "name": "demo", "black": "#101214", "red": "#f87248", "green": "#7fd49b", "yellow": "#f2c36b", "blue": "#8ab4f8", "magenta": "#c9a0dc", "cyan": "#7fd4d4", "white": "#f2f2f0", "brightBlack": "#8b9095", "brightRed": "#f87248", "brightGreen": "#7fd49b", "brightYellow": "#f2c36b", "brightBlue": "#8ab4f8", "brightMagenta": "#c9a0dc", "brightCyan": "#7fd4d4", "brightWhite": "#ffffff", "background": "#101214", "foreground": "#f2f2f0", "selection": "#3a3d40", "cursor": "#f87248" }

Hide
Type `conda activate ersilia; cd $(mktemp -d); PS1='$ '; ersilia delete eos4e40 >/dev/null 2>&1; clear`
Enter
Sleep 8s
Show

Type "ersilia fetch eos4e40"
Sleep 400ms
Enter
Wait+Screen@180s /Serve it with/
Sleep 2.5s

Ctrl+L
Type "ersilia serve eos4e40"
Sleep 400ms
Enter
Wait+Screen@90s /stop it with/
Sleep 4s

Ctrl+L
Type "ersilia example -n 5 -f my_input.csv"
Sleep 400ms
Enter
Wait+Screen@60s /Examples written/
Sleep 1.5s

Type "ersilia run -i my_input.csv -o my_output.csv"
Sleep 400ms
Enter
Wait+Screen@180s /Output written/
Sleep 1.5s

Type "cut -d, -f2,3 my_output.csv"
Sleep 400ms
Enter
Sleep 5s

Type "ersilia close"
Sleep 400ms
Enter
Wait+Screen@90s /closed/
Sleep 3s
