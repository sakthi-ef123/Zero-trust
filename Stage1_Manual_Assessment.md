# Stage 1: Manual Vulnerability Assessment

This stage covers the manual identification of vulnerabilities inside the target web application (e.g. `http://testfire.net/`). We analyze security flaws and determine their business impact.

## Findings Summary

| S. No. | Vulnerability Name | CWE No. | Severity |
|--------|---------------------|---------|----------|
| 1      | Cross-site scripting (stored) | 79 | Low |
| 2      | Broken Access Control | 285 | Medium |
| 3      | SQL Injection | 89 | Medium |
| 4      | Broken Authentication | 285 | Low |
| 5      | Insecure Direct Object Reference | 639 | Info |
| 6      | Security Misconfiguration | 732 | Low |
| 7      | Cross-Site Request Forgery | 352 | Low |
| 8      | Cleartext Transmission of Sensitive Information | 319 | Medium |
| 9      | ClickJacking | 1021 | Info |
| 10     | Webserver allows password auto-completion | 310 | Low |

## Recommendations
- **SQL Injection**: Use parameterized queries or stored procedures instead of raw SQL concatenation.
- **XSS**: Sanitize user inputs and employ context-aware output encoding.
- **CSRF**: Implement Synchronizer Token Patterns and enforce SameSite attributes on cookies.
- **Broken Access Control**: Ensure that explicit authorization checks occur before any sensitive actions or data retrievals are processed.

*For full details on the exploitation steps and vulnerability paths, refer to the original source document.*
