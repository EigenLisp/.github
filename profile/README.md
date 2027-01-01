# EigenLisp

EigenLisp is an implementation of Common Lisp, with standard libraries, for scientific computing, numerical algorithms and computational physics.

## Components

| Component | Repository | Version |
|---|---|---|
| Design, specification and plan | [design-specification](https://github.com/EigenLisp/design-specification) | |
| EigenLisp Metamachine, which generates the VLM for a target from descriptions | [metamachine](https://github.com/EigenLisp/metamachine) | 0.10.0 |
| EigenLisp VLM (Virtual Lisp Machine), the kernel | [virtual-lisp-machine](https://github.com/EigenLisp/virtual-lisp-machine) | 0.13.0 |
| EigenLisp Core, the implementation of ANSI Common Lisp | [common-lisp-core](https://github.com/EigenLisp/common-lisp-core) | 0.21.2 |

## Status

The proof of concept is complete: the Metamachine generates the kernel for x86-64 Linux and x86-64 Windows, the kernel's seed boots Core from source without a host Lisp, and Core compiles itself, to bytecode and native code. Core is being completed to the whole of ANSI Common Lisp, and compiles through an optimizing compiler, whose first step, generating bytecode, is complete; in the [latest recorded run of ansi-test](https://github.com/EigenLisp/design-specification/blob/main/results/ansi-test/run-2026-12-30-23/README.md), it passed 21940 of 21945 tests, and the other 5 failed as expected. The [project plan](https://github.com/EigenLisp/design-specification/blob/main/plan/README.md) gives the goals and the order of the work, and the [results](https://github.com/EigenLisp/design-specification/tree/main/results) record the measurements.

## Contributing

Contributions are made under the Developer Certificate of Origin. See the [contribution guide](https://github.com/EigenLisp/.github/blob/main/CONTRIBUTING.md) and the [code of conduct](https://github.com/EigenLisp/.github/blob/main/CODE_OF_CONDUCT.md).

## About

The components were written by Claude (Anthropic), under the direction of the maintainer, "the Phoeron" Colin J.E. Lupton.

All repositories are distributed under the MIT License.
