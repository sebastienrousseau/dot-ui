<!-- SPDX-License-Identifier: Apache-2.0 OR MIT -->
<!-- Copyright (c) 2026 Sebastien Rousseau -->

# Security Policy

## Reporting a Vulnerability

Please report it [privately on GitHub](https://github.com/sebastienrousseau/dot-ui/security/advisories/new), not in a public issue. Say which version (`dot-ui --version`), which system, and how to make it happen. You get an answer within 14 days. A repair ships with the next release of the family, or sooner when it is serious.

## Supported Versions

The latest release.

## What It May Do

- It draws what a script tells it and reads keys. It opens no file but the terminal, and no network.
- Control characters in the text it gets never reach the terminal.

## Checking a Release

[README.md](README.md#check-a-release) has the commands.
