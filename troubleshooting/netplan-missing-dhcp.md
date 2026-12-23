# Ubuntu Server: No connectivity after completing offline installation

**Hardware:** Dell Optiplex 7060
**OS:** Ubuntu Server 24.04.1 LTS

## Symptoms 
- Performed an offline installation & config of Ubuntu server on Optiplex
- After connecting an ethernet cable to server, commands sudo apt update && sudo apt upgrade failed
- Ran a ping command on 1.1.1.1 to test connectivity, 100% packet loss, confirming no internet connection
- Confirmed physical connection was good, as led port on server was lit. 

## Troubleshooting steps
- Ran command 	ip a
- No IP address assigned to interface eno1
- Viewed netplan using 	cat /etc/netplan/*.yaml
- Upon viewing netplan, observed that dhcp was unconfigured. Netplan was missing value for dhcp4
- Added line to .yaml file : dhcp4: true  
- Ran 	sudo netplan apply
- Ran 	ip a show eno1
- Ran 	ping -c 4 1.1.1.1
- IP address was successfully assigned, ping was successful
- Ran sudo apt update && sudo apt upgrade successfully, was able to proceed with server configuration.

## Next Steps
In the future, I would try to ping the default gateway on my home network to further test the limited connectivity. 

