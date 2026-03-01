for cmd in zsh git tmux tree bat eza yazi nvim nmap docker kubectl kubectx kubens aws starship zoxide atuin mise; do
  printf "%-15s" "$cmd"
  command -v $cmd >/dev/null && echo "✔ installed" || echo "✘ missing"
done
