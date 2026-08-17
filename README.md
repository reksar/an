The Ansible wrapper for running a playbook ~~or role~~ (TODO).

Run a bundle of Ansible tasks:

```bash
an <playbook> [remote]
```

The first required param is the path to a `<playbook>` YAML file.

The second optional param describes a `[remote]` SSH connection:
`<user>@<host>:<port> [--private-key=<path>]`. If no `--private-key` is
provided, will ask for SSH password.

May also ask for *become* password for some Ansible tasks, or you can put it to
the `.become` file at the project root.

# List available units

```bash
# List roles in the Ansible galaxy and documented roles in collections
an roles

# List Ansible collections
an collections
```

# Ansible docs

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

# See docs about the Git plugin
an doc ansible.builtin.git
```
