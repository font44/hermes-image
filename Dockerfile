FROM docker.io/nousresearch/hermes-agent:latest-desktop

RUN set -eu; \
    export HERMES_HOME=/opt/hermes/cua-driver; \
    HERMES_DOCKER_EXEC_AS_ROOT=1 hermes pm install cua-driver; \
    driver=$(python -c 'from pm import installed_package; print(installed_package("cua-driver").binary)'); \
    ln -s "$driver" /usr/local/bin/cua-driver; \
    /usr/local/bin/cua-driver --version

ENV HERMES_CUA_DRIVER_CMD=/usr/local/bin/cua-driver

ADD --link cli-layer.tar.gz /
