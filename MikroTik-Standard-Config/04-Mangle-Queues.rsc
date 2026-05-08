# --- SIMPLE QUEUE (LIMITASI PER NETWORK) ---
# Limit total 10Mbps Download, 5Mbps Upload
/queue simple
add max-limit=5M/10M name=Limit-Total target=192.168.10.0/24

# --- PRIORITAS TRAFIK POS (CONTOH) ---
# Asumsi mesin POS ada di IP 192.168.10.5
/queue simple
add limit-at=2M/2M max-limit=5M/5M name=Prioritas-POS priority=1/1 target=192.168.10.5/32
