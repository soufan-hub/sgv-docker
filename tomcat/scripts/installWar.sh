#!/bin/bash
echo 'Atualizando $1';
set WAR_NAME="/java/install/$1.war"
set WAR_NAME_NEW="/java/install/$1##$(date +%s).war"
set URL=$2
	
echo 'Baixando $URL';
curl -# -o ${WAR_NAME} --url $URL;
cp -v ${WAR_NAME} ${WAR_NAME_NEW};
mv -v ${WAR_NAME_NEW} /java/tomcat/webapps;

echo '$1 atualizado com sucesso';