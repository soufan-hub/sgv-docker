#!/bin/bash
export WAR_NAME="/java/install/validation-ws.war";
export WAR_NAME_NEW="/java/install/validation-ws##$(date +%s).war";

./showTomcat.sh "
				echo 'Baixando validation-ws'; \
				curl -# -o ${WAR_NAME} --url http://homologacao.aloingressos.com.br:81/hudson/view/SGV/job/alo-validation-sgv-ws/ws/target/ProducerWS.war; \
				cp -v ${WAR_NAME} ${WAR_NAME_NEW}; \
				mv -v ${WAR_NAME_NEW} /java/tomcat/webapps;"
