Syntax Analyzer using LEX and YACC

Programs included:
- Arithmetic Expression Parser
- if–else Parser
- while Loop Parser


How to Run:
1. flex expr.l
2. bison -d expr.y
3. gcc lex.yy.c y.tab.c -o expr
4. ./expr

For statements:
1. flex stmt.l
2. bison -d stmt.y
3. gcc lex.yy.c y.tab.c -o stmt
4. ./stmt
