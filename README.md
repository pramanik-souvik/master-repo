# Polyglot Programming Journey

This repository is where I learn programming languages side by side. Each of the 16 languages gets its own folder with a set of short concept demos (`small_codes`) and a few mini projects, mostly command-line tools that read and write local files. The point is to see how the same ideas (data structures, file I/O, OOP, error handling, concurrency) look in each language, not to ship production software.

![Languages](https://img.shields.io/badge/languages-16-blue)
![License](https://img.shields.io/badge/license-MIT-green)

## Languages and projects

| Folder | Concept demos | Mini projects |
|---|---|---|
| [`C`](C) | 11 | Bank account, student management, tic-tac-toe |
| [`CPP`](CPP) | 11 | Expense tracker, library management, mini chat app |
| [`C#`](C%23) | 10 | Calculator, student management, to-do list |
| [`Java`](Java) | 30+ | File downloader (CLI + GUI), hotel booking system (CLI + GUI), student info system (CLI + GUI) |
| [`Kotlin`](Kotlin) | 10 | Currency converter, contact book, expense tracker |
| [`Swift`](Swift) | 10 | CLI dictionary, JSON formatter, calculator |
| [`ObjectiveC`](ObjectiveC) | 10 | CLI calculator, note taking, file organizer |
| [`GoLang`](GoLang) | 10 | Mini web server, password manager, URL shortener |
| [`Rust`](Rust) | 9 | File encryptor, JSON parser, JSON user manager, to-do list (Cargo projects) |
| [`JavaScript`](JavaScript) | 10 | CLI quiz, JSON formatter, Markdown parser |
| [`TypeScript`](TypeScript) | 10 | Contact manager, JSON validator, Electron notes app |
| [`Ruby`](Ruby) | 10 | Task manager, contact book, currency converter |
| [`Julia`](Julia) | 10 | CLI calculator, CSV data analyzer, number guessing game |
| [`R-Lang`](R-Lang) | 10 | CSV data cleaner, data visualizer, Shiny stats dashboard |
| [`ShellScripting`](ShellScripting) | 10 | Automated backup, log cleaner, server health monitor |
| [`BrainFuck-Lang`](BrainFuck-Lang) | 10 | ASCII counter, text echo, mini calculator |

Some folders and projects have their own README with more detail.

## Repository structure

```
master-repo/
├── <Language>/
│   ├── small_codes/  (or Small_Codes/)   short, single-concept programs
│   ├── projects/     (or Projects/)      mini projects, one folder or file each
│   └── README.md                         notes for that language (where present)
└── README.md
```

Data files that sit next to the code (`students.txt`, `todos.json`, `expenses.csv` and so on) are sample inputs and outputs written by the programs.

## Running the code

Each language needs its own toolchain. Typical commands:

```bash
gcc C/projects/tic_tac_toe/main.c -o tic_tac_toe && ./tic_tac_toe
g++ CPP/projects/expense_tracker/main.cpp -o expense_tracker && ./expense_tracker
javac Java/small_codes/Factorial.java && java -cp Java/small_codes Factorial
go run GoLang/projects/url_shortener.go
cd Rust/projects/to_do_list && cargo run
node JavaScript/projects/CLI_Quiz_App/main.js
npx ts-node TypeScript/projects/JSON_Validator/main.ts
kotlinc Kotlin/projects/Expense_Tracker/main.kt -include-runtime -d app.jar && java -jar app.jar
swift Swift/Projects/Simple_Calculator/main.swift
ruby Ruby/Projects/CLI_Task_Manager.rb
julia Julia/Projects/CLI_Calculator/main.jl
Rscript R-Lang/projects/data_visualizer/main.R
bash ShellScripting/projects/server_health_monitor.sh
```

C# projects run with `dotnet run` inside a console project, Objective-C files compile with `clang -framework Foundation`, and the Brainfuck programs need any Brainfuck interpreter.

## License

Released under the [MIT License](LICENSE).

## Author

Souvik Pramanik, Research Assistant at North South University, Dhaka. GitHub: [@pramanik-souvik](https://github.com/pramanik-souvik)
