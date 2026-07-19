FROM python:3.14-slim-trixie AS dev
COPY . /workspaces/frg
WORKDIR /workspaces/frg
RUN \
    set -x\
    && apt-get update\
    && apt-get -y dist-upgrade\
    && apt-get -y autoremove\
    && apt-get install -y --no-install-recommends git\
    && pip install --upgrade pip\
    && pip install -e .[docs]
