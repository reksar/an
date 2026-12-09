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

## Execute

```bash
an <tasks> [connection] [options...]
```

The first param is required and should be either the path to a playbook YAML
file, or the Ansible role specified in format
`<namespace>.<collection>.<role>`.

Tasks can be followed by the option that describes the SSH `connection`:
`<user>@<host>:<port> [--private-key=<path>]`. If  `--private-key` is ommited,
will ask for SSH password.

Other `options` can be any options compatible with the `ansible-playbook`
(even for the roles).

Some Ansible tasks may require a *become* password. You can put it to the
`.become` file at the project root, otherwise Ansible will ask for it during
tasks execution.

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

# Extra vars

These vars will be passed to Asible playbook or role.

## HOME

The `{{ ansible_env.HOME }}` is deprecated and new format is longer:
`{{ ansible_facts['env']['HOME'] }}`. Therefore I add the alternate `HOME` var.
