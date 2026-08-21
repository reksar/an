. "$anroot/lib/python.sh"


# -----------------------------------------------------------------------------
# Configure the Ansible in the specified Python venv using the env vars.
#
# Usage:
#
#   configure_ansible <venv>
#
# Arguments:
#
#   venv - Path to a Python venv when the Ansible needs to be configured.
#
# Globals:
#
#   anroot
#
# Outputs:
#
#   INFO
#
# See:
#
#   https://docs.ansible.com/ansible/latest/reference_appendices/config.html
#
#   `ansible-config dump`
#
# Default paths starts with '/home/<user>/.ansible' and '/usr/share/ansible'
# and can be overridden or extended with the env vars.
# -----------------------------------------------------------------------------
configure_ansible() {

  INFO "Configuring Ansible with env vars."

  local venv="$1"
  local venv_python="$(ls $venv/lib)"
  local venv_site="$venv/$venv_python/site-packages"
  export ANSIBLE_HOME="$venv_site/ansible"

  local ansible_collections="$ANSIBLE_HOME/collections"
  export ANSIBLE_COLLECTIONS_PATH="$ansible_collections:$anroot"
}


# -----------------------------------------------------------------------------
# Ensure the Ansible installed in the Python venv at the project root.
#
# Usage:
#
#   ensure_ansible
#
# Globals:
#
#   anroot
#
# Returns:
#
# Outputs:
#
#   INFO
#   OK or ERR
# -----------------------------------------------------------------------------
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
