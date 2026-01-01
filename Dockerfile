FROM ubuntu:24.04
LABEL maintainer="Swift Infrastructure <swift-infrastructure@forums.swift.org>"
LABEL description="Docker Container for the Swift programming language"

ENV DEBIAN_FRONTEND="noninteractive"

RUN apt-get -y update && apt-get -y install \
  build-essential       \
  cmake                 \
  git                   \
  icu-devtools          \
  libc++-18-dev         \
  libc++abi-18-dev      \
  libcurl4-openssl-dev  \
  libedit-dev           \
  libicu-dev            \
  libncurses5-dev       \
  libpython3-dev        \
  libsqlite3-dev        \
  libxml2-dev           \
  ninja-build           \
  pkg-config            \
  python3-six           \
  python3-pip           \
  python3-pkg-resources \
  python3-psutil        \
  python3-setuptools    \
  rsync                 \
  swig                  \
  systemtap-sdt-dev     \
  tzdata                \
  uuid-dev              \
  zip \
  sudo \
  python3-packaging \
  python3-pexpect \
  clang

ARG USER

ARG USER
ARG UID
ARG GID

RUN existing_user=$(getent passwd ${UID} | cut -d: -f1) && \
    if [ -n "$existing_user" ]; then \
        usermod -l ${USER} $existing_user && \
        usermod -d /home/${USER} -m ${USER}; \
    else \
        groupadd -g ${GID} ${USER} && \
        useradd -m -u ${UID} -g ${GID} -s /bin/bash ${USER}; \
    fi && \
    echo "${USER} ALL=(ALL) NOPASSWD: ALL" > /etc/sudoers.d/${USER} && \
    chmod 0440 /etc/sudoers.d/${USER}

# Set working directory
ARG DOCKER_WORKDIR
WORKDIR ${DOCKER_WORKDIR}

# Switch to the Yocto user
USER ${USER}
