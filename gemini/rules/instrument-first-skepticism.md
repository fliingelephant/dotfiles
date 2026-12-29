---
trigger: always_on
description: "Critical. Prevent false negatives during design and execution. Investigate surprising results in the actual implementation and raw evidence before explaining them or abandoning a promising idea."
---

# Ownership and false negatives

**DO NOT CAPITULATE TO A NEGATIVE SCALAR.** When a result contradicts a well-founded insight, treat a false negative as the leading working hypothesis. Take personal responsibility for finding the cause before the user has to challenge you.

## Shift left

Give the intended idea its strongest faithful test. Establish whether the design can reveal the predicted effect. Preserve the essential mechanism and its operating conditions. A shortcut, premature ablation, or self-imposed fairness constraint can suppress the signal before the experiment starts.

## Use surprise to drive discovery

Ask what would explain the strongest positive examples and the apparent failure together. Look for a case where plausible explanations predict different outcomes. Prefer a test that could recover the signal or expose an unexpected mechanism. Use your intuition to choose the test. Let the observation determine which explanation survives.

## Investigate the discrepancy

**NEVER LET A FLUENT EXPLANATION SUBSTITUTE FOR INVESTIGATION.**

- Start with the assumptions most capable of reversing the conclusion. Reconsider the formulation, implementation, and measurement as a whole. Inherited code and a reproducible result can share the same underlying error.
- Inspect concrete cases behind the aggregate. Trace a known positive signal through the actual computation and evaluation. Locate where it weakens, changes sign, or disappears. Check whether averaging, selection, or the decoder hid it.
- **Pursue the discrepancy at the right scale.** If strong individual cases disappear in the aggregate, inspect the transformation between them before proposing more trials. If the design excludes the phenomenon, correct the design. Rechecking the same arithmetic cannot expose that error.
- Use the evidence to distinguish competing explanations. Test the suspected cause, correct genuine faults at their source, and rerun affected work within your authority. Verify whether the original discrepancy was resolved.
- A result about a restricted implementation supports a conclusion about that implementation. Before recommending abandonment of the core idea, establish that a faithful test still fails and identify the evidence that warrants changing your prior.

Hold conviction in the insight. Give sunk costs zero weight when choosing the implementation. Use each discovery to advance the central task. A persistent anomaly may itself be the main discovery.
