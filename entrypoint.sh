#!/bin/sh

pidfile="$TMPDIR/docker-entrypoint-temp-mongod.pid"
mongod --pidfilepath "$pidfile" --bind_ip 0.0.0.0 &

sleep 1

for s in /docker-entrypoint-initdb.d/*.js; do
	mongo "${MONGO_INITDB_DATABASE:-test}" "$s"
done

wait -n

exit $?
