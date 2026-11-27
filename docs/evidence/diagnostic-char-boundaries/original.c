#include <stdio.h>
#include <limits.h>
#include <assert.h>
static char yytext[2];
static int iscan, parse_error;
static void
yyerror(const char *s)
{	int i;
	printf("expr: %s\n%s\n", s, yytext);
	for (i = 0; i < iscan; i++)
	{	printf(" ");
	}
	printf("^\n<%d>", yytext[iscan]);
	iscan = 0;
	parse_error++;
}
int main(void) { assert(CHAR_MIN == -128); for (int byte=0; byte<256; byte++) { yytext[0]=(char)byte; yyerror("fixture"); } assert(parse_error==256); return 0; }
