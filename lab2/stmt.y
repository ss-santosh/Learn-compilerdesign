%{
#include <stdio.h>
#include <stdlib.h>
int yylex();
void yyerror(const char *s);
%}

%token IF ELSE WHILE ID RELOP
%%

program : stmt
        ;

stmt : IF '(' cond ')' stmt ELSE stmt
     | IF '(' cond ')' stmt
     | WHILE '(' cond ')' stmt
     | ID ';'
     ;

cond : ID RELOP ID
     ;
%%

int main() {
    printf("Enter statement: ");
    yyparse();
    printf("Valid statement\n");
}
void yyerror(const char *s) {
    printf("Invalid statement\n");
}
