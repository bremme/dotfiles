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

## Testing

```shell
# Test a template 
chezmoi execute-template \
  --override-data '{"chezmoi":{"os":"linux","arch":"arm","osRelease":{"id":"raspbian","idLike":"lala"}}}' \
  -f chezmoi/.chezmoiscripts/run_onchange_after_update-packages.sh.tmpl
```