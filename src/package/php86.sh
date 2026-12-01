#!/bin/bash

version="8.6"
phpKey="php$version"

function pkg::php86::is_installed {
  command -v "$phpKey" >/dev/null 2>&1 && return 0 || return 1
}

function pkg::php86::install {
  install_php "8.6"

  pkg::installed_message "PHP $version"
}

function pkg::php86::remove {
  remove_php "php8.6"
}



#function boot_xdebug {
#  local ini=$(cat )
#  cp "" "/etc/php/$version/mods-available/xdebug.ini"
#}
