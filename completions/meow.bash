# bash completion for meow
_meow() {
    local cur prev
    cur="${COMP_WORDS[COMP_CWORD]}"; prev="${COMP_WORDS[COMP_CWORD-1]}"
    case "$prev" in
        -c|--cat)   COMPREPLY=($(compgen -W "$(meow --names 2>/dev/null)" -- "$cur")); return ;;
        -t|--theme) COMPREPLY=($(compgen -W "$(meow --themes 2>/dev/null)" -- "$cur")); return ;;
        --color)    COMPREPLY=($(compgen -W "auto always never" -- "$cur")); return ;;
        --after)    COMPREPLY=($(compgen -c -- "$cur")); return ;;
    esac
    [[ "$cur" == -* ]] && COMPREPLY=($(compgen -W "--cat --quiet --list --names --daily --rainbow
        --theme --themes --collection --stats --no-anim --color --after --help --version" -- "$cur"))
}
complete -F _meow meow
