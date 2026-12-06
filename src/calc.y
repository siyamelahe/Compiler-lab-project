%{
#include <stdio.h>
#include <math.h>
int yylex(void);
void yyerror(const char *s);
extern int yylineno;
%}

%union { double dval; }

%token <dval> NUMBER
%type  <dval> expr

%left '+' '-'
%left '*' '/'
%right UMINUS
%right '^'

%%
input
    : /* empty */
    | input line
    ;

line
    : '\n'
    | expr '\n'     { printf("Result = %g\n", $1); }
    | error '\n'    { yyerrok; }
    ;

expr
    : NUMBER
    | expr '+' expr { $$ = $1 + $3; }
    | expr '-' expr { $$ = $1 - $3; }
    | expr '*' expr { $$ = $1 * $3; }
    | expr '/' expr {
          if ($3 == 0) { yyerror("division by zero"); YYERROR; }
          $$ = $1 / $3;
      }
    | expr '^' expr { $$ = pow($1, $3); }
    | '-' expr %prec UMINUS { $$ = -$2; }
    | '(' expr ')'  { $$ = $2; }
    ;
%%

void yyerror(const char *s) {
    fprintf(stderr, "Line %d: %s\n", yylineno, s);
}

int main(void) {
    return yyparse();
}