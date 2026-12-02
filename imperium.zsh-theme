# Imperium — a standalone Zsh and Oh My Zsh theme.
autoload -Uz add-zsh-hook
zmodload zsh/datetime
setopt prompt_percent prompt_subst

typeset -gF _imperium_started_at=0
typeset -g _imperium_duration=''
typeset -g _imperium_clock=''
typeset -g _imperium_docker=''
typeset -gi _imperium_docker_checked=0
typeset -g _imperium_default_path='%24<...<%2~%<<'
typeset -g _imperium_path=$_imperium_default_path

_imperium_start_command() {
  _imperium_started_at=$EPOCHREALTIME
}

_imperium_update_duration() {
  if (( ${+_imperium_full_prompt} )); then
    PROMPT=$_imperium_full_prompt
    RPROMPT=$_imperium_full_rprompt
    unset _imperium_full_prompt _imperium_full_rprompt
  fi
  local LC_NUMERIC=C
  local -F elapsed
  strftime -s _imperium_clock '%H:%M'
  _imperium_duration=''
  if (( _imperium_started_at > 0 )); then
    (( elapsed = EPOCHREALTIME - _imperium_started_at ))
    _imperium_started_at=0
    if (( elapsed > 3 )); then
      printf -v _imperium_duration '%.1fs | ' "$elapsed"
    fi
  fi
}

_imperium_compact_prompt() {
  [[ $CONTEXT == start && ${IMPERIUM_TRANSIENT:-1} == 1 ]] || return 0
  typeset -g _imperium_full_prompt=$PROMPT _imperium_full_rprompt=$RPROMPT
  PROMPT='%F{179}${_imperium_arrow}%f '
  RPROMPT='%F{179}${_imperium_duration}VOX ${_imperium_clock}%f'
  zle .reset-prompt
}

