#!/usr/bin/env python3

import sys


def main():
    message = "hello"
    argv = sys.argv
    argc = len(argv)

    # 1. Parse arguments
    i = 1
    while i < argc:

        # Help
        if argv[i] == "--help" or argv[i] == "-h":
            print(f"Usage: {argv[0]} [options] [message]")
            print("Options:")
            print("  -h, --help     Show this help message")
            print("  -v, --version  Show version info")
            print("  -c, --change   Change the output")
            print("  -g, --greeting Does the same thing as the --change")
            return 0

        # Version
        elif argv[i] == "--version" or argv[i] == "-v":
            print("hello version 1.0.0")
            return 0

        # Change
        elif argv[i] == "--change" or argv[i] == "-c":
            if i + 1 >= argc:
                print(
                    f"{argv[0]}: -c requires a message",
                    file=sys.stderr,
                )
                return 1

            i += 1
            message = argv[i]

        # Greeting
        elif argv[i] == "--greeting" or argv[i] == "-g":
            if i + 1 >= argc:
                print(
                    f"{argv[0]}: -g requires a message",
                    file=sys.stderr,
                )
                return 1

            i += 1
            message = argv[i]

        # Unknown
        elif argv[i].startswith("-"):
            print(
                f"{argv[0]}: unknown option: {argv[i]}",
                file=sys.stderr,
            )
            return 1

        # Positional
        else:
            message = argv[i]

        i += 1

    # 2. Normal
    print(message)

    return 0


if __name__ == "__main__":
    import sys
    sys.exit(main())

