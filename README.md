# hello-AIO

**hello but all in one.**

A collection of small `hello` programs implemented in different
programming languages and built with different build systems.

Each implementation is independent and can be built separately.

## Implementations

| Language | Build system | Directory |
|----------|--------------|-----------|
| C        | CMake        | `c/cmake/` |
| C        | Autotools    | `c/make/` |


## Building

### C with CMake

```sh
cmake -S c/cmake -B build/c-cmake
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

# License
See LICENSE
