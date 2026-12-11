#!/usr/bin/env zsh
source "${PROMPT_BUILDER:?set PROMPT_BUILDER to a zpm-zsh/prompt-builder checkout}/ci/harness.zsh"

load_plugin colors

unset IN_NIX_SHELL name
load_plugin pr-nix-shell

run_hooks
assert_eq '' "$pr_nix_shell" 'hidden outside nix-shell'

export IN_NIX_SHELL=impure
run_hooks
assert_match 'nix-shell' "$(plain "$pr_nix_shell")" 'fallback label without $name'
assert_match '^ ' "$(plain "$pr_nix_shell")" 'starts with one space'

export name=myenv
run_hooks
assert_match 'myenv' "$(plain "$pr_nix_shell")" 'exported $name is shown'

export IN_NIX_SHELL=impure
run_hooks
assert_match 'myenv' "$(plain "$pr_nix_shell")" 'impure shell is shown'

PR_NIX_SHELL_SYMBOL='%'
name='a%b'
run_hooks
assert_match 'a%b' "$(plain "$pr_nix_shell")" 'literal % is shown'
assert_match '^ %' "$(plain "$pr_nix_shell")" 'symbol set after load takes effect'
PR_NIX_SHELL_SYMBOL=X

unset name
typeset +x name
name=local
run_hooks
assert_match 'nix-shell' "$(plain "$pr_nix_shell")" 'non-exported name ignored'

unset IN_NIX_SHELL
run_hooks
assert_eq '' "$pr_nix_shell" 'hidden again after leaving'

harness_finish
