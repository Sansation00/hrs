echo "=== 1. USERS & SUDO ==="
awk -F: '$3 >= 1000 || $3 == 0 {print $1, $3, $4, $6, $7}' /etc/passwd
grep -E '^(sudo|adm|root|shadow):' /etc/group
sudo ls -la /etc/sudoers.d/

echo "=== 2. PASSWORD & PAM POLICY ==="
grep -E '^(PASS_MAX_DAYS|PASS_MIN_DAYS|PASS_WARN_AGE|ENCRYPT_METHOD|FAILLOG_ENAB|LOGIN_RETRIES)' /etc/login.defs
grep -v '^#' /etc/security/pwquality.conf 2>/dev/null | sed '/^$/d'
grep -E 'pam_pwquality|pam_unix|pam_faillock|nullok' /etc/pam.d/common-password /etc/pam.d/common-auth

echo "=== 3. LISTENING PORTS & SERVICES ==="
sudo ss -tulnp
systemctl list-unit-files --state=enabled --type=service

echo "=== 4. CRON & TIMERS ==="
grep -v '^#' /etc/crontab | sed '/^$/d'
sudo ls -la /etc/cron.d/ /etc/cron.daily/ /etc/cron.hourly/ /etc/cron.weekly/ /etc/cron.monthly/
sudo crontab -l 2>/dev/null

echo "=== 5. SYSCTL & FILE PERMS ==="
sudo sysctl net.ipv4.ip_forward net.ipv4.tcp_syncookies net.ipv4.conf.all.accept_redirects net.ipv4.conf.all.rp_filter kernel.randomize_va_space
ls -l /etc/passwd /etc/shadow /etc/group /etc/gshadow /etc/sudoers

echo "=== 6. RECENTLY INSTALLED / UPGRADABLE PACKAGES ==="
apt list --upgradable 2>/dev/null
grep " install " /var/log/dpkg.log | tail -n 25
