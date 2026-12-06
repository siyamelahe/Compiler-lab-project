%{
#include <stdio.h>
#include <stdlib.h>
#include "calc.tab.h"
%}

%option noyywrap
%option yylineno

%%
[0-9]+(\.[0-9]+)?   { yylval.dval = atof(yytext); return NUMBER; }
[-+*/^()\n]         { return yytext[0]; }
[ \t\r]+            ;
.                   { fprintf(stderr, "Line %d: invalid character '%s'\n", yylineno, yytext); }
%%