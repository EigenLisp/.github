# Contributing to EigenLisp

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
