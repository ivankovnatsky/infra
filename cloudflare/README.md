# cloudflare

All stacks read `secret.sops.json`: the API token (`api_token`), account ID
and zone name. The token is managed at
<https://dash.cloudflare.com/profile/api-tokens>.

Token permissions:

- All accounts: Workers R2 Storage:Edit
- All zones: DNS:Edit, Zone:Read

R2 must be enabled in the dashboard
(<https://dash.cloudflare.com/?to=/:account/r2/overview>) first; until then R2
API calls fail with error `10042`. Enabling requires a payment method.

R2 S3 credentials are separate R2 API tokens
(<https://dash.cloudflare.com/?to=/:account/r2/api-tokens>), not managed here.
