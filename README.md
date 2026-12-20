# Dotfiles

This repository contains my personal dotfiles

## Pre-requirement

* git
* zsh
* shell set to zsh

## Installation

Run the boostrap script to start the installation

```shell
./bootstrap.sh
```

This will:

* download chezmoi
* run chezmoi init
  * create the configuration (interactive)

## Usage

* Update files in `dotfiles` repo
* run `chst` (or `chezmoi status`) to check if we are up-to-date
* run `chd` (or `chezmoi diff`) to see the diff between working tree and home directory
* run `cha` (or `chezmoi apply`) to apply the changes to your home directory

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
