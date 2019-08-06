FROM ubuntu:16.04

USER root

MAINTAINER Lucas Dall Agnol "lucas@aloingressos.com.br"

RUN umask 644
RUN mkdir -p /java/install

RUN apt-get update
RUN apt-get install -y --allow-unauthenticated software-properties-common python-software-properties unzip curl wget sudo git vim apt-utils inetutils-ping sysvbanner

# REPOSITORIOS PG 96
RUN add-apt-repository "deb http://apt.postgresql.org/pub/repos/apt/ $(lsb_release -sc)-pgdg main"
RUN wget --quiet -O - https://www.postgresql.org/media/keys/ACCC4CF8.asc | apt-key add -

RUN apt-get update
RUN apt-get install --fix-missing -y htop sudo postgresql-client-9.6

WORKDIR /java
RUN wget --timeout 3600 --progress=bar:force:noscroll -N -P /java/install -v https://storage.googleapis.com/sga-file/sgv/new/install/jdk-8u131-linux-x64.tar.gz && true
RUN tar xvzf ./install/jdk*.tar.gz
RUN mv /java/jdk* /java/jdk
RUN echo "export JAVA_HOME=/java/jdk" >> /etc/bash.bashrc
RUN echo "export PATH=$PATH:$JAVA_HOME/bin" >> /etc/bash.bashrc

# INSTALANDO TOMCAT 8.0.43
RUN wget --timeout 3600 --progress=bar:force:noscroll -N -P /java/install -v https://storage.googleapis.com/sga-file/sgv/new/install/apache-tomcat-8.5.15.zip

RUN unzip -o ./install/apache-tomcat-*.zip
RUN mv apache-tomcat-* tomcat

# BAIXANDO JARS CLASSPATH TOMCAT
#RUN 
#RUN wget --timeout 3600 --progress=bar:force:noscroll -N -P /java/tomcat/lib http://central.maven.org/maven2/org/postgresql/postgresql/42.1.1/postgresql-42.1.1.jar
RUN rm -f /java/tomcat/lib/postgres*.jar
RUN wget --timeout 3600 --progress=bar:force:noscroll -N -P /java/tomcat/lib http://central.maven.org/maven2/org/postgresql/postgresql/42.2.2/postgresql-42.2.2.jar
RUN wget --timeout 3600 --progress=bar:force:noscroll -N -P /java/tomcat/lib http://central.maven.org/maven2/org/glassfish/javax.faces/2.2.14/javax.faces-2.2.14.jar


RUN chmod 775 -Rf tomcat
#RUN ln -s tomcat/webapps tomcat/deploy
EXPOSE 8080

ADD ./scripts/installWar.sh ./scripts/
ADD ./scripts/updateSgv.sh ./scripts/
ADD ./scripts/updateStatic.sh ./scripts/
ADD ./scripts/updateValidator.sh ./scripts/
ADD ./scripts/updateBiometria.sh ./scripts/
ADD ./cfg/tomcat-users.xml ./tomcat/conf/
ADD ./cfg/context.xml ./tomcat/conf/
ADD ./cfg/server.xml ./tomcat/conf/

RUN mkdir bkps
ADD ./scripts/sgv/doDump.sh ./scripts/sgv/
ADD ./scripts/sgv/doRestore.sh ./scripts/sgv/
RUN chmod 777 -Rf bkps
RUN chmod 775 -Rf scripts

ENV JAVA_HOME "/java/jdk"

CMD ["/java/tomcat/bin/catalina.sh", "run"] 

