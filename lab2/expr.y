%{
#include <stdio.h>
#include <stdlib.h>
int yylex();
void yyerror(const char *s);
%}

%token ID
%%

E : E '+' T
  | E '-' T
  | T
  ;

T : T '*' F
  | T '/' F
  | F
  ;

F : '(' E ')'
  | ID
  ;
%%

int main() {
    printf("Enter statement: ");
    if (yyparse()== 0)
        printf("Valid statement\n");
    return 0;
}

void yyerror(const char *s) {
    printf("Invalid statement\n");
}
