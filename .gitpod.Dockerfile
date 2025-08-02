FROM gitpod/workspace-full:latest

USER root
RUN apt-get update \
 && apt-get install -y tinyproxy \
 && rm -rf /var/lib/apt/lists/*

# Configure tinyproxy: listen on all interfaces, port 8888
RUN sed -i \
    -e 's/^#Allow 127.0.0.1/Allow 0.0.0.0/' \
    -e 's/^Port .*$/Port 8888/' \
    /etc/tinyproxy/tinyproxy.conf

USER gitpod
