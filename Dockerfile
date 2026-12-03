FROM python:3.11-slim AS deps

# build cellrl-deps
# CPU environment for the cellrl package: prompt generation, rewards and tests.
# No GPU training stack (torch, vLLM, TRL).
COPY requirements.txt constraints.txt /opt/cellrl/
RUN pip install --no-cache-dir -r /opt/cellrl/requirements.txt -c /opt/cellrl/constraints.txt

ENV NUMBA_CACHE_DIR=/tmp/numba_cache \
    MPLCONFIGDIR=/tmp/matplotlib


# build cellrl
# deps + the cellrl package at a release tag (e.g. --build-arg CELLRL_VERSION=v0.1.0), auto-resolved by CI workflow
FROM deps AS cellrl

ARG CELLRL_VERSION
RUN pip install --no-cache-dir -c /opt/cellrl/constraints.txt \
    "cellrl @ https://github.com/camlab-bioml/cellrl/archive/refs/tags/${CELLRL_VERSION}.tar.gz"
