# Detection Engineering

A working repository of portable, version-controlled detection content and the reasoning behind it. This is a public lab notebook: detections, methodology, and lab writeups built and validated in non-production environments.

Maintained by Nigel Thompson. Focus: purple-team detection engineering across cloud, identity, endpoint, and email, using a detection-as-code workflow.
Currently building detections while working through the TCM Detection Engineering course.

## Philosophy

Detections are code. Every rule here is version-controlled, validated in CI, mapped to MITRE ATT&CK, and documented with the reasoning behind it, not just the outcome. A detection is not finished when it fires. It is finished when its false-positive behavior is understood and tunable.

The lifecycle this repo follows is hypothesis, build, test, measure, tune, document, maintain. See `docs/methodology.md`.

## Scope, and what is deliberately excluded

This is a public repository. It contains only generalized, portable detection logic and work derived from lab environments such as a home lab, Hack The Box, and Pwned Labs.

It deliberately excludes anything tied to a production or employer environment: no real domains, identities, IP ranges, infrastructure detail, tuned production rules, or incident specifics. Knowing where that boundary sits is part of the discipline. Production detection content and its measured results belong in private, internal records, not here.

## Structure

- `detections/sigma/` portable Sigma rules, organized by domain
- `detections/datadog/terraform/` Datadog Cloud SIEM detection rules as Terraform
- `detections/email/` generalized phishing detection patterns, sanitized templates
- `lab/writeups/` detection-focused lab writeups and tool-validation notes
- `docs/` methodology and the after-action narrative template
- `.github/workflows/` CI that validates detection content on every push

## Validation

Detection content is validated automatically in CI. Sigma rules are linted with the Sigma toolchain and Terraform is checked with fmt and validate. A rule that does not pass validation does not merge.
