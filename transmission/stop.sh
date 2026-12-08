#! /bin/sh

start-stop-daemon --stop --oknodo --retry TERM/10 --remove-pidfile --pidfile /run/sabnzbdplus.pid
kill $(ps aux | grep transmission-daemon | grep -v grep | awk '{print $2}')