_imperium_update_docker() {
  local prompt_bang=$options[promptbang]
  emulate -L zsh
  if [[ ${IMPERIUM_DOCKER:-0} != 1 ]] || (( ! $+commands[docker] || ! $+commands[timeout] )); then
    _imperium_docker=''
    _imperium_docker_checked=0
    return 0
  fi

  (( EPOCHSECONDS - _imperium_docker_checked >= 5 )) || return 0
  _imperium_docker_checked=$EPOCHSECONDS
  _imperium_docker=''
  local output context count
  local -a lines
  output=$(command timeout -k 0.1s 0.25s sh -c '
    context=$(docker context show) || exit 1
    printf "%s\n" "$context"
    if [ "$context" = default ]; then
      exec docker ps -q
    fi
    exec docker --context "$context" ps -q
  ' 2>/dev/null) || return 0
  lines=(${(f)output})
  (( ${#lines} > 0 )) || return 0
  context=$lines[1]
  count=$(( ${#lines} - 1 ))
  if [[ $context == default ]]; then
    _imperium_docker="Docker $count | "
  else
    context=${(V)context}
    context=${context//\%/%%}
    [[ $prompt_bang == on ]] && context=${context//\!/!!}
    _imperium_docker="Docker $context: $count | "
  fi
}

_imperium_update_project_path() {
  local root=$2 cwd=${PWD:A} relative label ellipsis='…'
  [[ $cwd == "$root" || $cwd == "${root%/}/"* ]] || return 0

  label=${root:t}
  if [[ $root == / ]]; then
    label=/
  elif [[ ${root:h} == ${HOME:A} ]]; then
    label="~/$label"
  fi

  if [[ $cwd != "$root" ]]; then
    relative=${cwd#"${root%/}/"}
    [[ ${IMPERIUM_ASCII:-0} == 1 ]] && ellipsis='...'
    [[ $relative == */* ]] && label="${label%/}/$ellipsis"
    label="${label%/}/${relative:t}"
  fi

  label=${(V)label}
  label=${label//\%/%%}
  if [[ $1 == on ]]; then
    label=${label//\!/!!}
  fi
  _imperium_path=$label
}

_imperium_update_git() {
  local prompt_bang=$options[promptbang]
  emulate -L zsh
  typeset -g _imperium_git=''
  _imperium_path=$_imperium_default_path
  [[ ${IMPERIUM_GIT:-1} != 0 ]] || return 0
  (( $+commands[git] )) || return 0

  local git_status line branch oid label dirty='' conflict='' operation=''
  local git_paths git_dir counts ahead=0 behind=0 stash=0 divergence=''
  git_status=$(GIT_OPTIONAL_LOCKS=0 command git -c core.fsmonitor=false -c status.showStash=true status --porcelain=v2 --branch --untracked-files=normal 2>/dev/null) || return 0

  for line in ${(f)git_status}; do
    case $line in
      ('# branch.head '*) branch=${line#\# branch.head } ;;
      ('# branch.oid '*) oid=${line#\# branch.oid } ;;
      ('# branch.ab +'<->' -'<->)
        counts=${line#\# branch.ab +}
        ahead=${counts%% *}
        behind=${counts##* -}
        ;;
      ('# stash '<->) stash=${line#\# stash } ;;
      ('u '*)
        dirty=' %F{220}*%F{229}'
        conflict=' %F{203}CONFLICT%F{229}'
        ;;
      ('1 '*|'2 '*|'? '*) dirty=' %F{220}*%F{229}' ;;
    esac
  done

  [[ -n $branch ]] || return 0
  if git_paths=$(command git rev-parse --absolute-git-dir --show-toplevel 2>/dev/null); then
    git_dir=${git_paths%%$'\n'*}
    _imperium_update_project_path "$prompt_bang" "${git_paths#*$'\n'}"
    if [[ -d $git_dir/rebase-merge || -d $git_dir/rebase-apply ]]; then
      operation=' %F{220}REBASE%F{229}'
    elif [[ -f $git_dir/MERGE_HEAD ]]; then
      operation=' %F{220}MERGE%F{229}'
    fi
  fi
  if [[ $branch == '(detached)' ]]; then
    branch="${oid[1,8]} (detached)"
  fi

  label=${(V)branch}
  if (( ${#label} > 20 )); then
    label="${label[1,17]}..."
  fi
  label=${label//\%/%%}
  if [[ $prompt_bang == on ]]; then
    label=${label//\!/!!}
  fi
  [[ $ahead != 0 ]] && divergence+=" ${_imperium_ahead}$ahead"
  [[ $behind != 0 ]] && divergence+=" ${_imperium_behind}$behind"
  [[ $stash != 0 ]] && divergence+=" stash:$stash"
  [[ -n $divergence ]] && divergence="%F{181}$divergence%F{229}"
  _imperium_git="%F{236}%K{52}${_imperium_left}%F{229} ${_imperium_standard} ${label}${divergence}${dirty}${operation}${conflict} %k%F{52}${_imperium_left}%f"
}

typeset -g _imperium_badge='✠' _imperium_cog='⚙' _imperium_standard='⚑'
typeset -g _imperium_skull='☠' _imperium_arrow='❯' _imperium_frame='└─'
typeset -g _imperium_left='>' _imperium_right='<'
typeset -g _imperium_ahead='↑' _imperium_behind='↓'
if [[ ${IMPERIUM_POWERLINE:-1} == 1 ]]; then
  _imperium_left=$'\uE0B0' _imperium_right=$'\uE0B2'
fi
if [[ ${IMPERIUM_ASCII:-0} == 1 ]]; then
  _imperium_badge='+' _imperium_cog='+' _imperium_standard='git'
  _imperium_skull='!' _imperium_arrow='>' _imperium_frame='+-'
  _imperium_left='>' _imperium_right='<'
  _imperium_ahead='+' _imperium_behind='-'
fi

typeset -g _imperium_directory_end="%k%F{236}${_imperium_left}"

typeset -g _imperium_host='%m'
if [[ -n ${SSH_CONNECTION:-}${SSH_TTY:-}${SSH_CLIENT:-} ]]; then
  _imperium_host='%F{179}%m'
fi

typeset -g _imperium_root=''
if (( EUID == 0 )); then
  _imperium_root=' %F{203}%BROOT%b'
fi

PROMPT='%K{179}%F{233}%B ${_imperium_badge} IMPERIUM %b%F{179}%K{88}${_imperium_left}%F{230} %n@${_imperium_host}${_imperium_root} %F{88}%K{236}${_imperium_left}%F{255} ${_imperium_cog} ${_imperium_path} %F{236}${_imperium_git:-${_imperium_directory_end}}%k%f
%F{240}${_imperium_frame}%f %(?.%F{179}.%F{203})%B${_imperium_arrow}%b%f '
RPROMPT='%(?..%F{88}${_imperium_right}%K{88}%F{230} ${_imperium_skull} EXCOMMUNICATUS %? %k)%F{236}${_imperium_right}%K{236}%F{179} ${_imperium_docker}${_imperium_duration}VOX ${_imperium_clock} %k%f'
unset _imperium_full_prompt _imperium_full_rprompt

add-zsh-hook preexec _imperium_start_command
add-zsh-hook precmd _imperium_update_duration
add-zsh-hook precmd _imperium_update_git
add-zsh-hook precmd _imperium_update_docker

if [[ -o interactive ]]; then
  autoload -Uz add-zle-hook-widget
  add-zle-hook-widget line-finish _imperium_compact_prompt
fi
