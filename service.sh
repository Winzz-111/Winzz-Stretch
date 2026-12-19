#!/system/bin/sh
until [ "$(getprop sys.boot_completed)" = "1" ]; do sleep 3; done
wm size reset
