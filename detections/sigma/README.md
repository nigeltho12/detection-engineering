# Sigma Rules

Portable, log-source-agnostic detection rules in the open Sigma format, organized by domain:

- identity/ Entra ID, OAuth, authentication, and access abuse
- cloud/ cloud posture and control-plane activity
- endpoint/ process, persistence, and host telemetry
- email/ phishing and message-based threats

Each rule maps to one or more MITRE ATT&CK techniques and declares its known false positives. Field names should be validated against the relevant pySigma backend before conversion to a target query language.

Validation runs in CI on every push via the Sigma toolchain. A rule that does not pass sigma check does not merge.
