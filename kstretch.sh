#!/system/bin/sh
# Pengelola target. Dipakai oleh WebUI. Config dibaca modul Zygisk saat proses game dimulai.
MODDIR=${0%/*}
CONF=$MODDIR/targets.conf
touch "$CONF"; chmod 644 "$CONF"
case "$1" in
  list) cat "$CONF" ;;
  set)  sed -i "/^$2 /d" "$CONF"; echo "$2 $3" >> "$CONF"; chmod 644 "$CONF"
        am force-stop "$2" 2>/dev/null; echo ok ;;
  del)  sed -i "/^$2 /d" "$CONF"; am force-stop "$2" 2>/dev/null; echo ok ;;
  reset) wm size reset; echo reset ;;
  info) echo "model=$(getprop ro.product.model)"; echo "android=$(getprop ro.build.version.release)"
        echo "native=$(wm size | grep -i physical | sed 's/.*: *//')"
        [ -f "$MODDIR/zygisk/arm64-v8a.so" ] && echo "zygisk=terpasang" || echo "zygisk=TIDAK ADA (.so belum dibuild)" ;;
  apps) pm list packages -3 | sed 's/package://' | sort ;;
  fg)   dumpsys window | grep -m1 mCurrentFocus | sed 's/.* \([a-zA-Z0-9_.]*\)\/.*/\1/' ;;
  log)  logcat -d -s WinzzStretch 2>/dev/null | tail -n 30 ;;
  *)    echo "usage: list|set pkg a:b|del pkg|reset|info|apps|fg|log" ;;
esac
