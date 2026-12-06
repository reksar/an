The Ansible wrapper for running a playbook or role. Helps to focus
on the tasks in YAML instead of configuring the Ansible itself.

# Ansible tasks

## Collections

You can add an Ansible collection to either
`~/.ansible/collections/ansible_collections/<collection>` or
`./ansible_collections/<collection>`.

## Playbooks

Playbook is a single YAML file.
An Ansible collection can contain `<namespace>/<collection>/playbooks/`,
but a playbook can be a separate file in an arbitrary location.

## List available units

```bash
# List Ansible collections
an collections

# List Ansible roles, that are documented with <role>/meta/main.yml
an roles 
```

## Run tasks

```bash
an <tasks> [remote]
```

The first param is required and should be either the path to a playbook YAML
file, or the Ansible role specified in format
`<namespace>.<collection>.<role>`.

The second optional param describes a remote SSH connection in format
`<user>@<host>:<port> [--private-key=<path>]`. If  `--private-key` is not
provided, will ask for SSH password.

May also ask for *become* password for some Ansible tasks. You can enter it
interactively or put it to the `.become` file at the project root.

# Ansible docs

Wraps the `ansible-doc`.

```bash
# Usage
an doc <options>

# Examples

# Help
an doc --help
an doc -h

# List awailable docs for plugins
an doc --list
an doc -l

# View the Git plugin doc
an doc ansible.builtin.git
```
