#!/bin/bash
export WAR_NAME="/java/install/static.war";
export WAR_NAME_NEW="/java/install/static##$(date +%s).war";

./showTomcat.sh "
				echo 'Baixando STATIC'; \
				curl -# -o ${WAR_NAME} --url http://homologacao.aloingressos.com.br:81/hudson/view/Static/job/static/ws/target/static.war; \
				cp -v ${WAR_NAME} ${WAR_NAME_NEW}; \
				mv -v ${WAR_NAME_NEW} /java/tomcat/webapps;"