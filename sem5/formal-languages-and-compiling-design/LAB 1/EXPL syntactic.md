# SYNTACTICAL PART:

! CLASS.* means that all functions within the class apply to this.
! IDENTIFIER ::= "$"letter{letter}{digit} | "$"digit{letter}{digit}
! NUMBER and STRING and CHARACTER are defined under lexical part.

program ::= "EXEC.entrypoint() => {declarationlist ";" stmtlist}"

type ::= "NUMBERS.integer" | "NUMBERS.real" | "STRINGS.character" | "STRINGS.string"
arraytype ::= "ARRAY.type(type)"
declarationtype ::= type | arraytype
declarationstmt ::= declarationtype IDENTIFIER
declarationlist ::= declarationstmt | declarationstmt ";" declarationlist

condition ::= "COMPARISON.*" | "COMPARISON.*(condition)"
expression ::= "ARITH.*"(NUMBER, NUMBER) | "ARITH.*(expression, NUMBER)" | NUMBER | CHARACTER | STRING

ifstmt ::= "FLOW.if(condition) => compoundstmt [FLOW.elif(condition) => compoundstmt] [FLOW.else => compoundstmt]"
whilestmt ::= "FLOW.while(condition) => compoundstmt"
forstmt ::= "FLOW.seqloop(IDENTIFIER, IDENTIFIER, expression) => compoundstmt"
iostmt ::= "IO.in(IDENTIFIER, declarationtype, "FDS.*")" | "IO.out(IDENTIFIER, declarationtype, "FDS.*")"
assignmentdeclarationstmt ::= declarationstmt "=" expression

stmt ::= onelinestmt | structstmt
stmtlist ::= stmt | stmt ';' stmtlist
onelinestmt ::= assignmentdeclarationstmt | iostmt
compoundstmt ::= {stmtlist}
structstmt ::= ifstmt | whilestmt | forstmt | compoundstmt
