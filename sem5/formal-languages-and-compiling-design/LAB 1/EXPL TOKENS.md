# TOKEN PART

- reserved words: ARITH, IO, COMPARISON, EXEC, FDS, NUMBERS, STRINGS, FLOW, ARRAY
- subfunctions: ARITH.sum(x, y), ARITH.subtraction(x, y), ARITH.division(x, y), ARITH.modulo(x, y), ARITH.multiplication(x, y), IO.in(var, type, fd), IO.out(var, type, fd), COMPARISON.equals(x, y), COMPARISON.greaterthan(x, y), COMPARISON.lowerthan(x, y), COMPARISON.lower(x, y), COMPARISON.greater(x, y), COMPARISON.different(x, y),
EXEC.startpoint(), EXEC.declfunc(funcname, ins, outs), FDS.stdin, FDS.stdout, NUMBERS.integer, NUMBERS.real, STRINGS.character, STRINGS.string, FLOW.seqloop(start; end; step), FLOW.if(cond), FLOW.else, FLOW.elif(cond), FLOW.while(cond),
ARRAY.type(type)
- command separators: ';'
- comments: '!'
- all-inclusion operator: '[]'
- variable declaration: '$'
- variable declaration assignment operator: '='
- code blocks: '{}'
- anonymous function signaler: '=>'