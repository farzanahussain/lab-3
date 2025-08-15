%option noyywrap

%{
//Roll Number: 1703xxx
//
%}

letter      [a-zA-Z]
digit       [0-9]
under       [_]
id          ({letter}|{under})({letter}|{digit}|{under})*
num         {digit}+
float_num   {digit}+"."{digit}+
ws          [ \t\r]+
newline     \n

%%

"auto"              {printf("%s -> AUTO\n", yytext);}
"break"             {printf("%s -> BREAK\n", yytext);}
"case"              {printf("%s -> CASE\n", yytext);}
"char"              {printf("%s -> CHAR\n", yytext);}
"const"             {printf("%s -> CONST\n", yytext);}
"continue"          {printf("%s -> CONTINUE\n", yytext);}
"default"           {printf("%s -> DEFAULT\n", yytext);}
"do"                {printf("%s -> DO\n", yytext);}
"double"            {printf("%s -> DOUBLE\n", yytext);}
"else"              {printf("%s -> ELSE\n", yytext);}
"enum"              {printf("%s -> ENUM\n", yytext);}
"extern"            {printf("%s -> EXTERN\n", yytext);}
"float"             {printf("%s -> FLOAT\n", yytext);}
"for"               {printf("%s -> FOR\n", yytext);}
"goto"              {printf("%s -> GOTO\n", yytext);}
"if"                {printf("%s -> IF\n", yytext);}
"inline"            {printf("%s -> INLINE\n", yytext);}
"int"               {printf("%s -> INT\n", yytext);}
"long"              {printf("%s -> LONG\n", yytext);}
"register"          {printf("%s -> REGISTER\n", yytext);}
"restrict"          {printf("%s -> RESTRICT\n", yytext);}
"return"            {printf("%s -> RETURN\n", yytext);}
"short"             {printf("%s -> SHORT\n", yytext);}
"signed"            {printf("%s -> SIGNED\n", yytext);}
"sizeof"            {printf("%s -> SIZEOF\n", yytext);}
"static"            {printf("%s -> STATIC\n", yytext);}
"struct"            {printf("%s -> STRUCT\n", yytext);}
"switch"            {printf("%s -> SWITCH\n", yytext);}
"typedef"           {printf("%s -> TYPEDEF\n", yytext);}
"union"             {printf("%s -> UNION\n", yytext);}
"unsigned"          {printf("%s -> UNSIGNED\n", yytext);}
"void"              {printf("%s -> VOID\n", yytext);}
"volatile"          {printf("%s -> VOLATILE\n", yytext);}
"while"             {printf("%s -> WHILE\n", yytext);}
"main"              {printf("%s -> MAIN_FUNCTION\n", yytext);}

"=="                {printf("%s -> EQ\n", yytext);}
"!="                {printf("%s -> NEQ\n", yytext);}
">="                {printf("%s -> GEQ\n", yytext);}
"<="                {printf("%s -> LEQ\n", yytext);}
"++"                {printf("%s -> INC\n", yytext);}
"--"                {printf("%s -> DEC\n", yytext);}
"&&"                {printf("%s -> AND\n", yytext);}
"||"                {printf("%s -> OR\n", yytext);}
">"                 {printf("%s -> GT\n", yytext);}
"<"                 {printf("%s -> LT\n", yytext);}
"="                 {printf("%s -> ASSIGN\n", yytext);}
"+"                 {printf("%s -> ADD\n", yytext);}
"-"                 {printf("%s -> SUB\n", yytext);}
"*"                 {printf("%s -> MUL\n", yytext);}
"/"                 {printf("%s -> DIV\n", yytext);}
"%"                 {printf("%s -> MOD\n", yytext);}
"&"                 {printf("%s -> BIT_AND\n", yytext);}
"|"                 {printf("%s -> BIT_OR\n", yytext);}
"^"                 {printf("%s -> BIT_XOR\n", yytext);}
"~"                 {printf("%s -> BIT_NOT\n", yytext);}
"!"                 {printf("%s -> NOT\n", yytext);}
"<<"                {printf("%s -> SHIFT_LEFT\n", yytext);}
">>"                {printf("%s -> SHIFT_RIGHT\n", yytext);}

"("                 {printf("%s -> LPAREN\n", yytext);}
")"                 {printf("%s -> RPAREN\n", yytext);}
"{"                 {printf("%s -> LBRACE\n", yytext);}
"}"                 {printf("%s -> RBRACE\n", yytext);}
"["                 {printf("%s -> LSQUARE\n", yytext);}
"]"                 {printf("%s -> RSQUARE\n", yytext);}
";"                 {printf("%s -> SEMICOLON\n", yytext);}
","                 {printf("%s -> COMMA\n", yytext);}
"."                 {printf("%s -> DOT\n", yytext);}
"->"                {printf("%s -> ARROW\n", yytext);}

{float_num}         {printf("%s -> FLOAT_LITERAL\n", yytext);}
{num}               {printf("%s -> INTEGER_LITERAL\n", yytext);}
\"([^\"\\]|\\.)*\"  {printf("%s -> STRING_LITERAL\n", yytext);}
\'([^\'\\]|\\.)\'   {printf("%s -> CHAR_LITERAL\n", yytext);}

{id}                {printf("%s -> IDENTIFIER\n", yytext);}
{ws}                { /* skip whitespace */ }
{newline}           { /* skip newline */ }
"//".*              { /* skip single-line comment */ }
"/"([^]|\+[^/])\+"/"   { /* skip multi-line comment */ }

.                   {printf("%s -> UNKNOWN\n", yytext);}

%%
int main()
{
  yylex();
  return 0;
}