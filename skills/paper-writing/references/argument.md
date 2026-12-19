# Argument Design

Use this when drafting a paper or a major section, or when substantively revising one. It decides what the paper claims, in which order the reader meets it, and how strongly each sentence states it. Prose polish belongs to `humanizer`; venue mechanics belong to [venues](venues.md).

## Plan before prose

1. **Central claim.** Write one sentence for yourself: "We show that [finding] [under which setting], because [reason]." Add the genuine tension it resolves (security against overhead, leakage against utility, attack power against assumptions, simulation against physical measurement, belief against controlled evidence), the observation the method follows from, the one or two closest works with one checkable difference each (threat or leakage model, assumption, mechanism, cost, input, evaluation), and the one or two headline numbers. Never manufacture a tension the evidence does not show.
2. **Claim map.** Start from the project's single authoritative claim map under `records/`. For each paper claim record its evidence home (theorem, table, figure, measurement), the evidence type (analytical, synthetic, simulated, measured), the strongest wording the evidence supports, and the scope words it needs. Mark each number headline, supporting, or table-only.
3. **Route.** Choose the arc by contribution and motivation, as a choice of emphasis, not a template:

   | Contribution | Arc |
   |---|---|
   | attack or failure | credited target → condition where it breaks → mechanism of the break → what the attack achieves, with budget |
   | countermeasure or design | threat it answers → why the obvious fix is too costly, quantified → principle → security and overhead together |
   | method (including ML-SCA) | prior approach credited → concrete gap with its cause → observation → method → contrast with the closest work → results |
   | measurement or characterization | phenomenon and why it matters → limits of existing measurements → principle → findings on the real target |
   | mechanism or re-examination | phenomenon or belief, credited fairly → why current explanations fall short → test → finding → stance that follows from it |
   | theory | question → known results → main result in words → comparison with known bounds → implication |
   | resource or benchmark | wanted capability and why data is missing → collection principle → contents with scale → what it enables |

4. **Skeleton.** One line per paragraph, each line the paragraph's message and its first sentence. Then a claim index: every gap, observation, advantage, result, and stance with the one paragraph that carries it. A claim listed under two paragraphs of the same section is merged.
5. **Order of writing.** Write the evidence-bearing sections first (method, results, analysis), then the introduction, then the abstract and title, so the opening states only what the body supports. A missing equation, number, baseline, or citation becomes `[TODO: ...]`; never fill it.
6. Keep the plan (central claim, route, skeleton, figure plan) in one file in `docs/venues/<venue>/planning/`, never in `docs/paper/`.

## Claim strength

Choose the highest rung the evidence reaches: a proof supports "we prove"; consistent results across targets, devices, or settings support "we show" and "outperforms X on A and B by ..."; a controlled ablation or control supports "removing X reduces Y by Z"; a single setting or a correlation supports "we observe" or "this indicates"; an untested explanation is "likely because" and never carries the core idea. An ablation shows what a component contributes in that setting, not a general cause.

Under-claiming misleads as much as over-claiming. State the core idea and design choices directly; an explanation of why something happens stays labelled a hypothesis until evidence supports a stronger rung. Put each scope condition inside the claim it limits, once (profiled or non-profiled, simulated or physical target, masking order, device count, trace budget), instead of adding disclaimer sentences. A limit whose omission would mislead appears wherever the claim appears, including the abstract; the full analysis goes in the Limitations or discussion section. "First" requires a precise scope that the related work supports; otherwise state the specific difference.

## Introduction and abstract

- Credit specific prior work with what it achieved before stating its gap, and describe a component before blaming it. The gap is concrete: what fails or is missing, under which condition, and why.
- State the observation the method follows from as a plain sentence about the problem, just before the method. Name the idea with a short handle only when one exists, and reuse the same words afterwards.
- For a method, attack, or countermeasure paper, name the closest work and one checkable difference after the method.
- Give results as claims with their headline numbers. Generic background takes at most two sentences; one concrete example (a failing input, a target, a striking number) in the first two paragraphs helps more than a list of applications.
- A contributions list is optional: two to four items, each verifiable and pointing to a section, none repeating the results paragraph. End with the strongest result or a stance the results support, not with generic impact.
- Default abstract arc: setting, gap with its cause, method, result, then optionally a secondary result, a stance, or the artifact release. It states the same claims at the same strength as the introduction.
- Within one section say each thing once. The central finding may recur across abstract, introduction, results, and conclusion at different resolutions.

## Method, experiments, figures

- Method: open with the task, inputs, outputs, and overview. Give each component as need, mechanism, property, and present components through the problem each one solves for the next rather than as parallel items. State the delta from the base scheme. Name the mechanism (what is compared, which value leaks, who acts); when it is not known, write `[TODO: ...]` and ask instead of using abstract nouns. Keep hyperparameters out unless they are the contribution.
- Experiments: state the setup and fair-comparison protocol once. Each result paragraph opens with the finding, cites its table or figure, gives the margin, and explains it by the mechanism when one is established; otherwise it labels the explanation a hypothesis or says the mechanism is unresolved. Each ablation or control names what changes and the claim it tests.
- Figures: derive a figure plan from the claim map, one claim per figure or table. A caption opens with its takeaway. Method names, symbols, and colours match the text. Draw schematics only of mechanisms the authors stated; a result figure without real data stays a framed placeholder whose caption holds its plan.

## Revising an existing draft

Before rewriting, reduce the draft to its parts (task, prior approach, gap and cause, closest work, observation, method, results with numbers) and show which are present, vague, or missing. Ask once, in one list, for the missing required parts; continue with `[TODO: ...]` if they cannot be answered now. Facts, numbers, terminology, and citations in the draft are kept verbatim. For substantive changes to claims, scope, structure, or terminology in professor- or author-owned wording, return an `original → proposed → reason` table and let the authors accept each change; ordinary copyedits need no table.

## Style boundary

The author-approved reference manuscript and the venue template decide punctuation and house style; `humanizer` handles rhythm, connectors, participial tails, boilerplate, and other AI tells. Award-paper statistics from CV/ML venues (abstract length, numbers per abstract, sentence length) are descriptive hints for NeurIPS, ICLR, and ICML when no reference manuscript exists, never targets for cryptographic, security, or hardware venues, whose abstracts legitimately carry parameters, trace budgets, and costs.

This file adapts and modifies the workflow, routing, and claim-calibration material of [Best-Paper-Writing-Skill](https://github.com/gulucaptain/Best-Paper-Writing-Skill), Copyright (c) 2026 the contributors of that project, licensed under [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/), whose base workflow comes from [Research-Paper-Writing-Skills](https://github.com/Master-cai/Research-Paper-Writing-Skills) (MIT, Copyright (c) 2026 Master-cai). No exemplar sentence from its corpus is included.
