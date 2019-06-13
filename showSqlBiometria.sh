#!/bin/bash

sudo docker exec --user root -it postgres bash -c "psql -h localhost -W -U alo voyp_sgv_biometria"

