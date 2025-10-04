# Use the official MySQL 8.0 image as the base image
FROM mysql:8.0

WORKDIR /app

# Metadata for the Docker image
LABEL maintainer="Your Name <your.email@example.com>"
LABEL description="MySQL 8.0 image for Pharmacy Management System - Test Environment"
LABEL version="1.0"

# Set environment variables
ENV MYSQL_ROOT_PASSWORD=root
ENV MYSQL_DATABASE=pharmacy
ENV MYSQL_USER=user
ENV MYSQL_PASSWORD=password

# Create a dedicated user with limited privileges (optional, but recommended for production)
# This is just an example, adjust privileges as needed
# RUN mysql -u root -p"$MYSQL_ROOT_PASSWORD" -e "CREATE USER '$MYSQL_USER'@'%' IDENTIFIED BY '$MYSQL_PASSWORD';"
# RUN mysql -u root -p"$MYSQL_ROOT_PASSWORD" -e "GRANT ALL PRIVILEGES ON $MYSQL_DATABASE.* TO '$MYSQL_USER'@'%';"
# RUN mysql -u root -p"$MYSQL_ROOT_PASSWORD" -e "FLUSH PRIVILEGES;"

# Copy initialization scripts (if any)
# COPY ./initdb.d /docker-entrypoint-initdb.d/

# Health check (adjust as needed)
HEALTHCHECK --interval=30s --timeout=10s --retries=3 \
  CMD mysqladmin ping -h localhost -u root -p"$MYSQL_ROOT_PASSWORD"

# Expose the MySQL port (default: 3306)
EXPOSE 3306

# Define the default command to start MySQL
# CMD ["mysqld"] # This is already the default in the base image, so it's optional

# Signal handling (graceful shutdown) - not strictly needed for the base image, but good practice
STOPSIGNAL SIGTERM

# Add a non-root user (optional, but recommended for production)
# RUN adduser -D myuser
# USER myuser

# Optimization (example - adjust based on workload)
# This is just a placeholder - real optimization requires profiling and tuning
# RUN echo "innodb_buffer_pool_size=128M" >> /etc/mysql/conf.d/mysql.cnf

# Security best practices:
# 1.  Set a strong root password (done via environment variable)
# 2.  Create a dedicated user with limited privileges (example commented out above)
# 3.  Restrict access to the MySQL server from external networks (handled by Docker network configuration)
# 4.  Regularly update MySQL to patch security vulnerabilities (handled by updating the base image)