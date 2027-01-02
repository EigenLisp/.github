# Contributing to EigenLisp

## Invitation

Pull requests, and reviews and comments on them, are made by the project's maintainers and by the persons whom they invite. Until the maintainer body is formed, the project lead invites.

A contribution is a commitment. Its author answers for it to the project and to the Lisp community that uses the project's work, for as long as the work lasts: for its correction, its maintenance and its effect on others. An invitation records that a person has taken on that responsibility, so that the project knows who answers for each part of it. A contribution that no one invited is closed without review.

Reports of vulnerabilities, through the [security policy](SECURITY.md), and reports under the [code of conduct](CODE_OF_CONDUCT.md) are open to anyone, and need no invitation.

## Use of AI

A contribution prepared with an AI system declares it. Each commit that the system generated, in whole or in part, credits it with a trailer:

```
Co-authored-by: Claude <noreply@anthropic.com>
```

and the pull request names the system and states what it generated.

The person who directs the system is its *orchestrator*, credited for the direction, the decisions, the review and the responsibility; the system is the *generator*, credited for what it generated. No person takes credit for the work of an AI, and no AI is credited with a person's decisions. The author and the sign-off of a commit record who certifies the Developer Certificate of Origin and answers for the commit, not who wrote its text.

The use of AI changes the scope and scale of what an orchestrator can achieve, not the work asked of the orchestrator, who directs the work, checks it and answers for the result as fully as for work done by hand. The project expects of such work a higher standard of robustness, not less effort.

## License

Every repository of the project is distributed under the MIT License. By contributing, a contributor agrees that the contribution is distributed under that license. Each contributor retains copyright in their own work; copyright notices name the group "The EigenLisp Contributors". There is no copyright assignment and no contributor license agreement.

## Developer Certificate of Origin

Every commit must carry a sign-off, by which its author certifies the [Developer Certificate of Origin](https://developercertificate.org/), version 1.1:

```
Signed-off-by: Full Legal Name <address@example.org>
```

The sign-off is added by `git commit -s`. The name and address in the sign-off must be identical to those of the commit's author; a continuous-integration check verifies this.

### Names

A sign-off uses the contributor's legal name. A pseudonym may be added in double quotation marks, before the legal name or between any two parts of it.

The commands of Git that record an identity remove a quotation mark at the beginning of a name, so a name that begins with a quotation mark is recorded without it, and the check fails. A commit whose author name begins with a quotation mark must therefore be written as a commit object directly, for example with `git hash-object -t commit -w`. Commands that rewrite commits (`git commit --amend`, `git cherry-pick`, `git rebase`) are not to be used on such commits.

## Pull Requests

1. A repository has at most one open pull request at a time.
2. Pull requests are not rebased.
3. Pull requests are merged by the project lead, or by decision of the maintainer body once it is formed.

## Where Contributions Go

Design, specification and planning documents belong in [`EigenLisp/design-specification`](https://github.com/EigenLisp/design-specification). The repositories of the software components contain source code and its API documentation.

Documentation follows the register of the ANSI Common Lisp standard. Repositories contain only material that can be demonstrated or specified.

## Conduct

Participation in the project is governed by the [code of conduct](CODE_OF_CONDUCT.md).

## Specification

The rules implemented by this guide are specified in [`governance/contributions.md`](https://github.com/EigenLisp/design-specification/blob/main/governance/contributions.md) of the repository `EigenLisp/design-specification`.
