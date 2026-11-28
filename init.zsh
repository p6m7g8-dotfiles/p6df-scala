# shellcheck shell=bash
######################################################################
#<
#
# Function: p6df::modules::scala::deps()
#
#>
######################################################################
p6df::modules::scala::deps() {
  ModuleDeps=(
    p6m7g8-dotfiles/p6common
    scalaenv/scalaenv
  )
}

######################################################################
#<
#
# Function: p6df::modules::scala::langmgr::init()
#
#  Environment:	 P6_DFZ_SRC_DIR
#>
######################################################################
p6df::modules::scala::langmgr::init() {

  p6df::core::lang::mgr::init "$P6_DFZ_SRC_DIR/scalaenv/scalaenv" "scala"

  p6_return_void
}

######################################################################
#<
#
# Function: p6df::modules::scala::langs()
#
#>
######################################################################
p6df::modules::scala::langs() {


  local latest
  latest=$(p6df::modules::scala::scalaenv::latest)
  # nuke the old one
  local previous=$(p6df::modules::scala::scalaenv::latest::installed)
  if [[ -n "$previous" && "$previous" != "$latest" ]]; then
    scalaenv uninstall -f "$previous"
  fi
  scalaenv install -f "$latest"
  scalaenv global "$latest"
  scalaenv rehash

  p6_return_void
}

######################################################################
#<
#
# Function: str str = p6df::modules::scala::prompt::lang()
#
#  Returns:
#	str - str
#
#>
######################################################################
p6df::modules::scala::prompt::lang() {

  local str
  str=$(p6df::core::lang::prompt::lang \
    "scala" \
    "scalaenv version-name 2>/dev/null | p6_filter_strip_scala3_prefix" \
    "scala -nc -version 2>&1 | p6_filter_column_pluck 5"
  )

  p6_return_str "$str"
}

######################################################################
#<
#
# Function: words scala = p6df::modules::scala::prompt::env()
#
#  Returns:
#	words - scala
#
#  Environment:	 SCALAENV_ROOT
#>
######################################################################
p6df::modules::scala::prompt::env() {

  p6_return_words 'scala' '$SCALAENV_ROOT'
}
