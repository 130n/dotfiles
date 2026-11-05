# Warn when C: (the Windows disk backing the WSL vhdx) runs low; a full C: crashes WSL.
# Checked at most every 5 minutes from the prompt hook. Threshold: CFREE_MIN_GB (default 20).
[[ -d /mnt/c ]] || return 0

zmodload zsh/datetime
autoload -Uz add-zsh-hook

_check_cfree() {
  (( EPOCHSECONDS - ${_cfree_last:-0} < 300 )) && return
  _cfree_last=$EPOCHSECONDS
  local cfree=$(df --output=avail -BG /mnt/c 2>/dev/null | tail -1 | tr -dc 0-9)
  [[ -n $cfree ]] && (( cfree < ${CFREE_MIN_GB:-20} )) &&
    print -P "%F{red}C: bara ${cfree}G ledigt - rensa innan WSL kraschar%f"
}
add-zsh-hook precmd _check_cfree
