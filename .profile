export PATH="$HOME/.npm-global/bin:$PATH"
export PATH="$HOME/.local/bin:$PATH"

export TERMINAL=kitty
export EDITOR=/usr/bin/nvim
export VISUAL="$EDITOR"
export LESS="-R -i"
export XDG_CONFIG_HOME="$HOME/.config"
export _JAVA_OPTIONS="-Dawt.useSystemAAFontSettings=on -Dswing.aatext=true -Dsun.java2d.xrender=true -Dsun.java2d.uiScale.enabled=true -Dsun.java2d.uiScale='2.0' -Djava.awt.headless=false"

[ -f "$HOME/.cargo/env" ] && . "$HOME/.cargo/env"
