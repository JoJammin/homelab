# IT Infrastructure Homelab
## Overview

This repository documents my personal homelab. I maintain it in addition to my Cybersecurity studies to develop practical experience in IT Infrastructure, systems administration,
troubleshooting, and networking.

My current environment includes a dedicated NAS, an Ubuntu server with docker containers for services, and a laptop which I use for virtualization. 
This repository is a living document that will develop as my infrastructure and experience does.

## Objectives
- Develop practical systems administration experience.
- Strengthen networking and troubleshooting skills.
- Gain experience with virtualization and storage.
- Apply Cybersecurity principles to IT infrastructure.
- Develop professional documentation habits.

```
## Infrastructure 
| Device | Operating System | Role
| NAS | Synology Disk Station Manger 7.4.1-90080 Update 2 | Network-attached storage
| Server | Ubuntu 26.04.1 LTS | Linux administration, docker container deployment |

```
## Network Topology
The following diagram illustrates the current network topology of my homelab.

``` mermaid
graph TD
  R[Router] --- AP[Access Point]
  AP --- SW[Managed Switch]
  SW --- SRV[Ubuntu Server]
  SW --- NAS[NAS]
  SW --- LT[Laptop]
  SRV --- JFIN[Docker Container, Jellyfin Server]
  LT --- VM1[Virtual Machine, Ubuntu Server running Splunk]
  LT --- VM2[Windows 11 Virtual Machine]
  VM1 --- SPLK[Splunk Instance]
  VM2 --- FWRD[Log Forwarder]
  FWRD --- SPLK[Splunk Instance]
```

## Administration and Automation

- [Automated Weekly Maintenance] (runbooks/weekly-maintenance.md)
 - Scheduled package updates and reboots
 - Bash scripting and cron scheduling
 - Logging and error handling


