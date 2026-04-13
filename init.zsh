(( ${+commands[atuin]} )) && () {

  local command=${commands[atuin]}

  local initfile=$1/init.cache.zsh
  if [[ ! -e $initfile || $initfile -ot $command ]]; then
    $command init zsh >| $initfile
    print -u2 -PR "* Detected a new version of 'atuin'. Regenerated init cache."
  fi
  source $initfile
} ${0:h}
