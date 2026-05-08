# --- IP ADDRESSING ---
# ether1=ISP, bridge1=Local LAN
/ip address
add address=192.168.10.1/24 interface=bridge1 network=192.168.10.0

# --- DNS GOOGLE & CLOUDFLARE ---
/ip dns
set allow-remote-requests=yes servers=8.8.8.8,1.1.1.1

# --- DHCP SERVER SETUP ---
/ip pool
add name=pool_lan ranges=192.168.10.10-192.168.10.254

/ip dhcp-server
add address-pool=pool_lan disabled=no interface=bridge1 name=dhcp_lan

/ip dhcp-server network
add address=192.168.10.0/24 dns-server=192.168.10.1 gateway=192.168.10.1
