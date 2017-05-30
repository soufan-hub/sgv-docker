#!/bin/bash
/usr/bin/pg_dump --host postgres --port 5432 --username "alo" --no-password  -Fc -Z9 --blobs --verbose --file "$1" "$2"

echo `date`;

exit 0;
