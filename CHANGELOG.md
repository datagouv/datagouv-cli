# Changelog

## 0.4.4 - 2026-12-10

### Security

- Bump `datagouv-client` to 0.6.0 (`>=0.6.0,<0.7.0`). In versions 0.3.0 to 0.4.3 of this CLI,
  `datagouv resource download` with an API key configured could send that key to the server
  hosting the file, including third-party servers for remote resources.
  **If you downloaded remote resources with an API key configured, upgrade and generate a new
  API key from your data.gouv.fr account**, then run `datagouv setup` again.

## 0.1.0 - 2026-06-30

Initial standalone binary distribution wrapping CLI from `datagouv_client`.
