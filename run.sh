grep -v '^#' /etc/crontab | sed '/^$/d'
for u in $(awk -F: '$3 >= 1000 {print $1}' /etc/passwd); do
  echo "--- $u ---"
  sudo crontab -u "$u" -l 2>/dev/null
done
sudo find /home -type f \( -iname "*.mp3" -o -iname "*.mp4" -o -iname "*.avi" -o -iname "*.mkv" -o -iname "*.mov" -o -iname "*.wav" -o -iname "*.flac" \) 2>/dev/null
