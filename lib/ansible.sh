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
# -----------------------------------------------------------------------------
configure_ansible() {

  INFO "Configuring Ansible with env vars."

  local venv="$1"
  local venv_python="$(ls $venv/lib)"
  ANSIBLE_HOME="$venv/$venv_python/site-packages/ansible"
  export ANSIBLE_HOME

  ANSIBLE_COLLECTIONS_PATH="$ANSIBLE_HOME/collections"
  ANSIBLE_COLLECTIONS_PATH+=":$HOME/.ansible/collections"
  ANSIBLE_COLLECTIONS_PATH+=":/usr/share/ansible/collections"
  ANSIBLE_COLLECTIONS_PATH+=":$anroot"
  export ANSIBLE_COLLECTIONS_PATH
  OK "Ansible env is configured."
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
#   0..3 RC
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
