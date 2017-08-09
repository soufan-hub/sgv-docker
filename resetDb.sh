#!/bin/bash

sudo /java/sgv-docker/showTomcat.sh "psql -h postgres -U alo alop_sgv -c 'select reset_sgv();'"
