#FROM ubuntu:14.04.5
FROM ubuntu:16.04
 
USER root

MAINTAINER Lucas Dall Agnol "lucas@aloingressos.com.br"

RUN umask 644

RUN apt-get update
RUN apt-get install -y software-properties-common unzip curl wget sudo openssl git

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

USER postgres
RUN wget -v https://s3.amazonaws.com/sga-file.voy.com.br/sgv/alo.dump -O /tmp/alo.dump

RUN /etc/init.d/postgresql start \
    && psql -c "CREATE USER alo WITH SUPERUSER PASSWORD 'alo2020';" \
    && createdb -O alo alop_sgv \
    && psql -f /tmp/alo.dump

USER root
RUN echo "host all  all    0.0.0.0/0  md5" >> /etc/postgresql/9.3/main/pg_hba.conf
RUN echo "listen_addresses='*'" >> /etc/postgresql/9.3/main/postgresql.conf
RUN echo "max_connections = 500" >> /etc/postgresql/9.3/main/postgresql.conf

EXPOSE 5432

RUN mkdir -p /var/lib/postgresql && chown -Rf postgres /var/lib/postgresql
RUN mkdir -p /var/run/postgresql && chown -R postgres /var/run/postgresql
VOLUME  ["/etc/postgresql", "/var/log/postgresql", "/var/lib/postgresql"]

USER postgres
CMD ["/usr/lib/postgresql/9.3/bin/postgres", "-D", "/var/lib/postgresql/9.3/main", "-c", "config_file=/etc/postgresql/9.3/main/postgresql.conf"]
