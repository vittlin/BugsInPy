# FROM python:3.12-slim-trixie

# # The installer requires curl (and certificates) to download the release archive
# RUN apt-get update && apt-get install -y --no-install-recommends curl ca-certificates git dos2unix vim

# # Download the latest installer
# ADD https://astral.sh/uv/install.sh /uv-installer.sh

# # Run the installer then remove it
# RUN sh /uv-installer.sh && rm /uv-installer.sh

# # Ensure the installed binary is on the `PATH`
# ENV PATH="/root/.local/bin/:$PATH"
# ENV BUGSINPY_HOME="/home/bugsinpy/"
# ENV PATH="$BUGSINPY_HOME/framework/bin:$PATH"

# # Set working directory
# WORKDIR /home

# # Default command
# CMD ["bash"]

# * Python 3.7
FROM python:3.7.17-slim-buster

# Redirect Debian Buster repositories to archive
RUN sed -i \
    -e 's|deb.debian.org/debian|archive.debian.org/debian|g' \
    -e 's|security.debian.org/debian-security|archive.debian.org/debian-security|g' \
    /etc/apt/sources.list \
    && sed -i '/buster-updates/d' /etc/apt/sources.list \
    && echo 'Acquire::Check-Valid-Until "false";' > /etc/apt/apt.conf.d/99no-check-valid-until

# Install system dependencies
RUN apt-get -o Acquire::Check-Valid-Until=false update && \
    apt-get install -y --no-install-recommends \
    curl \
    ca-certificates \
    git \
    dos2unix \
    vim \
    build-essential \
    && rm -rf /var/lib/apt/lists/*

# Install uv
ADD https://astral.sh/uv/install.sh /uv-installer.sh
RUN sh /uv-installer.sh && rm /uv-installer.sh

# Configure PATH
ENV PATH="/root/.local/bin/:$PATH"

# Configure BugsInPy
ENV BUGSINPY_HOME="/home/bugsinpy/"
ENV PATH="$BUGSINPY_HOME/framework/bin:$PATH"

WORKDIR /home

CMD ["bash"]

# * Python 3.4
# FROM python:3.4.10-slim-jessie

# # Use archived Debian Jessie repositories
# RUN sed -i \
#     -e 's|deb.debian.org/debian|archive.debian.org/debian|g' \
#     -e 's|security.debian.org|archive.debian.org|g' \
#     /etc/apt/sources.list \
#     && sed -i '/jessie-updates/d' /etc/apt/sources.list \
#     && echo 'Acquire::Check-Valid-Until "false";' \
#        > /etc/apt/apt.conf.d/99no-check-valid-until

# RUN apt-get \
#     -o Acquire::Check-Valid-Until=false \
#     -o Acquire::AllowInsecureRepositories=true \
#     update && \
#     apt-get \
#     -o Acquire::AllowInsecureRepositories=true \
#     --allow-unauthenticated \
#     install -y --no-install-recommends \
#         curl \
#         ca-certificates \
#         git \
#         dos2unix \
#         vim \
#         build-essential \
#     && rm -rf /var/lib/apt/lists/*

# # Install a pip version compatible with Python 3.4
# RUN python -m pip install --upgrade \
#     "pip==19.1.1" \
#     "setuptools==43.0.0" \
#     "wheel==0.33.6"

# # Configure PATH
# ENV PATH="/root/.local/bin/:$PATH"
# ENV BUGSINPY_HOME="/home/bugsinpy/"
# ENV PATH="$BUGSINPY_HOME/framework/bin:$PATH"

# WORKDIR /home
# CMD ["bash"]