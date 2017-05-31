FROM ubuntu:16.04

USER root

MAINTAINER Lucas Dall Agnol "lucas@aloingressos.com.br"

RUN umask 644
RUN mkdir -p /java/install

RUN apt-get update
RUN apt-get install --fix-missing -y software-properties-common unzip htop sudo postgresql-client inetutils-ping vim wget curl sysvbanner

# REPOSITORIOS
# REPO JAVA
#RUN add-apt-repository -y ppa:webupd8team/java
#RUN echo "deb http://ppa.launchpad.net/webupd8team/java/ubuntu precise main" > /etc/apt/sources.list.d/webupd8team-java.list
#RUN echo "deb-src http://ppa.launchpad.net/webupd8team/java/ubuntu precise main" >> /etc/apt/sources.list.d/webupd8team-java.list
#RUN apt-key adv --keyserver keyserver.ubuntu.com --recv-keys EEA14886
#RUN apt-get update

# INSTALANDO JAVA
#RUN echo debconf shared/accepted-oracle-license-v1-1 select true | sudo debconf-set-selections
#RUN echo debconf shared/accepted-oracle-license-v1-1 seen true | sudo debconf-set-selections
#RUN apt-get install -y oracle-java7-installer
#RUN update-java-alternatives -s java-7-oracle
#RUN apt-get install -y oracle-java7-set-default#
WORKDIR /java
RUN wget -N -P /java/install -v https://s3.amazonaws.com/sga-file.voy.com.br/sgv/new/install/jdk-8u131-linux-x64.tar.gz && true
RUN tar xvzf ./install/jdk*.tar.gz
RUN mv /java/jdk* /java/jdk
RUN echo "export JAVA_HOME=/java/jdk" >> /etc/bash.bashrc
RUN echo "export PATH=$PATH:$JAVA_HOME/bin" >> /etc/bash.bashrc

# INSTALANDO TOMCAT 8.0.43
#RUN wget -N -P /java/install -v https://s3.amazonaws.com/sga-file.voy.com.br/sgv/new/install/apache-tomcat-8.0.44.zip
RUN wget -N -P /java/install -v https://s3.amazonaws.com/sga-file.voy.com.br/sgv/new/install/apache-tomcat-8.5.15.zip

RUN unzip -o ./install/apache-tomcat-*.zip
RUN mv apache-tomcat-* tomcat

# BAIXANDO JARS CLASSPATH TOMCAT
#RUN 
#RUN wget -N -P /java/tomcat/lib http://central.maven.org/maven2/org/postgresql/postgresql/42.1.1/postgresql-42.1.1.jar
RUN rm -f /java/tomcat/lib/postgres*.jar
RUN wget -N -P /java/tomcat/lib http://central.maven.org/maven2/org/postgresql/postgresql/9.3-1104-jdbc41/postgresql-9.3-1104-jdbc41.jar
RUN wget -N -P /java/tomcat/lib http://central.maven.org/maven2/org/glassfish/javax.faces/2.2.6/javax.faces-2.2.6.jar
#RUN wget -N -P /java/tomcat/lib http://central.maven.org/maven2/org/primefaces/primefaces/5.3/primefaces-5.3.jar

#RUN wget -N -P /java/tomcat/webapps -v http://homologacao.aloingressos.com.br:81/hudson/view/SGV/job/alo-sgv-web/ws/target/sgv.war;exit
#RUN wget -N -P /java/tomcat/webapps -v http://homologacao.aloingressos.com.br:81/hudson/view/Static/job/static/ws/target/static.war
#RUN wget -N -O /java/tomcat/webapps/validation-ws.war -v http://homologacao.aloingressos.com.br:81/hudson/view/SGV/job/alo-validation-sgv-ws/ws/target/ProducerWS.war

RUN chmod 775 -Rf tomcat
#RUN ln -s tomcat/webapps tomcat/deploy
EXPOSE 8080

ADD ./scripts/installWar.sh ./scripts/
ADD ./scripts/updateSgv.sh ./scripts/
ADD ./scripts/updateStatic.sh ./scripts/
ADD ./scripts/updateValidator.sh ./scripts/
ADD ./cfg/tomcat-users.xml ./tomcat/conf/
ADD ./cfg/context.xml ./tomcat/conf/
ADD ./cfg/server.xml ./tomcat/conf/

RUN mkdir bkps
ADD ./scripts/sgv/doDump.sh ./scripts/sgv/
ADD ./scripts/sgv/doRestore.sh ./scripts/sgv/
RUN chmod 775 -Rf bkps
RUN chmod 775 -Rf scripts

#ADD http://homologacao.aloingressos.com.br:81/hudson/view/SGV/job/alo-sgv-web/ws/target/sgv.war /java/tomcat/webapps

ENV JAVA_HOME "/java/jdk"

CMD ["/java/tomcat/bin/catalina.sh", "run"] 

