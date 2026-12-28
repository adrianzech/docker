# bazarr

## Required values

None. This stack needs no secrets and no variables.

## External authentication

Bazarr trusts the Authentik login. The `/api` path bypasses it so that other services can use it.
