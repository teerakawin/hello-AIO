#include <iostream>
#include <string>

int main(int argc, char* argv[]) {
    std::string message = "hello";

    for (int i = 1; i < argc; ++i) {
        std::string arg = argv[i];

        if (arg == "--help" || arg == "-h") {
            std::cout
                << "Usage: hello [options] [message]\n"
                << "Options:\n"
                << "  -h, --help       Show this help message\n"
                << "  -v, --version    Show version info\n"
                << "  -c, --change     Change the output\n"
                << "  -g, --greeting   Does the same thing as --change\n";
            return 0;
        }
        // Version
        else if (arg == "--version" || arg == "-v") {
            std::cout << "hello 1.0.0\n";
            return 0;
        }
        // Change
        else if (arg == "--change" || arg == "-c") {
            if (i + 1 >= argc) {
                std::cerr << argv[0]
                          << ": -c, --change requires a message\n";
                return 1;
            }

            message = argv[++i];
        }
        // Greeting
        else if (arg == "--greeting" || arg == "-g") {
            if (i + 1 >= argc) {
                std::cerr << argv[0]
                          << ": -g, --greeting requires a message\n";
                return 1;
            }

            message = argv[++i];
        }
        // Unknown option
        else if (!arg.empty() && arg[0] == '-') {
            std::cerr << argv[0] << ": unknown option: " << arg << '\n';
            return 1;
        }
        // Positional message
        else {
            message = arg;
        }
    }

    std::cout << message << '\n';
    return 0;
}

