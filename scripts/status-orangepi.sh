#!/bin/bash
set -u
export LC_ALL=C SYSTEMD_PAGER=cat PAGER=cat
INT=/srv/enginex-v3
CTL=/run/enginex-native-manager-v5
M=enginex-native-manager-v5.service
B=enginex-native-directboot-v54.service
A=enginex-v2-audio.service
date -Is
for u in "$M" "$B" "$A" enginex-v2-midi.service; do
 echo "UNIT=$u"
 systemctl show "$u" -p ActiveState -p SubState -p MainPID -p ExecStart
 done
if test -r "$CTL/prefix"; then
 p=$(cat "$CTL/prefix")
 systemctl show "$p-emain.service" -p ActiveState -p MainPID
fi
ap=$(systemctl show "$A" -p MainPID --value)
if test "${ap:-0}" -gt 1; then
 readlink -f "/proc/$ap/exe"
 tr '\0' '\n' < "/proc/$ap/environ" | grep -Fx REC_GAIN_DB=3.5 || true
fi
for f in /proc/asound/EngineLoop/pcm0p/sub0/status /proc/asound/EngineLoop/pcm1c/sub0/status /proc/asound/DDJ400/pcm0p/sub0/status; do
 echo "$f"; cat "$f" 2>/dev/null || true
done
df -h "$INT"
"$INT/network-management/v1/bin/network-guard.sh"
