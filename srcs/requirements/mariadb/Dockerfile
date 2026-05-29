FROM debian:bookworm-slim

RUN apt update && \
    apt install -y mariadb-server && \
    apt clean && \
    rm -rf /var/lib/apt/lists/*

RUN install -d -o mysql -g mysql /var/run/mysqld

RUN mkdir -p /tmp && chmod 1777 /tmp

COPY conf/42-server.cnf /etc/mysql/mariadb.conf.d/99-server.cnf

COPY tools/init.sh /usr/local/bin/init.sh

RUN chmod +x /usr/local/bin/init.sh

ENTRYPOINT ["/usr/local/bin/init.sh"]
