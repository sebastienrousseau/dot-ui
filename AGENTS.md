<!-- SPDX-License-Identifier: Apache-2.0 OR MIT -->
<!-- Copyright (c) 2026 Sebastien Rousseau -->

# Rules for Changes

For people and for AI agents.

1. **The interface is a promise.** `dot` calls `dot-ui` with fixed words and reads its output. A change that an older `dot` cannot use needs a new word, not another meaning.
2. **One version for the family.** Do not raise or tag it here alone.
3. **petitcarnets is the only dependency.** A new dependency needs the owner's yes.
4. **Limits.** At most 60 lines, cyclomatic 10 and cognitive 15 for a function, 500 lines for a file.
5. **A test runs the code** and was seen failing without the change. Never lower a limit or skip a test to get a green check.
6. **Commits** are signed and conventional. `Signed-off-by` is a person's; an agent says its part with `Assisted-by`.
7. **No release, tag or merge** without the owner.
