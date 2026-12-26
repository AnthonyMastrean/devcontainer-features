# Dev Container Features

## Copilot sandbox prerequisites

This Feature installs `bubblewrap`, `slirp4netns`, `util-linux`, `iproute2`, and `iptables`
on Debian- and Ubuntu-based Dev Container images. It has no dependency on Node.js
or media tools.

The Feature **does not enable or verify a sandbox**. VS Code must start a
Docker-backed Dev Container with sandboxing enabled and the necessary runtime
options. Run `/sandbox policy` in the resulting Copilot session and verify its
effective policy. The runtime options relax some container protections; see
[VS Code's documentation](https://code.visualstudio.com/docs/agents/run/agent-sandboxing#_use-sandboxing-in-dev-containers)
for details. Do not mount the host Docker socket into the container.

Reference the Feature in `devcontainer.json`:

```json
{
  "features": {
    "ghcr.io/anthonymastrean/devcontainer-features/copilot-sandbox:0.1.1": {}
  }
}
```

Public packages can be downloaded without registry credentials. GitHub Actions
publishes the Feature to GHCR when the **Publish Features** workflow is run
manually. Update the Feature version before publishing a new release.

## Test

With Docker and the Dev Container CLI available:

```sh
devcontainer features test --project-folder . --features copilot-sandbox --base-image debian:bookworm-slim
```

This tests installation and prerequisite commands, not whether VS Code has
enabled or enforced the sandbox.
