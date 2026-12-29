# Jenkins avec le client Docker et Docker Compose
FROM jenkins/jenkins:lts-jdk21
# root : accès au socket Docker, acceptable pour un TP local uniquement
USER root
COPY --from=docker:cli /usr/local/bin/docker /usr/local/bin/docker
COPY --from=docker:cli /usr/local/libexec/docker/cli-plugins /usr/local/libexec/docker/cli-plugins
