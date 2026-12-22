I found three statements contradicted by the source:

| Page line | What the page says | What the code does | Source |
|---|---|---|---|
| 13 | `nvidia-ctk cdi generate` generates a YAML file. | YAML is the default, but `--format json` generates JSON; the format can also be inferred from a `.json` output filename. | `cmd/nvidia-ctk/cdi/generate/generate.go` (`format` flag and `formatFromFilename`) |
| 29 | `create-symlinks` creates links inside a directory **to be mounted into** the container. | It resolves the OCI container root and creates the links in that root filesystem. | `cmd/nvidia-cdi-hook/create-symlinks/create-symlinks.go` (`run` and `createLink`) |
| 30 | `update-ldcache` updates the cache inside a directory **to be mounted into** the container. | It resolves the OCI container root and runs `ldconfig` in that root filesystem, updating its cache. | `cmd/nvidia-cdi-hook/update-ldcache/update-ldcache.go` (`run`); `internal/ldconfig/ldconfig.go` (`UpdateLDCache`) |
