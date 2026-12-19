# Venues

Read this when a target venue is named or being chosen. The live official call, author kit, and submission site override this file, the venue packs, and memory. Record the rules that apply to a submission in `docs/venues/<venue>/README.md`.

## Installed venue packs

Claude Code and Codex have these packs from the `awesome-journal-skills` marketplace (brycewang-stanford/Awesome-Journal-Skills): NeurIPS `neurips-*`, ICLR `iclr-*`, ICML `icml-*`, IEEE S&P `ieeesp-*`, USENIX Security `usenixsec-*`, ACM CCS `ccs-*`, NDSS `ndss-*`, DAC `dac-*`. Each pack covers topic fit, writing style, experiments, submission, supplement, artifact, author response, and camera-ready. Load only the skill for the current stage. The pack supplies venue facts and reviewer expectations; this skill keeps the claim rules, file layout, and Overleaf procedure, and `rebuttal` keeps the response workflow.

To install the packs on a machine, add the marketplace with the pack folders checked out, then install each pack (add a folder and a pack name for a new venue):

```bash
claude plugin marketplace add brycewang-stanford/Awesome-Journal-Skills --sparse .claude-plugin NeurIPS-Skills ICLR-Skills ICML-Skills IEEE-SP-Skills USENIX-Security-Skills ACM-CCS-Skills NDSS-Skills DAC-Skills
claude plugin install neurips-skills@awesome-journal-skills
codex plugin marketplace add brycewang-stanford/Awesome-Journal-Skills --sparse .claude-plugin --sparse NeurIPS-Skills --sparse ICLR-Skills --sparse ICML-Skills --sparse IEEE-SP-Skills --sparse USENIX-Security-Skills --sparse ACM-CCS-Skills --sparse NDSS-Skills --sparse DAC-Skills
codex plugin add neurips-skills@awesome-journal-skills
```

Run Codex through the alias the machine uses, so a host whose `codex` sets its own `CODEX_HOME` gets the packs where it reads them.

## Check every cycle

Deadlines and their time zone, number of rounds or issues, template and class version, page limit and what it excludes, supplement and appendix rules, anonymity and preprint rules, dual-submission and prior-publication rules, per-author submission caps, ethics and responsible-disclosure requirements, AI-use policy, artifact evaluation, rebuttal format and length, presentation and registration, camera-ready and copyright forms. Never copy these from an earlier cycle.

## CHES / TCHES (no dedicated pack)

- Papers are submitted to an issue of IACR Transactions on Cryptographic Hardware and Embedded Systems and presented at CHES. Decisions include major revision, which returns the paper to a later issue, and review includes a rebuttal phase. The issue schedule and submission caps change between years (TCHES 2027 cancelled Issue 4, and for Issue 3 only each author may appear on at most five submissions, not counting revisions from Issues 1 and 2), so check them at ches.iacr.org.
- Reviewers expect the leakage and adversary model stated before results; target, acquisition setup, and trace counts that let others repeat the measurement; physical and simulated evidence labelled as such; baselines run under the same trace and profiling budget; and, for a countermeasure, attacks adapted to it plus its cost in area, cycles, latency, and randomness.
- Attacks on deployed products need a responsible-disclosure statement. Artifacts that reproduce captures or attacks strengthen the paper.
- Common rejection causes: a vague leakage model, a countermeasure tested only against weak or non-adaptive distinguishers, omitted overhead, and a contribution whose substance is generic ML or generic security rather than implementation security. Neighbours for re-routing: IEEE S&P, USENIX Security, CCS, NDSS for system-level attacks; DAC for design-automation contributions.

## CRYPTO / EUROCRYPT / ASIACRYPT (no dedicated pack)

- IACR general conferences in Springer LNCS format, unmodified; anonymous submission, while posting a non-anonymous version (for example on ePrint) is allowed under IACR guidelines. Each conference sets its own main-body page limit, excluding references, and the limits differ (in 2026: CRYPTO 30, EUROCRYPT 27, ASIACRYPT 28 pages), so check the current call.
- Reviewers need not read supplementary material, so the main body must contain the definitions, theorem statements, and enough of the proof or cryptanalysis to judge correctness; a technical overview early in the paper helps.
- Foreground the cryptographic contribution: the model and security definition, the precise assumptions, the theorem and the structure of its reduction, or a rigorous cryptanalysis with concrete parameters compared against the best known results. An implementation or leakage paper whose novelty is in the implementation belongs at CHES unless its cryptographic contribution stands on its own.

## IEEE Transactions on Mobile Computing (no dedicated pack)

- An IEEE Computer Society journal with multi-round revision. Regular papers have a formatted page limit that includes references and biographies, with overlength charges; the current limit and the review anonymity (single or double) are on the journal's author page.
- An extended conference paper is allowed but must add substantial new material and say what is new relative to the conference version; check the current policy for the required amount.
- The contribution must be a mobile-computing one, and the evidence must match the claim: a deployability claim needs on-device or testbed evidence under realistic devices, networks, mobility, and workloads, with the relevant latency, energy, memory, and throughput costs beside the security results and against mobile-systems baselines; an analytical or simulation paper states its results within the scope it demonstrates.
