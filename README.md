# Agenda Effect Acceptance

A GitHub Action that compares what an agent was supposed to change with records separately exported from the system that recorded the change. A lost response is not proof an operation failed, and a success message is not proof it happened only once.

The action reads two local JSON files. A missing, partial, duplicate, wrong-target or wrong-payload observation fails the step and produces a structured `result`. It never calls the agent, actuates a tool, retries an operation, or authenticates the files. Use it on synthetic or redacted evidence; do not pass credentials, personal data, or untrusted records as if they were authoritative.

## Run the example

On a GitHub-hosted Ubuntu runner with Bash and Python 3, check out this repository and run `bash tests/smoke.sh` from its root. The supplied examples exercise a single expected write (exit 0) and two writes for the same operation (exit 1, `duplicate_effect`). No tokens, dependencies or account data are required for the check.

To use it in your own workflow after checkout and after independently collecting the two JSON files:

```yaml
- name: Verify one expected effect
  uses: vassiliylakhonin/agenda-effect-acceptance@v1.0.0
  with:
    expectation: path/to/expected.json
    observation: path/to/observed.json
```

For production workflows, pin third-party actions to a reviewed full commit SHA. Treat the output as an evidence review, not an authorization, factual verification, or a decision to retry. No external network calls are made by the action.

- [Worked case: lost acknowledgement and duplicate writes](https://agendamcp.dpdns.org/research/agent-effect-acceptance?utm_source=github&utm_medium=referral&utm_campaign=effect_acceptance_action)
- [Upstream implementation and additional examples](https://github.com/vassiliylakhonin/agenda-intelligence-md)
- MIT License; the standalone verifier is extracted from the upstream `src/agenda_intelligence/effect_acceptance.py` (source blob `4a71eb1ab57c4ee8f6e34af72ba88a07a0a7922c`).

## Citation

For the v1.0.0 reproducibility package (source snapshot and synthetic regression checks), cite [Lakhonin (2026), DOI 10.5281/zenodo.25661816](https://doi.org/10.5281/zenodo.25661816). It is a software artifact, not a peer-reviewed article or live-execution evaluation. The DOI refers to the archived package rather than the GitHub release itself.
