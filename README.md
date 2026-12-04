# C Language Lexical Analyzer Using Flex

## Project Overview
This project implements a Lexical Analyzer for the C programming language using FLEX. It reads a C source file and identifies different lexical elements (tokens) using regular expressions.

The analyzer classifies keywords, identifiers, numbers, literals, operators, preprocessor directives, header files, separators, and brackets.

## Objectives
- Understand the concept of lexical analysis.
- Implement a lexical analyzer using FLEX.
- Recognize C language keywords and identifiers.
- Identify different types of operators.
- Recognize integer and floating-point numbers.
- Handle single-line and multi-line comments.
- Detect invalid symbols as lexical errors.

## Features
- Preprocessor directive recognition.
- Header file recognition.
- C keyword classification.
- Identifier recognition.
- Integer and floating-point number detection.
- String and character literal recognition.
- Arithmetic, relational, logical, assignment, and bitwise operators.
- Increment and decrement operators.
- Separator and bracket recognition.
- Single-line comment identification.
- Multi-line comment ignoring.
- Whitespace handling.
- Lexical error detection.

## Technologies Used
- C Programming Language
- FLEX (Fast Lexical Analyzer)
- GCC Compiler
- Command Prompt

## Project Structure

```text
C_Lexical_Analyzer/
│
├── lexer.l
├── lex.yy.c
├── input.c
├── test_comment_error.c
├── test_directives.c
├── test_keywords.c
├── test_operators.c
├── README.md
└── .gitignore
```

## Installation and Execution

### Requirements
- FLEX
- GCC Compiler
- Windows Command Prompt

### Step 1: Generate the Lexical Analyzer

```bash
flex lexer.l
```

### Step 2: Compile the Generated C File

```bash
gcc lex.yy.c
```

### Step 3: Run the Program

```bash
a.exe < input.c
```

## Sample Input

```c
#include <stdio.h>

int main()
{
    int a = 10;
    float b = 20.5;

    printf("Hello World");

    if (a >= 10 && b != 0)
    {
        a = a + 5;
    }

    return 0;
}
```

## Sample Output

The analyzer displays each lexeme with its corresponding token category.

Example:

| Lexeme | Token |
|---|---|
| int | Data Type Keyword |
| main | Identifier |
| 10 | Integer Number |
| 20.5 | Floating Number |
| >= | Relational Operator |
| && | Logical Operator |
| "Hello World" | String Literal |

## Limitations
- Does not perform syntax analysis.
- Does not create a symbol table.
- Does not support all complex numeric formats.
- Does not validate the complete structure of C programs.
- Nested comments are not supported.
- Some advanced C lexical formats require additional rules.

## Team Members

**Notre Dame University Bangladesh**  
Department of Computer Science and Engineering  
Batch: CSE 23

1. Nusrat Jahan Maliha
2. Ambarin Amir Sneha
3. Nurul Alam Ador

**Course:** Compiler Design Lab  
**Course Code:** 0613-1108

## Conclusion

This project demonstrates the implementation of a C language lexical analyzer using FLEX. It provides practical knowledge of regular expressions, token recognition, and the lexical analysis phase of compiler design.