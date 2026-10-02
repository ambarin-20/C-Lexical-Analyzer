%{
#include<stdio.h>
%}

%x COMMENT

digit [0-9]
letter [A-Za-z_]

%%

"#include" {
    printf("%-20s Preprocessor Directive\n", yytext);
}

"<stdio.h>"|"<stdlib.h>"|"<math.h>"|"<string.h>"|"<ctype.h>"|"<time.h>" {
    printf("%-20s Header File\n", yytext);
}

"<stdbool.h>"|"<limits.h>"|"<float.h>"|"<stddef.h>"|"<stdint.h>" {
    printf("%-20s Header File\n", yytext);
}

"//"[^\n]* {
    printf("%-20s Single-line Comment\n", yytext);
}

"/*" {
    BEGIN(COMMENT);
}

<COMMENT>"*/" {
    BEGIN(INITIAL);
}

<COMMENT>\n {
}

<COMMENT>. {
}

\"([^\\\n]|\\.)*\" {
    printf("%-20s String Literal\n", yytext);
}

\'([^\\\n]|\\.)\' {
    printf("%-20s Character Literal\n", yytext);
}

"int"|"char"|"float"|"double"|"void"|"short"|"long"|"signed"|"unsigned" {
    printf("%-20s Data Type Keyword\n", yytext);
}

"if"|"else"|"switch"|"case"|"default"|"for"|"while"|"do"|"break"|"continue"|"return"|"goto" {
    printf("%-20s Control Flow Keyword\n", yytext);
}

"auto"|"register"|"static"|"extern" {
    printf("%-20s Storage Class Keyword\n", yytext);
}

"struct"|"union"|"enum"|"typedef" {
    printf("%-20s User Defined Type Keyword\n", yytext);
}

"const"|"volatile" {
    printf("%-20s Qualifier Keyword\n", yytext);
}

"inline"|"restrict" {
    printf("%-20s C99 Keyword\n", yytext);
}

"_Alignas"|"_Alignof"|"_Atomic"|"_Bool"|"_Generic"|"_Imaginary"|"_Complex" {
    printf("%-20s C11 Keyword\n", yytext);
}

"sizeof" {
    printf("%-20s Special Operator\n", yytext);
}

{letter}({letter}|{digit})* {
    printf("%-20s Identifier\n", yytext);
}

{digit}+\.{digit}+ {
    printf("%-20s Floating Number\n", yytext);
}

{digit}+ {
    printf("%-20s Integer Number\n", yytext);
}

"++"|"--" {
    printf("%-20s Increment/Decrement Operator\n", yytext);
}

"<="|">="|"=="|"!="|"<"|">" {
    printf("%-20s Relational Operator\n", yytext);
}

"&&"|"||"|"!" {
    printf("%-20s Logical Operator\n", yytext);
}

"+="|"-="|"*="|"/="|"%="|"="|"&="|"|="|"^="|"<<="|">>=" {
    printf("%-20s Assignment Operator\n", yytext);
}

"<<"|">>" {
    printf("%-20s Bitwise Shift Operator\n", yytext);
}

"&"|"|"|"^"|"~" {
    printf("%-20s Bitwise Operator\n", yytext);
}

"+"|"-"|"*"|"/"|"%" {
    printf("%-20s Arithmetic Operator\n", yytext);
}

"?"|":" {
    printf("%-20s Conditional Operator\n", yytext);
}

";"|"," {
    printf("%-20s Separator\n", yytext);
}

"("|")" {
    printf("%-20s Parentheses\n", yytext);
}

"{"|"}" {
    printf("%-20s Curly Bracket\n", yytext);
}

"["|"]" {
    printf("%-20s Square Bracket\n", yytext);
}

[ \t\n]+ {
}

. {
    printf("%-20s Lexical Error\n", yytext);
}

%%

int yywrap()
{
    return 1;
}

int main()
{
    printf("%-20s TOKEN\n", "LEXEME");
    printf("------------------------------------------\n");

    yylex();

    return 0;
}