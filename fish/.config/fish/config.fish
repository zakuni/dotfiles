# The following lines were added by Docker Desktop to add commands to your PATH.
export PATH="$PATH:/Users/zakuni/.docker/bin"
# End of Docker Desktop section.

test -e {$HOME}/.iterm2_shell_integration.fish ; and source {$HOME}/.iterm2_shell_integration.fish

set -g fish_user_paths "/usr/local/sbin" $fish_user_paths
fish_add_path /usr/local/opt/mongodb-community@4.0/bin

string match -q "$TERM_PROGRAM" "kiro"; and . (kiro --locate-shell-integration-path fish)
