# Formatting messages.
#
# Usage:
#
#  ft <emphasis> <foreground> <background> "<message>"
#
# Examples:
#
#  ft norm norm norm "Default text formatting"
#  ft bold red norm "Bold red text on the default background"
#
# NOTE: the `ftn` is the same as `ft` but without the EOL.
# NOTE: the "i" prefix before color means "intensive", i.e. bright.

set -u
set -o pipefail

ft__ON="\033["
ft__OFF="${ft__ON}0m"

declare -A ft__foreground
ft__foreground["norm"]=39
ft__foreground["black"]=30
ft__foreground["red"]=31
ft__foreground["green"]=32
ft__foreground["yellow"]=33
ft__foreground["blue"]=34
ft__foreground["purple"]=35
ft__foreground["cyan"]=36
ft__foreground["white"]=37
ft__foreground["ired"]=91
ft__foreground["igreen"]=92
ft__foreground["iyellow"]=93
ft__foreground["iblue"]=94
ft__foreground["ipurple"]=95
ft__foreground["icyan"]=96
ft__foreground["iwhite"]=97

declare -A ft__background
ft__background["norm"]=49
ft__background["black"]=40
ft__background["red"]=41
ft__background["green"]=42
ft__background["yellow"]=43
ft__background["blue"]=44
ft__background["purple"]=45
ft__background["cyan"]=46
ft__background["white"]=47
ft__background["iblack"]=100
ft__background["ired"]=101
ft__background["igreen"]=102
ft__background["iyellow"]=103
ft__background["iblue"]=104
ft__background["ipurple"]=105
ft__background["icyan"]=106
ft__background["iwhite"]=107

declare -A ft__emphasis
ft__emphasis["norm"]=0
ft__emphasis["bold"]=1
ft__emphasis["italic"]=3
ft__emphasis["underline"]=4
ft__emphasis["blink"]=5
ft__emphasis["reverse"]=7


ft_style() {
  local emphasis=${ft__emphasis[$1]}
  local foreground=${ft__foreground[$2]}
  local background=${ft__background[$3]}
  local line=$4
  echo "${ft__ON}${emphasis};${foreground};${background}m${line}${ft__OFF}"
}


ft() {
  echo -e `ft_style $1 $2 $3 "$4"`
}


ftn() {
  echo -en `ft_style $1 $2 $3 "$4"`
}
