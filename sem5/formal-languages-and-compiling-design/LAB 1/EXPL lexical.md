# LEXICAL PART

Alphabet:
  - all alphanumerical characters (a-z, A-Z, 0-9)
  - the '$', '_' and '-' characters

Lexic:
  - reserved words: ARITH, IO, COMPARISON, EXEC, FDS, NUMBERS, STRINGS, FLOW, ARRAY
  - special tokens for:
    - separators: ';'
    - commenting: '!'
    - all-inclusion operator: '[]'
    - variable declarator: '$'
    - variable declaration assignment operator: '='
    - code blocks: '{}'
    - anonymous function signaler: '=>'
  - reserved words; subclasses: ARITH.sum(x, y), ARITH.subtraction(x, y), ARITH.division(x, y), ARITH.modulo(x, y), ARITH.multiplication(x, y), IO.in(var, type, fd), IO.out(var, type, fd), COMPARISON.equals(x, y), COMPARISON.greaterthan(x, y), COMPARISON.lowerthan(x, y), COMPARISON.lower(x, y), COMPARISON.greater(x, y), COMPARISON.different(x, y),
EXEC.startpoint(), EXEC.declfunc(funcname, ins, outs), FDS.stdin, FDS.stdout, NUMBERS.integer, NUMBERS.real, STRINGS.character, STRINGS.string, FLOW.seqloop(start; end; step), FLOW.if(cond), FLOW.else, FLOW.elif(cond), FLOW.while(cond),
ARRAY.type(type)

  - identifiers:
    - the name of a variable, starting with a '$' to signify that it's a variable.
    - the rule is:
      - identifier ::= "$"letter{letter}{digit} | "$"digit{letter}{digit}
      - letter ::= "A" | "B" | ... | "Z" | "a" | "b" | ... | "z"
      - digit ::= "0" | "1" | ... | "9"
    
  - constants:
    - integers:
      - number ::= "+"numcomp | "-"numcomp | numcomp
      - numcomp ::= "0" | nonzerodigit{digit}
      - nonzerodigit ::= "1" | "2" | ... | "9"
    - characters:
      - character ::= 'letter' | 'digit'
    - strings:
      - declstring ::= "string"
      - string ::= char{string}
      - char ::= letter | digit
