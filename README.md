# Intel ISA-L for Buckmod

Build [Intel ISA-L 2.32.1](https://github.com/intel/isa-l/tree/v2.32.1) on Linux x86-64
with the consuming project's toolchain. Buck2 fetches the upstream
archive and verifies its SHA-256 digest.

Use the umbrella header or include individual headers such as
`<isa-l/erasure_code.h>`. The target provides erasure coding, RAID,
CRC, memory routines and igzip.

[build.sh](build.sh) uses the project's C compiler, flags and archiver.
Upstream Autotools rules select the C and NASM implementations, generate
the public headers and build PIC archives and shared objects. Buck2
exposes both through `prebuilt_cxx_library`.

## Use the library

Add the package from the official Registry in a
[Buck2 C++ Starter](https://github.com/buckmod/buck2-cpp-starter) workspace.

```sh
./buckmod add buckmod/isa-l@2.32.1.1 --yes
./buck2 mod check
./buck2 mod inspect isa-l --targets
```

For a local checkout at `vendor/isa-l`, use
`./buckmod add buckmod/isa-l --path vendor/isa-l --yes` instead.

Include `<isa-l.h>` and declare the dependency in your BUCK target.

```python
deps = ["isa-l//:isal"]
```

## Verify the port

Install binutils, Autoconf, Automake, Libtool, GNU Make, NASM and DotSlash. The standalone test workspace uses
Clang with libc++ and LLD or GCC with libstdc++ under `/usr`.

```sh
./buck2 mod check
for cc in clang gcc; do
    ./buck2 test //tests: -c cxx.compiler="$cc" -j 4 -- --timeout 900
done
tests/consumer.sh clang gcc
```

The selected upstream tests cover Reed-Solomon encoding and updates,
finite-field arithmetic, RAID parity, CRC variants, compression and
memory routines. The consumer checks parity for a two-data, one-parity
encoding matrix.

[The test definitions](tests/upstream.bzl) register only in the root
workspace. [The consumer test](tests/consumer.sh) loads the port through
a local dependency, runs both static PIC and shared executables, and
checks that the dynamic loader resolves the library under `buck-out`.
