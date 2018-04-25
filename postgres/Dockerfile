FROM ubuntu:16.04
 
USER root

MAINTAINER Lucas Dall Agnol "lucas@aloingressos.com.br"

RUN umask 644

RUN apt-get update
RUN apt-get install -y software-properties-common unzip curl wget sudo openssl git vim apt-utils

# REPOSITORIOS PG
#RUN apt-key adv --keyserver keyserver.ubuntu.com --recv-keys B97B0AFCAA1A47F044F244A07FCC7D46ACCC4CF8
#RUN echo "deb http://apt.postgresql.org/pub/repos/apt/ precise-pgdg main" > /etc/apt/sources.list.d/pgdg.list

# INSTALANDO POSTGRES
RUN apt-get update && apt-get -y -q install python-software-properties software-properties-common \
    && apt-get -y -q install postgresql-9.6 postgresql-client-9.6 postgresql-contrib-9.6


USER root
RUN echo "host all  all    0.0.0.0/0  trust" >> /etc/postgresql/9.6/main/pg_hba.conf
RUN echo "local all all trust" >> /etc/postgresql/9.6/main/pg_hba.conf
RUN echo "listen_addresses='*'" >> /etc/postgresql/9.6/main/postgresql.conf
RUN echo "max_connections = 500" >> /etc/postgresql/9.6/main/postgresql.conf
RUN echo "shared_buffers = 1GB" >> /etc/postgresql/9.6/main/postgresql.conf
RUN echo "effective_cache_size = 3GB" >> /etc/postgresql/9.6/main/postgresql.conf
RUN echo "work_mem = 2097kB" >> /etc/postgresql/9.6/main/postgresql.conf
RUN echo "maintenance_work_mem = 256MB" >> /etc/postgresql/9.6/main/postgresql.conf
RUN echo "checkpoint_segments = 32" >> /etc/postgresql/9.6/main/postgresql.conf
RUN echo "checkpoint_completion_target = 0.7" >> /etc/postgresql/9.6/main/postgresql.conf
RUN echo "wal_buffers = 16MB" >> /etc/postgresql/9.6/main/postgresql.conf
RUN echo "default_statistics_target = 100" >> /etc/postgresql/9.6/main/postgresql.conf
RUN echo "min_wal_size = 1GB" >> /etc/postgresql/9.6/main/postgresql.conf
RUN echo "max_wal_size = 2GB" >> /etc/postgresql/9.6/main/postgresql.conf
RUN echo "random_page_cost = 4" >> /etc/postgresql/9.6/main/postgresql.conf
RUN echo "effective_io_concurrency = 2" >> /etc/postgresql/9.6/main/postgresql.conf
RUN echo "max_worker_processes = 2" >> /etc/postgresql/9.6/main/postgresql.conf
RUN echo "max_parallel_workers_per_gather = 1" >> /etc/postgresql/9.6/main/postgresql.conf
RUN echo "work_mem = 2097kB" >> /etc/postgresql/9.6/main/postgresql.conf

# Kernel params - max open files - PG9.6
RUN echo "kernel.shmmax=2147483648" >> /etc/sysctl.conf
RUN echo "kernel.shmall=524288" >> /etc/sysctl.conf

USER postgres
RUN wget --progress=bar:force:noscroll https://storage.googleapis.com/sga-file/sgv/new/alop_sgv_20170809.backup -O /tmp/alo.dump

#RUN export export PGPASSWORD=alo2020
RUN /etc/init.d/postgresql start \
	&& dropdb --if-exists -e alop_sgv \
    && psql -c "CREATE USER alo WITH SUPERUSER PASSWORD 'alo2020';" \
    && psql -c "CREATE DATABASE alop_sgv OWNER alo;" \
    && psql -c "GRANT ALL on DATABASE alop_sgv TO alo;" \
    && pg_restore -w -F c -v --role alo -U postgres -d alop_sgv /tmp/alo.dump

EXPOSE 5432

RUN mkdir -p /var/lib/postgresql && chown -Rf postgres /var/lib/postgresql
RUN mkdir -p /var/run/postgresql && chown -R postgres /var/run/postgresql
VOLUME  ["/etc/postgresql", "/var/log/postgresql", "/var/lib/postgresql"]

USER postgres
CMD ["/usr/lib/postgresql/9.6/bin/postgres", "-D", "/var/lib/postgresql/9.6/main", "-c", "config_file=/etc/postgresql/9.6/main/postgresql.conf"]
