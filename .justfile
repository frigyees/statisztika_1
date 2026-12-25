out := "statisztika_1.pdf"
flags := "--root . --font-path fonts"

# Compile the notes
build:
    typst compile {{flags}} main.typ {{out}}

# Recompile on every change
watch:
    typst watch {{flags}} main.typ {{out}}
