FROM ubuntu:16.04
 
USER root

MAINTAINER Lucas Dall Agnol "lucas@aloingressos.com.br"

RUN umask 644

RUN apt-get update
RUN apt-get install -y software-properties-common python-software-properties unzip curl wget sudo openssl git vim apt-utils

# REPOSITORIOS PG 96
RUN add-apt-repository "deb http://apt.postgresql.org/pub/repos/apt/ $(lsb_release -sc)-pgdg main"
RUN wget --quiet -O - https://www.postgresql.org/media/keys/ACCC4CF8.asc | apt-key add -

# INSTALANDO POSTGRES
RUN apt-get update && apt-get install -y software-properties-common postgresql-9.6 postgresql-client-9.6 postgresql-contrib-9.6

USER root
RUN echo "host all  all    0.0.0.0/0  trust" >> /etc/postgresql/9.6/main/pg_hba.conf
RUN echo "local all all trust" >> /etc/postgresql/9.6/main/pg_hba.conf
RUN echo "listen_addresses='*'" >> /etc/postgresql/9.6/main/postgresql.conf
RUN echo "max_connections = 500" >> /etc/postgresql/9.6/main/postgresql.conf
RUN echo "shared_buffers = 1GB" >> /etc/postgresql/9.6/main/postgresql.conf
RUN echo "effective_cache_size = 3GB" >> /etc/postgresql/9.6/main/postgresql.conf
RUN echo "maintenance_work_mem = 256MB" >> /etc/postgresql/9.6/main/postgresql.conf
RUN echo "min_wal_size = 1GB" >> /etc/postgresql/9.6/main/postgresql.conf
RUN echo "max_wal_size = 2GB" >> /etc/postgresql/9.6/main/postgresql.conf
RUN echo "checkpoint_completion_target = 0.7" >> /etc/postgresql/9.6/main/postgresql.conf
RUN echo "wal_buffers = 16MB" >> /etc/postgresql/9.6/main/postgresql.conf
RUN echo "default_statistics_target = 100" >> /etc/postgresql/9.6/main/postgresql.conf
RUN echo "random_page_cost = 4" >> /etc/postgresql/9.6/main/postgresql.conf
RUN echo "effective_io_concurrency = 2" >> /etc/postgresql/9.6/main/postgresql.conf
RUN echo "max_worker_processes = 2" >> /etc/postgresql/9.6/main/postgresql.conf
RUN echo "max_parallel_workers_per_gather = 1" >> /etc/postgresql/9.6/main/postgresql.conf
RUN echo "work_mem = 2097kB" >> /etc/postgresql/9.6/main/postgresql.conf


# Kernel params - max open files - PG9.6
RUN echo "kernel.shmmax=2147483648" >> /etc/sysctl.conf
RUN echo "kernel.shmall=524288" >> /etc/sysctl.conf

USER postgres
RUN wget --progress=bar:force:noscroll https://storage.googleapis.com/sga-file/sgv/new/alop_sgv_20180628.backup -O /tmp/alo.dump

RUN /etc/init.d/postgresql start \
	&& dropdb --if-exists -e alop_sgv \
    && psql -c "CREATE USER alo WITH SUPERUSER PASSWORD 'alo2020';" \
    && psql -c "CREATE DATABASE alop_sgv OWNER alo;" \
    && psql -c "GRANT ALL on DATABASE alop_sgv TO alo;" \
    && pg_restore -w -F c -v --role alo -U postgres -d alop_sgv /tmp/alo.dump

RUN /etc/init.d/postgresql start \
	&& dropdb --if-exists -e voyp_biometria \
    && psql -c "CREATE DATABASE voyp_biometria OWNER alo;" \
    && psql -c "GRANT ALL on DATABASE voyp_biometria TO alo;"

EXPOSE 5432

RUN mkdir -p /var/lib/postgresql && chown -Rf postgres /var/lib/postgresql
RUN mkdir -p /var/run/postgresql && chown -R postgres /var/run/postgresql
VOLUME  ["/etc/postgresql", "/var/log/postgresql", "/var/lib/postgresql"]

USER postgres
CMD ["/usr/lib/postgresql/9.6/bin/postgres", "-D", "/var/lib/postgresql/9.6/main", "-c", "config_file=/etc/postgresql/9.6/main/postgresql.conf"]
