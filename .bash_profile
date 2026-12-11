# .bash_profile

# bash reads this file instead of .profile on login, so load both
[ -f "$HOME/.profile" ] && . "$HOME/.profile"
[ -f "$HOME/.bashrc" ] && . "$HOME/.bashrc"
