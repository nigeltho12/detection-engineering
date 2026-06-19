# Detection Engineering Methodology

How detections in this repository are designed, built, and maintained.

## The lifecycle

Every detection moves through the same loop.

Hypothesis. Start from an adversary behavior, usually a MITRE ATT&CK technique, and a question: what would this look like in the logs available?

Build. Express the behavior as a precise query against a known log source. Favor the most specific reliable signal over the broadest one.

Test. Run the rule against historical or lab-generated data before it goes live. Generate the behavior with controlled emulation where possible, for example Atomic Red Team, and confirm the rule fires on the true positive.

Measure. Quantify true and false positives over a representative window. A detection without a measured false-positive rate is not ready.

Tune. Reduce false positives through suppression, enrichment, or tighter logic, accepting explicit tradeoffs between precision and coverage.

Document. Capture the reasoning, the tradeoffs, and the before-and-after, not just the final rule. See after-action-template.md.

Maintain. Detections decay as environments change. Each rule names its next review.

## Mapping

Every detection is mapped to MITRE ATT&CK so coverage can be assessed against the framework and gaps made visible. Where relevant, detections also note the control objective they support.

## Detection as code

Detections live in version control, are reviewed through pull requests, and are validated in CI. This makes detection content auditable, testable, and collaborative, and treats security engineering with the same discipline as software engineering.
