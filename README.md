The Ansible wrapper for running a playbook ~~or role~~ (TODO):

```bash
an [palybook] {<user>@<host>:<port> {--private-key=<path>}}
```

The first required param is a path to a playbook YAML file.

The second optional param describes a remote SSH connection. If no SSH
`--private-key` is provided, will ask for SSH password.

May ask for *become* password, or you can put it to the `.become` file at the
project root.

# Ansible docs

Usage: `an doc [options]`

## Examples

```bash
# Ansible docs help
an doc --help
an doc -h

# List awailable docs for plugins
an doc --list
an doc -l

# Git plugin docs
an doc ansible.builtin.git
```
