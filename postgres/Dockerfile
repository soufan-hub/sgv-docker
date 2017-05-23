#FROM ubuntu:14.04.5
FROM ubuntu:16.04
 
USER root

MAINTAINER Lucas Dall Agnol "lucas@aloingressos.com.br"

RUN umask 644

RUN apt-get update
RUN apt-get install -y software-properties-common 
RUN apt-get install -y unzip
RUN apt-get install -y curl
RUN apt-get install -y wget
RUN apt-get install -y sudo
RUN apt-get install -y openssl
RUN apt-get install -y git
RUN apt-get install -y vim

#RUN wget -qO- https://get.docker.com/ | sh
#RUN curl -fsSL https://raw.githubusercontent.com/CWSpear/local-persist/master/scripts/install.sh | sudo bash -xs -- --upstart
#ADD ./scripts/install-docker-volume-local-persist.sh /tmp/install-docker-volume-local-persist.sh
#ADD ./scripts/initPg.sh /tmp/initPg.sh

#RUN ls -ltr /tmp/install-docker-volume-local-persist.sh
#RUN bash -xs /tmp/install-docker-volume-local-persist.sh --upstart

# REPOSITORIOS PG
RUN apt-key adv --keyserver keyserver.ubuntu.com --recv-keys B97B0AFCAA1A47F044F244A07FCC7D46ACCC4CF8
RUN echo "deb http://apt.postgresql.org/pub/repos/apt/ precise-pgdg main" > /etc/apt/sources.list.d/pgdg.list

# INSTALANDO POSTGRES
RUN apt-get update && apt-get -y -q install python-software-properties software-properties-common \
    && apt-get -y -q install postgresql-9.3 postgresql-client-9.3 postgresql-contrib-9.3


USER root
RUN echo "host all  all    0.0.0.0/0  trust" >> /etc/postgresql/9.3/main/pg_hba.conf
RUN echo "local all all trust" >> /etc/postgresql/9.3/main/pg_hba.conf
RUN echo "listen_addresses='*'" >> /etc/postgresql/9.3/main/postgresql.conf
RUN echo "max_connections = 500" >> /etc/postgresql/9.3/main/postgresql.conf

USER postgres
RUN wget -v https://s3.amazonaws.com/sga-file.voy.com.br/sgv/new/alop_sgv.backup?8 -O /tmp/alo.dump

#RUN export export PGPASSWORD=alo2020
RUN /etc/init.d/postgresql start \
    && psql -c "CREATE USER alo WITH SUPERUSER PASSWORD 'alo2020';" \
    && psql -c "CREATE DATABASE alop_sgv OWNER alo;" \
    && psql -c "GRANT ALL on DATABASE alop_sgv TO alo;" \
    && pg_restore -w -F c -v --role alo -U postgres -d alop_sgv /tmp/alo.dump

EXPOSE 5432

RUN mkdir -p /var/lib/postgresql && chown -Rf postgres /var/lib/postgresql
RUN mkdir -p /var/run/postgresql && chown -R postgres /var/run/postgresql
VOLUME  ["/etc/postgresql", "/var/log/postgresql", "/var/lib/postgresql"]

USER postgres
CMD ["/usr/lib/postgresql/9.3/bin/postgres", "-D", "/var/lib/postgresql/9.3/main", "-c", "config_file=/etc/postgresql/9.3/main/postgresql.conf"]
