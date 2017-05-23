#!/bin/bash

./showTomcat.sh "wget -N -O /java/tomcat/deploys/sgv##$(date +%s).war -v http://homologacao.aloingressos.com.br:81/hudson/view/SGV/job/alo-sgv-web/ws/target/sgv.war"