# cellrl-containers

CPU containers for the [cellrl](https://github.com/camlab-bioml/cellrl) package: prompt generation, rewards and tests. They do not include the GRPO training stack (torch, vLLM, TRL).

| Image | Contents | Used for |
| --- | --- | --- |
| `cellrl` | dependencies + cellrl | running cellrl |
| `cellrl-deps` | dependencies only | CI |

```bash
docker pull ghcr.io/camlab-bioml/cellrl:latest
apptainer pull oras://ghcr.io/camlab-bioml/cellrl-sif:latest

docker pull ghcr.io/camlab-bioml/cellrl-deps:latest
apptainer pull oras://ghcr.io/camlab-bioml/cellrl-deps-sif:latest
```

## Building

Pushing a tag builds both images and a Singularity (`.sif`) copy of each, and pushes them to the GitHub Container Registry. `cellrl-deps` is tagged with the pushed tag. `cellrl` installs the latest cellrl release (the highest `vX.Y.Z` tag on github.com/camlab-bioml/cellrl) and is tagged with:

| Tag | Example | Points to |
| --- | --- | --- |
| `<cellrl version>-<pushed tag>` | `cellrl:v0.1.0-v2` | this build only; never overwritten |
| `<cellrl version>` | `cellrl:v0.1.0` | the newest build of that cellrl release |
| `latest` | `cellrl:latest` | the newest build |

