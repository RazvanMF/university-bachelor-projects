# EXPL - Explicit Programming Language
Starting idea:
- we'll take the C programming language, and make it as verbose and explicit as possible.
- any and all operations and keywords are stored inside **DOMAINS**.
- the file extension will be `.expl`

For example, we have the following domains for now:
- `EXEC`: holds the entrypoint for the whole program, as well as the declared functions.
- `ARITH`: holds all arithmetic operators, in function variant (i.e. + becomes ARITH.sum(x, y), which will return x + y).
- `FLOW`: holds all commands that would affect the program's flow (e.g. if statements, while statements, returns).
- `COMPARISON`: holds all comparison operators, similar to `ARITH`
- `LOGIC`: holds all things logic related (i.e. you'd find NOT, AND, FALSE and TRUE here).
- `FDS`: holds file descriptors, for now only STDIN, STDOUT and STDERR.
- `IO`: holds all operations that ask for user input or that write to the screen (or files, but that'll be determined later).
- `NUMBERS`: holds the type of numbers that can be declared.

Possible Changes:
- the variables might have a special sign at the start of their name in the future, this might help with parsing.