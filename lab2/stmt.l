%{
#include "y.tab.h"
%}

%%
"if"            return IF;
"else"          return ELSE;
"while"         return WHILE;
"=="|"!="|"<"|">"|"<="|">="  return RELOP;
[a-zA-Z][a-zA-Z0-9]*         return ID;
";"             return ';';
"("             return '(';
")"             return ')';
[ \t\n]         ;
.               return yytext[0];
%%

int yywrap() {
    return 1;
}
