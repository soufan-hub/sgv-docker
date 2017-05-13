FROM ubuntu:14.04.5
USER root

MAINTAINER Lucas Dall Agnol "lucas@aloingressos.com.br"

RUN umask 644
RUN useradd -ms /bin/bash alo
RUN mkdir -p /java/install


RUN apt-get update
RUN apt-get install -y software-properties-common unzip

# REPOSITORIOS
# REPO JAVA
RUN add-apt-repository -y ppa:webupd8team/java
RUN echo "deb http://ppa.launchpad.net/webupd8team/java/ubuntu precise main" > /etc/apt/sources.list.d/webupd8team-java.list
RUN echo "deb-src http://ppa.launchpad.net/webupd8team/java/ubuntu precise main" >> /etc/apt/sources.list.d/webupd8team-java.list
RUN apt-key adv --keyserver keyserver.ubuntu.com --recv-keys EEA14886

# INSTALANDO POSTGRES
RUN apt-get update && apt-get install -y \
	python-software-properties \
	postgresql postgresql-contrib

# INSTALANDO JAVA
RUN echo debconf shared/accepted-oracle-license-v1-1 select true | sudo debconf-set-selections
RUN echo debconf shared/accepted-oracle-license-v1-1 seen true | sudo debconf-set-selections
RUN apt-get install -y oracle-java7-installer
RUN update-java-alternatives -s java-7-oracle
RUN apt-get install -y oracle-java7-set-default

# INSTALANDO TOMCAT 8.0.43
RUN wget -N -P /java/install -v http://ftp.unicamp.br/pub/apache/tomcat/tomcat-8/v8.0.43/bin/apache-tomcat-8.0.43.zip
WORKDIR /java
RUN unzip -o ./install/apache-tomcat-8.0.43.zip
RUN chmod 775 -Rf ./apache-tomcat-8.0.43 
RUN ./apache-tomcat-8.0.43/bin/startup.sh

#USER alo

