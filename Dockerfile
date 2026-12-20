FROM ubuntu:24.04

ENV RUNNER_VERSION=2.339.1

RUN useradd -m actions
RUN apt-get -yqq update && apt-get install -yqq curl jq wget

RUN cd /home/actions && mkdir actions-runner && cd actions-runner \
    && wget "https://github.com/actions/runner/releases/download/v${RUNNER_VERSION}/actions-runner-linux-x64-${RUNNER_VERSION}.tar.gz" \
    && echo "54f810059f43463d2caf9d57fec2fc04fab8f57fd207c6d77be57ff7f07ba11f  actions-runner-linux-x64-${RUNNER_VERSION}.tar.gz" | sha256sum -c - \
    && tar xzf "./actions-runner-linux-x64-${RUNNER_VERSION}.tar.gz"

WORKDIR /home/actions/actions-runner
RUN chown -R actions ~actions && /home/actions/actions-runner/bin/installdependencies.sh


COPY entrypoint.sh .
RUN chmod +x entrypoint.sh
USER actions
ENTRYPOINT ["./entrypoint.sh"]
