while read -r host; do
  ping -c 2 -W 1 "$host" > /dev/null && echo "$host: UP" || echo "$host: DOWN"
done < servers.txt
