# Dev Container Features

## Copilot sandbox prerequisites

This Feature installs `bubblewrap`, `slirp4netns`, `util-linux`, and `iptables`
on Debian- and Ubuntu-based Dev Container images. It has no dependency on Node.js
or media tools.

The Feature **does not enable or verify a sandbox**. VS Code must start a
Docker-backed Dev Container with sandboxing enabled and the necessary runtime
options. Run `/sandbox policy` in the resulting Copilot session and verify its
effective policy. The runtime options relax some container protections; see
[VS Code's documentation](https://code.visualstudio.com/docs/agents/run/agent-sandboxing#_use-sandboxing-in-dev-containers)
for details. Do not mount the host Docker socket into the container.

To try it before publishing, copy `src/copilot-sandbox` into the consuming
project's `.devcontainer/features/copilot-sandbox` directory and reference it:

```json
{
  "features": {
    "./features/copilot-sandbox": {}
  }
}
```

The relative path is resolved from the directory containing `devcontainer.json`.
To share the Feature without copying it, publish it to an OCI registry with the
[Dev Container CLI](https://github.com/devcontainers/cli) and use the resulting
registry reference. This repository does not publish automatically.

## Test

With Docker and the Dev Container CLI available:

```sh
devcontainer features test --project-folder . --features copilot-sandbox --base-image debian:bookworm-slim
```

This tests installation and prerequisite commands, not whether VS Code has
enabled or enforced the sandbox.
