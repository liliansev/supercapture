#!/bin/bash
# Installation autonome par téléchargement, ou depuis install.sh après compilation.
# SUPERCAPTURE_INSTALL_DIR choisit un dossier existant et désactive le lancement.
set -euo pipefail

fail() { echo "SuperCapture : $1" >&2; exit 1; }

# Restaurer les deux noms à leur place en cas d'interruption, même si les deux existaient.
cleanup() {
  if [[ -n "$incoming" ]]; then
    if [[ "$installed" == 0 ]]; then
      if [[ "$moving" == 1 && ! -e "$incoming/SuperCapture.app" && -d "$app" && ! -L "$app" ]]; then
        mv "$app" "$incoming/failed" || echo "Impossible de retirer la nouvelle copie." >&2
      fi
      if [[ -d "$incoming/previous" && ! -e "$app" && ! -L "$app" ]]; then
        mv "$incoming/previous" "$app" || echo "Copie conservée dans $incoming" >&2
      fi
      if [[ -d "$incoming/legacy" && ! -e "$legacy" && ! -L "$legacy" ]]; then
        mv "$incoming/legacy" "$legacy" || echo "Copie conservée dans $incoming" >&2
      fi
    fi
    if [[ "$installed" == 1 || ( ! -e "$incoming/previous" && ! -e "$incoming/legacy" ) ]]; then
      rm -rf "$incoming"
    fi
  fi
  if [[ "$mounted" == 1 ]]; then
    hdiutil detach -quiet "$work/disk" || { echo "Éjectez le disque SuperCapture dans le Finder." >&2; return; }
  fi
  rm -rf "$work"
}

check_destination() {
  local target executable
  for target in "$app" "$legacy"; do
    [[ ! -L "$target" ]] || fail "La destination est un lien. Rien n’a été remplacé."
    [[ -e "$target" ]] || continue
    [[ -d "$target" && "$(plutil -extract CFBundleIdentifier raw -o - "$target/Contents/Info.plist" 2>/dev/null)" == "$bundle" ]] ||
      fail "Une autre app porte déjà ce nom. Rien n’a été remplacé."
    executable="$(plutil -extract CFBundleExecutable raw -o - "$target/Contents/Info.plist")"
    [[ "$executable" == SuperCapture || "$executable" == Declic ]] || fail "Exécutable inconnu. Rien n’a été remplacé."
    # Ne jamais quitter l’app pour l’utilisateur. Une simple lecture du fichier ne suffit pas.
    if /usr/sbin/lsof -t -a -c "/^$executable$/" -d txt "$target/Contents/MacOS/$executable" >/dev/null 2>&1; then
      fail "Quittez SuperCapture ou sa version précédente dans la barre des menus, puis relancez cette commande."
    fi
  done
}

download() {
  local release="https://github.com/liliansev/supercapture/releases/latest/download"
  local file expected actual
  echo "Téléchargement de SuperCapture…"
  for file in SuperCapture.dmg SuperCapture.dmg.sha256; do
    curl -fsSL --proto '=https' --retry 2 -o "$work/$file" "$release/$file" || fail "Téléchargement interrompu."
  done
  expected="$(awk 'NR == 1 && $2 == "SuperCapture.dmg" {print $1}' "$work/SuperCapture.dmg.sha256")"
  actual="$(shasum -a 256 "$work/SuperCapture.dmg" | cut -d ' ' -f 1)"
  [[ "$expected" == "$actual" && ${#expected} == 64 ]] || fail "La somme SHA-256 ne correspond pas. Installation annulée."
  hdiutil attach -quiet -readonly -nobrowse -mountpoint "$work/disk" "$work/SuperCapture.dmg" </dev/null
  mounted=1
}

main() {
  local folder="$1" source="${2:-}" version
  # Les deux noms partagent le même conteneur depuis le changement de nom.
  bundle="fr.liliansevoumian.declic"
  [[ "$(uname -s)" == Darwin ]] || fail "Il faut un Mac."
  version="$(sw_vers -productVersion)"
  (( ${version%%.*} >= 26 )) || fail "Il faut macOS 26 ou plus récent. Ce Mac utilise macOS $version."
  [[ -d "$folder" && -w "$folder" ]] || fail "Choisissez un dossier accessible avec SUPERCAPTURE_INSTALL_DIR."
  folder="$(cd "$folder" && pwd -P)"
  app="$folder/SuperCapture.app"
  legacy="$folder/Déclic.app"
  check_destination
  incoming=""
  moving=0
  installed=0
  mounted=0
  work="$(mktemp -d)"
  trap cleanup EXIT
  trap 'exit 1' INT TERM HUP

  if [[ -z "$source" ]]; then
    download
    source="$work/disk/SuperCapture.app"
  fi
  incoming="$(mktemp -d "$folder/.supercapture.XXXXXXXX")"
  [[ -d "$source" && ! -L "$source" ]] || fail "App introuvable."
  ditto "$source" "$incoming/SuperCapture.app"
  codesign --verify --deep --strict --all-architectures "$incoming/SuperCapture.app" || fail "Signature endommagée."
  [[ "$(plutil -extract CFBundleIdentifier raw -o - "$incoming/SuperCapture.app/Contents/Info.plist")" == "$bundle" ]] ||
    fail "L’application reçue n’est pas SuperCapture."
  check_destination
  if [[ -e "$legacy" ]]; then mv "$legacy" "$incoming/legacy"; fi
  if [[ -e "$app" ]]; then mv "$app" "$incoming/previous"; fi
  moving=1
  mv "$incoming/SuperCapture.app" "$app"
  codesign --verify --deep --strict --all-architectures "$app"
  if [[ -z "${SUPERCAPTURE_INSTALL_DIR:-}" ]]; then
    open "$app" || fail "Impossible d’ouvrir SuperCapture. Consultez le guide de première ouverture."
  fi
  installed=1
  echo "SuperCapture est installée dans $folder."
}

# Dernière ligne uniquement pour que le téléchargement interrompu ne lance rien.
if [[ "${BASH_SOURCE[0]:-$0}" == "$0" ]]; then main "${SUPERCAPTURE_INSTALL_DIR:-/Applications}"; fi
