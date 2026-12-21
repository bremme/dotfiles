# Dotfiles

This repository contains my personal dotfiles managed by `chezmoi`.

## Pre-requirement

* git
* zsh
* shell set to zsh

## Installation

Run the boostrap script to start the installation:

```shell
./bootstrap.sh
```

This will:

* download `chezmoi`
* run `chezmoi init`
  * create the configuration (interactive)

## Usage

The normal workflow looks like this:

```shell
# Check status
chezmoi status  # or use the alias `chst`
# Show the diff
chezmoi diff    # or use the alias `chd`
# Apply the changes
chezmoi apply   # or use the alias `cha`
```

If you edit a destination file (the actual file in your home directory) there are a couple options to get the change into the source:

```shell
# Re-add the modified file -> use for non-templated files, copies destination to source
chezmoi re-add <file-in-home-dir>
# Three way merge destination, source and target state -> use for templates
chezmoi merge <file-in-home-dir>
```

Alternatively you can just look at the diff and manually add the changes to the source.

## Development

### Add packages

Add the required packages to `.chezmoidata.yaml`

### Executing templates

```shell
# Test a template 
chezmoi execute-template \
  --override-data '{"chezmoi":{"os":"linux","arch":"arm","osRelease":{"id":"raspbian","idLike":"lala"}}}' \
  -f chezmoi/.chezmoiscripts/run_onchange_after_update-packages.sh.tmpl
```

#### Test per role

Roles are `base` < `server` < `workstation` (`roleLevel` 0/1/2). Use `--override-data` to render a template as a given role without touching your real config:

#### Test packages template

```shell
# Mise config.toml
chezmoi execute-template \
  --override-data '{"role":"server","roleLevel":1,"roleLevels":{"base":0,"server":1,"workstation":2},"headless":true,"work":false}' \
  -f chezmoi/dot_config/mise/config.toml.tmpl

# MacOS Brewfile
chezmoi execute-template --source chezmoi \
  --override-data '{"role":"workstation","roleLevel":2,"roleLevels":{"base":0,"server":1,"workstation":2},"headless":false,"work":false}' \
  -f chezmoi/dot_dotfiles.Brewfile.tmpl
```

#### Test .chezmoiignore template

```shell
chezmoi execute-template --source chezmoi \
  --override-data '{"role":"workstation","roleLevel":2,"roleLevels":{"base":0,"server":1,"workstation":2},"headless":false,"work":false}' \
  -f chezmoi/.chezmoiignore
```
