# Changelog

All notable changes to this project are documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [0.1.1] - 2026-12-17

### Added

- NetQASM dialect: verifiers for local and request routines (#14, #16).
  - Request routines must contain an EPRS-related operation and must return a value.
  - Local routines must not contain EPRS-related operations.
  - Values returned by a routine must be `i1` or `i32`. An `i1` must come from
    `netqasm.eprs_measure` (request routines) or `netqasm.measure` (local routines). An `i32`
    must be a qubit allocated by `netqasm.qalloc` and then entangled by `netqasm.eprs`
    (request routines) or initialized by `netqasm.init` (local routines).
- Documentation: link to the QSW 2026 paper and a citation page (#3).

### Fixed

- MIR → LIR lowering no longer hangs in an infinite loop when discretizing a negative rotation
  angle. A negative angle is now mapped to the equivalent non-negative angle modulo 2π, with the
  same precision (#18).
- Gate count analysis now respects block dependencies when entering branch targets (#2).

### Changed

- Internal code reorganization with no intended change in behavior (#15, #17): header and source
  files reorganized, angle helpers moved to their own header, translation registration and
  folding helpers split out, and a new `RoutineMap` helper to look up local/request routines.
- Issue references now point to the public GitHub issues instead of the internal GitLab.

## [0.1.0] - 2026-05-29

Initial public release.

[0.1.1]: https://github.com/SoftwareQuTech/qoala-mlir/compare/v0.1.0...v0.1.1
[0.1.0]: https://github.com/SoftwareQuTech/qoala-mlir/releases/tag/v0.1.0
