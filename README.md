# self-hosted runner dockerized

[![Docker Image CI](https://github.com/lgmorand/self-hosted-runner-dockerized/actions/workflows/docker-image.yml/badge.svg?branch=main)](https://github.com/lgmorand/self-hosted-runner-dockerized/actions/workflows/docker-image.yml)

This repo is a dockerized version of the self-hosted runner. Usage is meant to be able to deploy a self-runner agent easily and fully containerized

## Usage

The runner is ephemeral: it processes one job, unregisters itself, and the container stops.

1. Create a fine-grained personal access token limited to the target repository, with the **Administration** repository permission set to *Read and write*.
2. Export it as `GH_TOKEN` in your shell. Do not put its value on the command line.
3. Build the image and start a runner:

```bash
docker build -t self-hosted-runner .
docker run --rm --env OWNER={OWNER} --env REPO={REPO} --env NAME={NAME} --env GH_TOKEN self-hosted-runner
```
