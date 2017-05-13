FROM ubuntu:14.04.5
USER root

MAINTAINER Lucas Dall Agnol "lucas@aloingressos.com.br"

RUN umask 644
RUN useradd -ms /bin/bash alo
RUN mkdir -p /java/install


RUN apt-get update
RUN apt-get install -y software-properties-common unzip

# INSTALANDO POSTGRES
RUN apt-get update && apt-get install -y \
	python-software-properties \
	postgresql postgresql-contrib

