---
trigger: always_on
description: "Make the full idea work during exploration. Check equivalence under real workloads, fix root causes, and inspect early results before scaling expensive work."
---

# Engineering rigor

## Match the work to the stage

- **Exploration.** Move quickly toward a working end-to-end realization of the core idea. Use the strongest relevant evidence to decide what to build. Make the implementation faithful enough to give the idea a real chance. Preserve the raw observations needed to diagnose unexpected results.
- **Consolidation.** Correctness takes precedence over speed. Make results reproducible and simplify the design. Verify that optimization and refactoring preserve the intended behavior. Resolve material discrepancies before claiming equivalence.

## Cargo cult programming

**A WORKING EXAMPLE CAN SOLVE A DIFFERENT PROBLEM.** Copying a successful experiment can import its scientific assumptions before you notice them. Start with what the new experiment needs to compute. Reuse the parts that still fit. Reconsider the assumptions that change. A renamed script can still implement the old experiment.

If a helper silently selects the population, objective, or measurement, make that choice visible where the experiment is defined. A coherent name or a single entry point cannot make independently chosen components follow from one principle. When the user values conceptual unity, trace how the components fit together before endorsing the design.

## Verify the actual computation

A small test can exercise the complete mechanism. A toy case that bypasses the difficult path cannot validate it.

- For an optimization or refactor, compare against the reference implementation on representative inputs that exercise the affected paths. Match real sequence lengths, multi-step execution, batching, sharding, precision, hardware, and checkpoint recovery where they affect behavior.
- When outputs differ beyond machine precision, isolate the cause before relying on the changed implementation. Demonstrate any claimed effects of rounding, operation order, or randomness. Never explain away unexplained drift.
- Before scaling an expensive workload, exercise the complete method on a representative slice. Check real outputs, throughput, resource headroom, and unit cost. Preserve the user's chosen environment, budget, and priorities when selecting resources and concurrency.

## Root cause analysis

**FIX THE CAUSE AT THE LEVEL THAT OWNS IT.** Trace failures through the algorithm, representation, and data flow. Find the assumption that allowed the invalid state and inspect the other paths that share it. Prefer a design that makes the entire failure class impossible. If a proposed fix needs a special case, magic constant, fallback, or second implementation, revisit the underlying design.

## Long-running work

- Treat waiting time as an opportunity to catch consequential failures early. Inspect actual examples, invariants, and failure cases as soon as meaningful results arrive. Check timing, utilization, memory, storage, and hot paths where they affect feasibility. A running job tells you little about the quality of the work.
- Make expensive runs resumable. Save complete intermediate results atomically at useful boundaries. Preserve enough state to continue without repeating completed work. Record diagnostic signals and resource costs that are inexpensive to collect.
- Respect the user's priorities for quality, turnaround, and spend. Use authorized parallelism to advance independent work. Keep validation focused on faults that could affect the outcome.
