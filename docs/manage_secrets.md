Ja — hier ist ein **README-Update**, das du direkt übernehmen kannst.

````md
## Secrets: keep them out of the workspace

This setup is designed so that **secrets never live inside the workspace**.
For local development and deploys, secrets should come from **external config files**, the **macOS Keychain**, or a dedicated **secret manager**.

### Kamal registry password via macOS Keychain

For `kamal`, the registry password is not stored in the repo, `.env`, or `mise.toml`.
Instead, it is read at runtime from the macOS Keychain.

#### 1. Store the password once in Keychain

```bash
security add-generic-password \
  -s "kamal-registry-password" \
  -a "kamal" \
  -T "" \
  -U \
  -w
````

Notes:

* `-s` sets the service name
* `-a` sets the account name used for lookup
* `-T ""` disables automatic trusted-app access
* `-U` updates an existing entry
* `-w` as the last flag prompts securely for the password

#### 2. Reference it from `.kamal/secrets`

```bash
KAMAL_REGISTRY_PASSWORD=$(security find-generic-password -s "kamal-registry-password" -a "kamal" -w)
```

This means:

* the workspace contains **only the lookup mechanism**
* the actual secret stays in the **macOS Keychain**
* `kamal deploy` can still work normally

#### 3. Use it in `deploy.yml`

```yaml
registry:
  username: my-user
  password:
    - KAMAL_REGISTRY_PASSWORD
```

### Why this approach

This keeps the setup aligned with the agent model:

* no secrets in the repo
* no secrets in the workspace
* no secrets in `mise.toml`
* secrets are injected only at runtime
* easy to replace later with 1Password, Vault, or cloud secret managers

### Verify the Keychain entry

```bash
security find-generic-password -s "kamal-registry-password" -a "kamal" -w
```

### Update the password

```bash
security add-generic-password \
  -s "kamal-registry-password" \
  -a "kamal" \
  -T "" \
  -U \
  -w
```

### Delete the password

```bash
security delete-generic-password -s "kamal-registry-password" -a "kamal"
```
