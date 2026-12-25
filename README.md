# hello-AIO

**hello but all in one.**

A collection of small `hello` programs implemented in different
programming languages and built with different build systems.

Each implementation is independent and can be built separately.

## Implementations

| Language | Build system / Assembler | Directory |
|----------|--------------|-----------|
| C        | CMake        | `c/cmake/` |
| C        | Autotools    | `c/make/` |
| C        | Meson        | `c/meson` |
| C++      | CMake        | `cpp/cmake` |
| C++      | Autotools    | `cpp/make` |
| C++      | Meson        | `cpp/meson` |
| Assembly | GNU assembler | `asm/x86_64-linux/` |
| Rust     | Cargo        | `rust/hello` |
| Python   | Autotools    | `python/make` |


## Building

### C with CMake

```sh
cd c/cmake
cmake -S . -B build/c-cmake
cmake --build build/c-cmake
./build/c-cmake/hello
```
### C with Autotools

```sh
cd c/make
./autogen.sh
./configure
make
./hello
```

### C with Meson

```sh
cd c/meson
meson setup build
cd build
meson compile
./hello
```

### C++ with CMake

```sh
cd cpp/cmake
cmake -S . -B build
cmake --build build
./build/hello
```

### C++ with Autotools

```sh
cd cpp/make
./autogen.sh
./configure
make
./hello
```

### C++ with Meson

```sh
cd cpp/meson
meson setup build
cd build
meson compile
./hello
```

### Assembly (x86_64) with GNU binutils

```sh
cd asm/x86_64-linux
as -o hello.o hello.s
ld -o hello hello.o
./hello
```

### Assembly (x86_64) with NASM

```sh
cd asm/x86_64-linux
nasm -f elf64 hello.asm -o hello.o
ld hello.o -o hello
```

### Rust

```sh
cd rust/hello
cargo build
```

### Python with Autotools
im sorry but i forgot how :sob:



# License
See LICENSE
no wonder

# Confusion
See CONFUSION.md to see some creator/commiter notes
