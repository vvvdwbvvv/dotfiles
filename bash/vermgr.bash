[[ -n ${__VERMGR_LOADED-} ]] && return
__VERMGR_LOADED=1

[[ -s $NVM_DIR/nvm.sh ]] && . "$NVM_DIR/nvm.sh"
[[ -s $NVM_DIR/bash_completion ]] && . "$NVM_DIR/bash_completion"

if ((BASH_VERSINFO[0] >= 4)) && [[ -s $SDKMAN_DIR/bin/sdkman-init.sh ]]; then
  . "$SDKMAN_DIR/bin/sdkman-init.sh"
fi

[[ -s $GVM_ROOT/scripts/gvm ]] && . "$GVM_ROOT/scripts/gvm"
