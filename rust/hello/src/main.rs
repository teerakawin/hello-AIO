
use std::env;
use std::process;

fn main() {
    let args: Vec<String> = env::args().collect();
    let mut message = String::from("hello");
    let mut i = 1;

    while i < args.len() {
        let arg = &args[i];

        if arg == "--help" || arg == "-h" {
            println!(
                "Usage: hello [options] [message]\n\
                 Options:\n\
                 \x20 -h, --help       Show this help message\n\
                 \x20 -v, --version    Show version info\n\
                 \x20 -c, --change     Change the output\n\
                 \x20 -g, --greeting   Does the same thing as --change"
            );
            return;
        } else if arg == "--version" || arg == "-v" {
            println!("hello 1.0.0");
            return;
        } else if arg == "--change" || arg == "-c" {
            if i + 1 >= args.len() {
                eprintln!("{}: -c, --change requires a message", args[0]);
                process::exit(1);
            }

            i += 1;
            message = args[i].clone();
        } else if arg == "--greeting" || arg == "-g" {
            if i + 1 >= args.len() {
                eprintln!("{}: -g, --greeting requires a message", args[0]);
                process::exit(1);
            }

            i += 1;
            message = args[i].clone();
        } else if arg.starts_with('-') {
            eprintln!("{}: unknown option: {}", args[0], arg);
            process::exit(1);
        } else {
            message = arg.clone();
        }

        i += 1;
    }

    println!("{}", message);
}

