# --- SET IDENTITY ---
/system identity set name="Router-Outlet-Utama"

# --- SET CLOCK & NTP (Biar Log Akurat) ---
/system clock set time-zone-name=Asia/Jakarta
/system ntp client set enabled=yes
/system ntp client servers add address=id.pool.ntp.org

# --- SECURITY: DISABLE UNUSED SERVICES ---
/ip service
set telnet disabled=yes
set ftp disabled=yes
set www disabled=yes
set api disabled=yes
set api-ssl disabled=yes

# --- CREATE ADMIN BACKUP (Ganti Password Segera!) ---
/user add name=admin_it group=full password=GantiIni123!
