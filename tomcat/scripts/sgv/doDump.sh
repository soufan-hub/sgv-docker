#!/bin/bash
/usr/bin/pg_dump --host postgres --port 5432 --username "alo" --no-password  -Fc -Z9 --blobs --verbose --file "$1" "$2"

if [ -e "$1" ]; then
	echo `date`;
	mv -vf "$1" /java/bkps
	exit 0;	
else
	exit 1; 
fi





