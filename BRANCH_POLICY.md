# Branch and Change Policy

**Default: do not create branches.**

No branch may be created for GTCA work unless the repository owner explicitly authorises that specific branch creation in advance.

## Mandatory rules

1. Work directly on the repository's default branch (`main`) by default.
2. Do not create a feature, experiment, workstream, hotfix, release, or other branch without explicit prior authorisation.
3. A request to investigate, implement, continue, update documentation, fix CI, or make progress is **not** authorisation to create a branch.
4. Do not infer authorisation from common GitHub conventions, tool defaults, workflow templates, or the existence of branch-based automation.
5. Do not create pull requests unless explicitly requested. The default contribution path is a direct, appropriately scoped commit to `main`.
6. If a task genuinely cannot be performed safely on `main`, stop before creating a branch and ask for explicit authorisation. Explain the reason and proposed branch name.
7. Never create a branch merely to avoid resolving a conflict, to run an experiment, or to satisfy an assumed workflow convention.
8. Before any write, verify the intended target is the existing default branch. Omit branch-creation operations entirely unless authorised.
9. This policy applies to humans, AI agents, scripts, CI workflows, bots and other automation operating on this repository.

## Authorisation standard

Authorisation must be an unambiguous instruction from the repository owner that permits creation of the specific branch or clearly defined set of branches. Silence, ambiguity, prior branch existence, or a general instruction to proceed does not qualify.

Authorisation to create one branch does not grant standing permission to create additional branches in future work.

## Existing branches

This policy does not automatically delete or rename branches that already exist. Such changes require separate explicit authorisation.

## Compliance

If an unauthorised branch is created, stop further work on it, disclose what happened, and seek direction. Do not merge, delete, or otherwise alter it without authorisation.

**This policy takes precedence over generic workflow conventions and any repository guidance that conflicts with it.**
