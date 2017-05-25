#!/bin/bash
export WAR_NAME="/java/install/sgv.war";
export WAR_NAME_NEW="/java/install/sgv##$(date +%s).war";

./showTomcat.sh "
				echo 'Subindo arquivo alo.zip'; \
				curl -# -o ${WAR_NAME} --url http://homologacao.aloingressos.com.br:81/hudson/view/SGV/job/alo-sgv-web/ws/target/sgv.war; \
				cp -v ${WAR_NAME} ${WAR_NAME_NEW}; \
				mv -v ${WAR_NAME_NEW} /java/tomcat/webapps;"