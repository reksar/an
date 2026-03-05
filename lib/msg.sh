# Formatted user log messages.

[[ `type -t ft` != function ]] \
  && . "$(cd "$(dirname $BASH_SOURCE[0])" && pwd)/ft.sh"


# See `ft.sh` for style and color definitions.
declare -A msg__ft_settings=()

msg__ft_settings["INFO"]="local PREFIX='[INFO]'"
msg__ft_settings["INFO"]+=";local PREFIX_COLOR='norm black white'"
msg__ft_settings["INFO"]+=";local MSG_COLOR='norm iwhite norm'"

msg__ft_settings["OK"]="local PREFIX='[OK]'"
msg__ft_settings["OK"]+=";local PREFIX_COLOR='norm black igreen'"
msg__ft_settings["OK"]+=";local MSG_COLOR='norm green norm'"

msg__ft_settings["WARN"]="local PREFIX='[WARN]'"
msg__ft_settings["WARN"]+=";local PREFIX_COLOR='norm black yellow'"
msg__ft_settings["WARN"]+=";local MSG_COLOR='norm yellow norm'"

msg__ft_settings["ERR"]="local PREFIX='[ERR]'"
msg__ft_settings["ERR"]+=";local PREFIX_COLOR='norm black ired'"
msg__ft_settings["ERR"]+=";local MSG_COLOR='norm red norm'"


msg__show() {

  # The first arg is required and must be the msg type: INFO, OK, WARN, ERR.
  local msg_type=$1

  # All remaining args starting from the second $MSG_START are parts of the
  # message $msg. When only 1 arg is passed, the $msg will be empty and only
  # the prefix will be shown.
  local MSG_START=2

  # The $last arg can be "...". In this case, it will not be appended to $msg
  # and no EOL will be added after the message.
  local last="${@:$#:1}"

  # Must set local vars: $PREFIX, $PREFIX_COLOR, $MSG_COLOR.
  local settings=${msg__ft_settings[$msg_type]}
  eval $settings

  # Show the prefix. No EOL! You can set the $msg_title to provide more
  # information, e.g. name of a script where the message function is called.
  ftn $PREFIX_COLOR "$PREFIX${msg_title:-}"

  [[ $# -lt $MSG_START ]] && echo && return

  # Arg overcount after the $MSG_START. Must be >= 0!
  local overcount=$(($# - $MSG_START))

  # Join the msg args.
  local msg=""
  local arg=""
  for arg in ${@:$MSG_START:$overcount}
  do
    local msg+=" $arg"
  done

  [[ "$last" == "..." ]] && {
    # When the last arg is "...", do not append it and EOL to the $msg.
    local ft=ftn
  } || {
    local ft=ft
    local msg+=" $last"
  }

  # Show message.
  $ft $MSG_COLOR "$msg"
}


INFO() {
  msg__show INFO $@
}


OK() {
  msg__show OK $@
}


WARN() {
  msg__show WARN $@
}


ERR() {
  msg__show ERR $@ >&2
}
