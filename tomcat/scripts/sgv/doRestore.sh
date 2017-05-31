#!/bin/bash

/usr/bin/pg_restore --host postgres --port 5432 --username "alo" --dbname $1 --no-password  --verbose $(ls -1r /java/bkps/*.backup | tail -1) 2>&1

if [ $? -eq 0 ]; then
	banner "RESTORE OK"
	exit 0;	
else
	banner "RESTORE ERROR"
	exit 1; 
fi
