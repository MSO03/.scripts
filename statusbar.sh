while true; do
  BAT=$(cat /sys/class/power_supply/BAT0/capacity)%
  DATE=$(date +%x\ %r)
  xsetroot -name "$BAT   $DATE"
sleep 60
done
