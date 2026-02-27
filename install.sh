#!/usr/bin/env bash

main() { # --- main logic ---
  local script_path="$(readlink -f "$0")"
  local script_dir="$(dirname "$script_path")"

  local install_cmd="cp -rf"

  local level="system"
  if [ "$level" == "user" ]; then
    local install_path="$HOME/.local/bin"
  fi
  if [ "$level" == "system" ]; then
    local install_path="/usr/bin"
    install_cmd="sudo $install_cmd"
  fi
  [[ -d "$install_path" ]] || mkdir -p "$install_path" # <- create if not exist
  $install_cmd $script_dir/src/dotfiles $install_path &&
    {
      echo "install sucess."
      echo "$install_path"
    } ||
    echo "install fails"
  # echo "install level: $level"
  # echo "install path: $install_path"

}

# --- call main ---
main
