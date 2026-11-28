FROM docker.io/nousresearch/hermes-agent:latest-desktop

RUN --mount=type=bind,source=install-clis.sh,target=/tmp/install-clis.sh \
    sh /tmp/install-clis.sh
