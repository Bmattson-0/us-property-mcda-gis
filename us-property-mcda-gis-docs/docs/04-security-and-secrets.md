# Security and Secrets

## Public repository redaction rules

Never publish:

- Cloudflare tunnel tokens
- Database passwords
- SSH private keys
- Public home IP address
- Router screenshots containing WAN or Wi-Fi details
- Exact physical home location
- Full MAC addresses
- Storage serial numbers
- Unredacted usernames or email addresses when unnecessary

## Safe to publish

- Internal service names
- Docker network names
- Sanitized private-IP examples such as `192.168.1.50` may still use [ip-redact]
- `.env.example` with placeholders
- Public application hostname
- SQL schema definitions without credentials
- Redacted screenshots and benchmark results

## Secret storage plan

| Secret | Storage | Rotation event |
|---|---|---|
| Cloudflare tunnel token | Local `.env` / protected secret store | Suspected exposure |
| PostgreSQL owner password | Local `.env` | Suspected exposure |
| Tile-reader password | Local `.env` | Suspected exposure |
| SSH private key | Administrator workstation | Suspected exposure or device loss |

## Repository controls

- Enable GitHub secret scanning where available.
- Review `git diff --staged` before every push.
- Keep a separate private evidence folder for raw screenshots and inventory.
- Publish only redacted copies.
