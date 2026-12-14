{{- /* Each chezmoi script runs in its own process, so PATH changes made by the installer script don't carry over. */ -}}
{{- if eq .chezmoi.os "darwin" }}
# Homebrew may have just been installed and not be on PATH yet
if ! command -v brew &> /dev/null; then
  for brew_bin in /opt/homebrew/bin/brew /usr/local/bin/brew; do
    [ -x "$brew_bin" ] && eval "$("$brew_bin" shellenv)" && break
  done
fi
{{- else if eq .chezmoi.os "linux" }}
# mise.run installs to ~/.local/bin, which may not be on PATH yet
export PATH="$HOME/.local/bin:$PATH"
{{- end }}
