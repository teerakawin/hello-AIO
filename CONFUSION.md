# Confusion in hello-AIO

This file explains a few things that may be confusing when building or installing `hello-AIO`.

## Assembly

**Do not use NASM to assemble the x86-64 implementation.**

The assembly source uses GNU assembler (GNU binutils) syntax, not NASM syntax.

Build it with:

```sh
as -o hello.o hello.s
ld -o hello hello.o
```

## Installing

Not every implementation has the same installation process. Check the build system's configuration to see whether installation rules are available.

### Autotools

To configure the installation prefix, use:

```sh
./configure --prefix="$HOME/.local"
make
make install
```

Replace `$HOME/.local` with the directory where you want to install the program.

### CMake

Set the installation prefix when configuring the project:

```sh
cmake -S . -B build -DCMAKE_INSTALL_PREFIX="$HOME/.local"
cmake --build build
cmake --install build
```

**Note:** Installation requires the project to define the appropriate install rules. A configured prefix alone does not create those rules.
