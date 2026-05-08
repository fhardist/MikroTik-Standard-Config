# --- NAT: INTERNET ACCESS ---
/ip firewall nat
add action=masquerade chain=srcnat out-interface=ether1

# --- FIREWALL FILTER: BASIC PROTECTION ---
/ip firewall filter
add action=accept chain=input connection-state=established,related comment="Accept Established"
add action=drop chain=input connection-state=invalid comment="Drop Invalid"
add action=accept chain=input protocol=icmp comment="Allow Ping"

# --- ANTI BRUTE FORCE SSH ---
add action=drop chain=input dst-port=22 protocol=tcp src-address-list=ssh_blacklist
add action=add-src-to-address-list address-list=ssh_blacklist address-list-timeout=1d chain=input connection-state=new dst-port=22 protocol=tcp src-address-list=ssh_stage3
add action=add-src-to-address-list address-list=ssh_stage3 address-list-timeout=1m chain=input connection-state=new dst-port=22 protocol=tcp src-address-list=ssh_stage2
add action=add-src-to-address-list address-list=ssh_stage2 address-list-timeout=1m chain=input connection-state=new dst-port=22 protocol=tcp src-address-list=ssh_stage1
add action=add-src-to-address-list address-list=ssh_stage1 address-list-timeout=1m chain=input connection-state=new dst-port=22 protocol=tcp
