**Make sure to read hello1 first for uhhh explaining**

# C & C++ `hello` Documentation
well uhh yeah

Parts in hello2 document
|part|what is it|
|----|----------|
| Code | explaining how to code works |
| Using | explain how to use `hello` |
| Version | self explaitory (can't spell) |
| Summary | self explaitory (also can't spell |

## Code
Inside of the hello code is dependening on what kind of C is it like is it C or C++ .
The *really* change is the headers and the code BUT it is still pretty much the same thing.
the inside of the code is this
C:
```c
#include <stdio.h>
#include <string.h>

int main(int argc, char *argv[]) {
    const char *message = "hello";

    // 1. Parse arguments
    for (int i = 1; i < argc; i++) {

        // Help
        if (strcmp(argv[i], "--help") == 0 ||
            strcmp(argv[i], "-h") == 0) {
            printf("Usage: %s [options] [message]\n", argv[0]);
            printf("Options:\n");
            printf("  -h, --help     Show this help message\n");
            printf("  -v, --version  Show version info\n");
            printf("  -c, --change   Change the output\n");
            printf("  -g, --greeting Does the same thing as the --change\n");
            return 0;
        }

        // Version
        else if (strcmp(argv[i], "--version") == 0 ||
                 strcmp(argv[i], "-v") == 0) {
            printf("hello version 1.0.0\n");
            return 0;
        }

        // Change
        else if (strcmp(argv[i], "--change") == 0 ||
                 strcmp(argv[i], "-c") == 0) {
            if (i + 1 >= argc) {
                fprintf(stderr, "%s: -c requires a message\n", argv[0]);
                return 1;
            }

            message = argv[++i];
        }

        // Greeting
        else if (strcmp(argv[i], "--greeting") == 0 ||
                strcmp(argv[i], "-g") == 0) {
            if (i + 1 >= argc) {
                fprintf(stderr, "%s: -g requires a message\n", argv[0]);
                return 1;
            }

            message = argv[++i];
        }

        // Unknown
        else if (argv[i][0] == '-') {
            fprintf(stderr, "%s: unknown option: %s\n",
                    argv[0], argv[i]);
            return 1;
        }

        // Positional
        else {
            message = argv[i];
        }
    }

    // 2. Normal
    printf("%s\n", message);

    return 0;
}
```
Let's do some explaining.
The `#include` parts are the headers that does the stuff, `stdio.h` is the text output while `string.h` does the kinda input part
```c
int main(int argc, char *argv[]) {
    const char *message = "hello";
```
This part initialized uhh stuff like argc and so on, the message hello is the when you just type `hello` normally.

```c
// Help
 if (strcmp(argv[i], "--help") == 0 ||
            strcmp(argv[i], "-h") == 0) {
            printf("Usage: %s [options] [message]\n", argv[0]);
            printf("Options:\n");
            printf("  -h, --help     Show this help message\n");
            printf("  -v, --version  Show version info\n");
            printf("  -c, --change   Change the output\n");
            printf("  -g, --greeting Does the same thing as the --change\n");
            return 0;
        }
```
This is the help flag and what it does is *really* just output what flag does like -v and -c .

```c
// Version
        else if (strcmp(argv[i], "--version") == 0 ||
                 strcmp(argv[i], "-v") == 0) {
            printf("hello version 1.0.0\n");
            return 0;
        }
```
This is the version flag, it shows the version basically.

```c
// Change
        else if (strcmp(argv[i], "--change") == 0 ||
                 strcmp(argv[i], "-c") == 0) {
            if (i + 1 >= argc) {
                fprintf(stderr, "%s: -c requires a message\n", argv[0]);
                return 1;
            }

            message = argv[++i];
        }
```
This is the change flag, what it does is change the output of instead of `hello` to whatever you put into it.
Also greeting it's the same so i will not include greeting flag.

```c
// Unknown
        else if (argv[i][0] == '-') {
            fprintf(stderr, "%s: unknown option: %s\n",
                    argv[0], argv[i]);
            return 1;
        }
```
Self explaintory.

```c
// Positional
        else {
            message = argv[i];
        }
```
Also self explaintory

```c
// 2. Normal
    printf("%s\n", message);

    return 0;
```
And this is the output and it ends here

For C++ though i changed the lib and fix syntaxes. (not gonna lie i don't know if syntax is the correct word)
Which i will not explain because it pretty much the same but different.

## Using
if YOU was going to use `hello` these are the commands.
`-h, --help` Show help message which shows options that you can use
`-v, --version` Show version because yes
`-c, --change` Changes the output from just `hello` to whatever you inputted
`-g, --greeting` Does the same thing as -c, --change
`nothing` output `hello` Also no nothing is not a option idk what to put there to uhh make you understand

## Version 
Documentation V1.0.0
Hello V1.0.0

## Summary
hello is a software that output hello but also does something else too

### author
writer: teerakawin
