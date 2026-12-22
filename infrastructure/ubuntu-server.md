# Ubuntu Server

## Overview 

The ubuntu server is a component of my personal homelab, which provides an environment
for Linux systems administration, service hosting, and infrastructure experimentation.

## Hardware Specficiations

| Component | Specification |
|---|---|
| Manufacturer & Model | Dell Optiplex 7060 MT |
| CPU | Intel Core i7-8700 @ 3.20 GHZ |
| RAM | 16GB | 
| Storage | 100 GB |
| Interface | Intel Ethernet Connection (7) I219-LM |


## Operating System

| Property | Details |
|---|---|
| Distribution | Ubuntu Server |
| Version | 26.04.1 LTS |
| Architecture | x86_64 |
| Remote Administration | Yes, SSH Enabled |

## Automated Maintenance

Routine package updates and system reboots are scheduled weekly during off-hours using cron and a Bash maintenance script.
Details available in ../runbooks/weekly-maintenance.md
