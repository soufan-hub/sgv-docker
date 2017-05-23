#!/bin/bash

if [ -z ${1+x} ]; then
	echo 1
	sudo docker exec --user root -it tomcat bash 
else
	echo 2
	sudo docker exec --user root tomcat bash -c "$1"
fi

