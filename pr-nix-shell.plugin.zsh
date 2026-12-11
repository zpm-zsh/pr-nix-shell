#!/usr/bin/env zsh

0="${${ZERO:-${0:#$ZSH_ARGZERO}}:-${(%):-%N}}"
0="${${(M)0:#/*}:-$PWD/$0}"

if (( $+functions[zpm] )); then zpm load zpm-zsh/colors; fi

: ${PR_NIX_SHELL_SYMBOL:=''}

typeset -g pr_nix_shell=''

function _pr_nix_shell() {
  pr_nix_shell=''

  [[ -n "$IN_NIX_SHELL" ]] || return 0

  local color=${c[yellow]}
  [[ $IN_NIX_SHELL == pure ]] && color=${c[blue]}

  # nix-shell exports $name; a plain shell variable of that name is not a nix-shell.
  local label=nix-shell
  [[ ${parameters[name]} == *export* && -n "$name" ]] && label=$name

  pr_nix_shell=" %{${color}${c[bold]}%}${PR_NIX_SHELL_SYMBOL//\%/%%}%{${c[reset]}%} %{${color}${c[bold]}%}${label//\%/%%}%{${c[reset]}%}"
}

autoload -Uz add-zsh-hook
add-zsh-hook precmd _pr_nix_shell
_pr_nix_shell
