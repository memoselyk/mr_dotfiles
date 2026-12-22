# Set the branches fetched by a vcsh repository without modifying existing refs.
configure_vcsh_fetch() (
    repo=$1
    shift
    seen=
    for ref in "$@"; do
        case " $seen " in
            *" $ref "*) ;;
            *) set -- "$@" "$ref"; seen="$seen $ref" ;;
        esac
        shift
    done
    vcsh "$repo" remote set-branches origin "$@"
)

# Repair the fetch policy explicitly, retaining the current branch.
fix_vcsh_fetch() (
    repo=$1
    shift
    branch=$(vcsh "$repo" symbolic-ref --quiet --short HEAD) || return
    configure_vcsh_fetch "$repo" "$branch" "$@" &&
    vcsh "$repo" config remote.origin.tagOpt --no-tags &&
    vcsh "$repo" config remote.origin.prune true
)

fix_config_mr_fetch() {
    fix_vcsh_fetch config-mr '*-mr'
}

