# ansible-base-debian

![Ansible](https://img.shields.io/badge/Ansible-2.16%2B-EE0000?logo=ansible&logoColor=white)
![Debian](https://img.shields.io/badge/Debian-13%20trixie-A81D33?logo=debian&logoColor=white)
![nftables](https://img.shields.io/badge/firewall-nftables-2496ED)

[![License: MIT](https://img.shields.io/github/license/AcidDemon/ansible-base-debian?color=blue)](LICENSE)
[![Last commit](https://img.shields.io/github/last-commit/AcidDemon/ansible-base-debian)](https://github.com/AcidDemon/ansible-base-debian/commits/main)
[![Repo size](https://img.shields.io/github/repo-size/AcidDemon/ansible-base-debian)](https://github.com/AcidDemon/ansible-base-debian)
[![GitLab mirror](https://img.shields.io/badge/mirror-GitLab-FC6D26?logo=gitlab&logoColor=white)](https://git.inviziblenet.work/AcidDemon/ansible-base-debian)

Generic Debian baseline: base OS, sysctl, and the **single-owner nftables firewall**
that apps extend by declaring `firewall_allow_tcp` / `firewall_trust_iifnames` /
`firewall_forward_policy`. base never references an app and never `flush`es nftables.

## Run
    direnv allow   # or: export ANSIBLE_CONFIG=$PWD/ansible.cfg
    ansible-galaxy collection install -r requirements.yml
    ansible-playbook -i inventory/hosts.yml site.yml

## Firewall contract
`management_cidrs` (admin SSH sources), `firewall_allow_tcp` (public TCP),
`firewall_allow_tcp_mgmt` (mgmt-only TCP, default 22), `firewall_trust_iifnames`
(trusted input ifaces, e.g. `podman*`), `firewall_forward_policy`. base owns
`inet base_filter`; fail2ban/crowdsec own their own tables.
