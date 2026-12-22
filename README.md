# Dotfiles managed by VCSH

## Requirements

* `git`
* `vcsh`
* `mr`

## Bootstrap

```sh
vcsh clone -b config-mr https://github.com/memoselyk/mr_dotfiles.git config-mr
```

New clones automatically restrict subsequent fetches to the checked-out branch
and its sibling branch pattern. To repair the policy of an existing repository:

```sh
mr -c "$HOME/.mrconfig" -d "$HOME/.config/vcsh/repo.d/config-mr.git" fixFetchPolicy
```

The action uses the current branch and sibling pattern; it does not remove
existing remote-tracking refs. Subsequent fetches prune stale refs according
to the configured refspecs. `mr update` does not repair an existing policy.

## Adding existing repos

Create config with proper `checkout` in `.config/mr/available.d/<name>.vcsh`.
Add a symlink to in config if required

```
cd .config/mr/config.d
ln -s ../available.d/<name>.vcsh
```

## Testing on docker

The following commands can be used to test a fresh setup on an ubuntu system

```
docker build -t vcsh-home-test .
docker run -ti vcsh-home-test
```

### Lossely based on

* https://github.com/jwhitley/vcsh-root
* https://github.com/vdemeester/vcsh-home/tree/master
* https://github.com/DancingQuanta/vcsh-config
