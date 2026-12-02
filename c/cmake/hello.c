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
            printf("CMake hello version 1.0.0 (1.0.2)\n");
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

