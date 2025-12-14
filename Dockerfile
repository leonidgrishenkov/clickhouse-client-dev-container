# debian:stable-20251117-slim
FROM docker.io/debian@sha256:7cb087f19bcc175b96fbe4c2aef42ed00733a659581a80f6ebccfd8fe3185a3d

USER root

SHELL ["/bin/bash", "-euo", "pipefail", "-c"]
ARG DEBIAN_FRONTEND=noninteractive

RUN apt-get update -q \
    && apt-get install -y --no-install-recommends -q sudo=1.9.* \
    curl=8.14.* \
    gnupg=2.4.* \
    wget=1.25.* \
    locales=2.4* \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

RUN localedef -i en_US -c -f UTF-8 -A /usr/share/locale/locale.alias en_US.UTF-8

ENV LANG=en_US.UTF-8 LANGUAGE=en_US:en LC_ALL=en_US.UTF-8 TZ=UTC

COPY --chown=root:root --chmod=700 ./install-ch.sh /tmp/install-ch.sh
COPY --chown=root:root --chmod=700 ./install-ca.sh /tmp/install-ca.sh

RUN /tmp/install-ch.sh \
    && rm /tmp/install-ch.sh \
    && ch --version \
    && /tmp/install-ca.sh \
    && rm /tmp/install-ca.sh

RUN groupadd --gid 10001 chuser \
    && useradd --no-create-home --uid 10001 --gid 10001 --groups sudo --shell /bin/bash chuser \
    && echo "chuser ALL=(ALL) NOPASSWD:ALL" > /etc/sudoers.d/chuser \
    && chmod 0440 /etc/sudoers.d/chuser

WORKDIR /clickhouse
RUN chown chuser:chuser /clickhouse

USER chuser
ENV TERM=xterm-256color HOME=/clickhouse

RUN mkdir --parents "$HOME/.clickhouse-client" && \
    wget "https://storage.yandexcloud.net/doc-files/clickhouse-client.conf.example" \
    --output-document "$HOME/.clickhouse-client/config.xml"

SHELL ["/bin/bash", "-c"]

CMD ["tail", "-f", "/dev/null"]
