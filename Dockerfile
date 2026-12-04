# Base image
FROM quay.io/lifebitaiorg/cloudos-cli:v2.89.2@sha256:aaf665b7cb35bb3b43775d450400d56dbdf1273111fb62449c5005fe2f535d09

# installes required packages for our script
RUN apt-get update && apt install -y \
  bash \
  ca-certificates \
  curl \
  jq

# Copies your code file  repository to the filesystem
COPY entrypoint.sh /entrypoint.sh

# change permission to execute the script and
RUN chmod +x /entrypoint.sh

# file to execute when the docker container starts up
ENTRYPOINT ["/entrypoint.sh"]
