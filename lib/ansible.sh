anroot="$(cd "$(dirname $(readlink -f $BASH_SOURCE[0]))/.." && pwd)"

. "$anroot/lib/python.sh"


# Configure Ansible in the specified $venv path.
#
# Usage:
#
#   configure_ansible [venv]
#
# NOTE: The $venv arg is used to set the path only once in the local scope of
# `ensure_ansible` function.
configure_ansible() {

  # See https://docs.ansible.com/ansible/latest/reference_appendices/config.html
  #
  # Default paths starts with '/home/<user>/.ansible' and '/usr/share/ansible',
  # see `ansible-config dump`. They will be overridden with the env vars below.

  INFO "Configuring Ansible with env vars."

  local venv="$1"
  local venv_python="$(ls $venv/lib)"
  local venv_site="$venv/$venv_python/site-packages"
  export ANSIBLE_HOME="$venv_site/ansible"

  local ansible_collections="$ANSIBLE_HOME/collections"
  local lib="$anroot/lib"
  export ANSIBLE_COLLECTIONS_PATH="$ansible_collections:$lib"

  local uws_collection="$lib/ansible_collections/local/anroot"

  local default_roles_paths="$ANSIBLE_HOME/roles:/usr/share/ansible/roles"
  local default_roles_paths+=":/etc/ansible/roles"
  local uws_roles_path="$uws_collection/roles"
  export ANSIBLE_ROLES_PATH="$uws_roles_path:$default_roles_paths"
}


ensure_ansible() {

  local venv="$anroot/.venv"

  ensure_venv "$venv" || return 1

  which ansible-playbook &> /dev/null || {

    INFO "Installing Ansible"

    pip install ansible || {
      ERR "Unable to install Ansible!"
      return 2
    }

    which ansible-playbook &> /dev/null || {
      ERR "Ansible is unavailable!"
      return 3
    }

  }

  OK "Ansible found."
  configure_ansible "$venv"
  return 0
}
