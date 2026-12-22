# Security Policy

## Our promise

EVP Media plays your files locally on your device. It has no ads, no
tracking, no account, and no server that receives your files. The source
code is open so anyone can verify this.

## Reporting a vulnerability

If you find a security problem, please report it privately instead of
opening a public issue:

- Use GitHub's **private vulnerability reporting** on this repository
  (Security tab → "Report a vulnerability"), if available.
- Otherwise, contact the maintainer through their GitHub profile and mark
  the message as a security report.

Please include:

- what the problem is and where it happens (platform and version),
- steps to reproduce it,
- what an attacker could do with it.

We will acknowledge your report, investigate, and fix confirmed problems as
quickly as we reasonably can. Please give us a fair chance to fix the issue
before disclosing it publicly.

## Supported versions

Security fixes are made for the latest release. Older versions may not
receive fixes; please update before reporting.

## Out of scope

- Warnings from Windows SmartScreen, macOS Gatekeeper, or Android about
  unsigned installs are expected for these free unsigned builds and are not
  vulnerabilities by themselves.
- Files that a device cannot decode (for example some MKV/AC3/DTS content)
  are a compatibility limit, not a security issue — please report those as
  normal bugs.
