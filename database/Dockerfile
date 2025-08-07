# database/Dockerfile
FROM mysql:8.0.26

# Copy initialization script
COPY ./kollab.sql /docker-entrypoint-initdb.d/

# Environment variables (can be overridden in compose)
ENV MYSQL_DATABASE=${DB_NAME}
ENV MYSQL_USER=kollab
ENV MYSQL_PASSWORD=${DB_PWD}
ENV MYSQL_ROOT_PASSWORD=${DB_ROOT_PWD}

# Expose MySQL port
EXPOSE 3306

# Persistent data storage
VOLUME /var/lib/mysql