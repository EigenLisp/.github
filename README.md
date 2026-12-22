# EigenLisp Community Files

This repository contains the community files of the [EigenLisp](https://github.com/EigenLisp) organization: the code of conduct, the security policy and the contribution guide, which apply to every repository of the organization that does not provide its own, and the organization's profile.

The rules these files implement are specified in the directory [`governance`](https://github.com/EigenLisp/design-specification/tree/main/governance) of the repository `EigenLisp/design-specification`.

## License

The contents of this repository are distributed under the MIT License. See [LICENSE](LICENSE).

## Sign-off Check

The directory [`dco`](dco) contains the check of the Developer Certificate of Origin, written in Common Lisp, and its tests. The reusable workflow [`.github/workflows/dco-check.yml`](.github/workflows/dco-check.yml) runs the check on every commit that a pull request or a push adds; each repository of the organization calls it from its own workflow.
