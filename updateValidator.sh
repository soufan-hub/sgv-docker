#!/bin/bash

./showTomcat.sh "wget -N -O /java/tomcat/deploys/validation-ws##$(date +%s).war -v http://homologacao.aloingressos.com.br:81/hudson/view/SGV/job/alo-validation-sgv-ws/ws/target/ProducerWS.war"