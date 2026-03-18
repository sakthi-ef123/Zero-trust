# Stage 2: Nessus Scan Assessment

This stage covers the automated identifying of vulnerabilities via Nessus for target `vit.ac.in`.

## Scan Overview

| Target Website | vit.ac.in |
| -------------- | --------- |
| Target IP      | 122.184.65.22 |

## Detected Vulnerabilities

| S. No | Vulnerability Name | Severity | Plugins |
|-------|--------------------|----------|---------|
| 1     | Cross-site scripting (DOM based XSS) | Medium | Multiple XSS |
| 2     | jQuery 1.2 < 3.5.0 Multiple XSS | Medium | CGI Abuse: XSS |
| 3     | Information Exposure (HTTP Internal IP) | Low | Webserver HTTP Header |
| 4     | Information Exposure (SSL Multiple Issues) | Info | SSL Certificate Info |
| 5     | Information Exposure (HTTP Multiple Issues) | Info | HTTP Information |
| 6     | OS Identification Failed | Info | TCP/IP Remote Probing |

## Recommendations
- **jQuery Vulnerability**: Update to a newer version of jQuery framework. Newer releases contain comprehensive security patches.
- **Internal IP Disclosure**: Disable web server directives and configurations that expose internal proxy addresses.
- **SSL Misconfiguration**: Enforce TLS v1.2+, disable insecure legacy ciphers (e.g., SSLv3) and enable Perfect Forward Secrecy.
