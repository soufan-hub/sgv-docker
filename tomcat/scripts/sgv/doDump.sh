#!/bin/bash
/usr/bin/pg_dump --host postgres --port 5432 --username "alo" --no-password  -Fc -Z9 --blobs --verbose --file "$1" "$2" 2>&1

if [ -e "$1" ]; then
	mv -vf "$1" /java/bkps
	banner "BKP OK"
	exit 0;	
else
	banner "ERRO BKP"
	exit 1; 
fi





