
FROM ubuntu:24.04

# Install application dependencies
RUN apt-get update && apt-get install -y \
    fortune-mod \
    fortunes-min \
    cowsay \
    netcat-openbsd \
    bash \
    && rm -rf /var/lib/apt/lists/*

# Add games directory to PATH
ENV PATH="/usr/games:${PATH}"

# Set working directory
WORKDIR /app

# Copy application script
COPY wisecow.sh .

# Give execution permission
RUN chmod +x wisecow.sh

# Application port
EXPOSE 4499

# Start application
CMD ["bash", "wisecow.sh"]

