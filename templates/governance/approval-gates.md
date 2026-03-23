# Approval Gates

Operations requiring explicit human confirmation before execution.

## Rules

```yaml
require_approval:
  # Email - only whitelisted addresses
  - action: email_send
    unless:
      - to: "YOUR_EMAIL@example.com"
    message: "About to send email to external recipient"

  # GitHub PRs - always confirm
  - action: gh_pr_create
    message: "About to create a PR"

  # File deletion (except safe paths)
  - action: file_delete
    unless:
      - path: "**/node_modules/**"
      - path: "**/dist/**"
      - path: "**/.cache/**"
      - path: "**/tmp/**"
    message: "About to delete files"

  # External API calls to unknown endpoints
  - action: http_request
    unless:
      - host: "localhost"
      - host: "127.0.0.1"
    message: "About to make external API call"

  # Payments / financial operations
  - action: payment_*
    message: "About to execute financial transaction"

  # SMS / messaging
  - action: sms_send
    message: "About to send SMS"

  # Social media posts
  - action: tweet_*
    message: "About to post to social media"
```

## Enforcement

When an operation matches a gate:
1. **Pause** — Do not execute
2. **Announce** — Show the action and ask for confirmation
3. **Wait** — Require explicit "yes", "go ahead", "approved"
4. **Log** — Record the decision in daily memory
