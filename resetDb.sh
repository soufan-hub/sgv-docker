#!/bin/bash

sudo docker exec --user root -it postgres bash -c "psql -h localhost -W -U alo alop_sgv -c 'select reset_sgv();'"
