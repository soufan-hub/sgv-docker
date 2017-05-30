#!/bin/bash

/usr/bin/pg_restore --host postgres --port 5432 --username "alo" --dbname $1 --no-password  --verbose $(ls -1r /java/bkps/*.backup | tail -1) 2>&1
echo `date`;

exit 0
