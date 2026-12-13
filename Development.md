[comment]: <> (SPDX-License-Identifier: AGPL-3.0)

[comment]: <> (----------------------------------------------------)
[comment]: <> (Copyright © 2024, 2025, 2026)
[comment]: <> (            Pellegrino Prevete)
[comment]: <> (All rights reserved)
[comment]: <> (----------------------------------------------------)

[comment]: <> (This program is free software: you can redistribute)
[comment]: <> (it and/or modify it under the terms of the)
[comment]: <> (GNU Affero General Public License as published)
[comment]: <> (by the Free Software Foundation, either version)
[comment]: <> (3 of the License.)

[comment]: <> (This program is distributed in the hope that it)
[comment]: <> (will be useful, but WITHOUT ANY WARRANTY;)
[comment]: <> (without even the implied warranty of)
[comment]: <> (MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.)
[comment]: <> (See the GNU Affero General Public License)
[comment]: <> (for more details.)

[comment]: <> (You should have received a copy of the)
[comment]: <> (GNU Affero General Public License)
[comment]: <> (with this program.)
[comment]: <> (If not, see <https://www.gnu.org/licenses/>.)


# Development

LibEVM has been written in order
to integrate
[Ethers](
  https://github.com/ethers/ethers.js)
library function into a
[Crash Bash](
  https://github.com/themartiancompany/crash-bash)
based program workflow.

To maximize code re-usage between
Bash and Javascript codebase the
[Crash Javascript](
  https://github.com/themartiancompany/crash-js)
library has been written.

Since the library had been thought
primarly for developing desktop applications,
the relationsip between the EVM Toolchain packages
is circular, because on
[DogeOS](
  https://github.com/themartiancompany/dogeos)
the toolchain simply corresponds to the `evm-toolchain`
package group (the `group` array in an
universal recipe, ie. a cross-platform `PKGBUILD`)
for the `inteppacman` (cross-platform `pacman`)
package manager. To make an example
other groups are `base`, `gnome` or `kde`.

Also `inteppacman` packages can depend
on each other, so determining a cyclic
dependency; since none of them requires
the other to build a cyclic dependency
just means you need both to use them.

In 2025 most Javascript libraries authors
publish those on a repository called
[NPM Registry](
  https://npmjs.com),
which is accessed through a program called
`npm`.

As of 2026 LibEVM authors do not know if
NPM Registry has a `group` field. To create
a group you just make a new package and
declare the group packages as dependencies.

Internally the `npm` package manager does not handle
shared dependencies somehow and it needs an `override`
field to say that two packages both need to be
installed to work.

Another difference with Bash is
in order to be loaded by web browsers,
Javascript programs using libraries
need to be bundled using a program
called
[Webpack](
  https://webpack.org).

For this reasons you may want to know
the usual order let's say NPM Registry
packages are updated because
some components are obviously
larger than others so they are
subject to more changes and so to
more frequent releases.

Not all packages may be included
in the list below, so always refer
to the code and then to the
documentation.

```
evm-chains-info ->
  evm-wallet.js ->
    libevm ->
      evm-transactions-tools ->
        evm-contracts-tools ->
          erc20-tools

evm-transactions-tools ->
  evm-contracts-tools
```

Up so far only the
[`erc20-tools`](
  https://github.com/themartiancompany/erc20-tools/tree/master/package.json)
optional dependency seems to have
a particularly complicated
`override`.

### See also

- [Contracts deployment](
    Contracts deployment.md)

[Documentation homepage](
  README.md)

This documentation is released under the terms
of the GNU Affero General Public License
version 3.
