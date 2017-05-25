#!/bin/bash
export WAR_NAME="/java/install/sgv.war";
export WAR_NAME_NEW="/java/install/sgv##$(date +%s).war";

./showTomcat.sh "/java/tomcat/webapps/installWar sgv http://homologacao.aloingressos.com.br:81/hudson/view/SGV/job/alo-sgv-web/ws/target/sgv.war;"