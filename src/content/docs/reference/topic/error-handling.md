---
title: error-handling
---

# Error handling in APIs

Categorize Possible Errors

- Connection (Network/Connectivity) Issues

  - DNS resolution failure
  - Timeout
  - No internet
  - Connection refused/reset

- HTTP-Level Errors

  - 4xx: Client errors (e.g., 400 Bad Request, 401 Unauthorized, 404 Not Found)
  - 5xx: Server errors (e.g., 500 Internal Server Error, 502 Bad Gateway, 503 Service Unavailable)

- Response Content/Data Errors/Issues

  - Invalid JSON/XML
  - Unexpected structure
  - Missing fields

- Business Logic Failures
  - API says "success", but the data is incorrect/incomplete (e.g., "status": "fail")
- Rate Limits / Throttling
  - 429 Too Many Requests
