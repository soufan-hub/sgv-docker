#!/bin/bash

./showTomcat.sh "wget -P -O /java/tomcat/deploys/static##$(date +%s).war -v http://homologacao.aloingressos.com.br:81/hudson/view/Static/job/static/ws/target/static.war"