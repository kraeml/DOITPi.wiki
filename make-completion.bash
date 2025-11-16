_make_completion() {
    local cur prev opts
    COMPREPLY=()
    cur="${COMP_WORDS[COMP_CWORD]}"
    prev="${COMP_WORDS[COMP_CWORD-1]}"
    opts="help"

    # Falls das vorherige Wort "make" ist oder wir im ersten Argument sind
    if [[ ${prev} == make || ${cur} == make* ]]; then
        # Liste aller .md-Dateien (ohne Endung)
        local md_files=$(compgen -f -- "${cur#*-}" | grep -E '\.md$' | sed 's/\.md$//')
        local pdf_targets=$(printf "%s.pdf " ${md_files})
        local lint_targets=$(printf "lint-%s " ${md_files})
        local clean_targets=$(printf "clean-%s " ${md_files})

        # Falls der Cursor mit "l" beginnt → nur lint-Ziele
        if [[ ${cur} == l* ]]; then
            COMPREPLY=( $(compgen -W "${lint_targets}" -- ${cur}) )
        # Falls der Cursor mit "c" beginnt → nur clean-Ziele
        elif [[ ${cur} == c* ]]; then
            COMPREPLY=( $(compgen -W "${clean_targets}" -- ${cur}) )
        # Falls der Cursor mit "lint-" beginnt → lint-Ziele
        elif [[ ${cur} == lint-* ]]; then
            COMPREPLY=( $(compgen -W "${lint_targets}" -- ${cur}) )
        # Falls der Cursor mit "clean-" beginnt → clean-Ziele
        elif [[ ${cur} == clean-* ]]; then
            COMPREPLY=( $(compgen -W "${clean_targets}" -- ${cur}) )
        # Standardfall: alle Ziele anzeigen
        else
            COMPREPLY=( $(compgen -W "${pdf_targets} ${lint_targets} ${clean_targets} ${opts}" -- ${cur}) )
        fi
    fi
}

complete -F _make_completion make
