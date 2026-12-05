FROM docker.io/nousresearch/hermes-agent:latest-desktop@sha256:458f6f0e3f78fb304d26045f8aada75044ccb7475c0245444bfae59b2a1102f9

ADD --link cli-layer.tar.gz /
