# FS26POPL-Documentation
## Project Description
Team Members: Simon Do, Gregory Jacobs, Tim Peters, Jonah Richards
<br/>Date: 12/17/2026

<br/>Class: Principles of Programming Languages (FS2026 CS_4450)
<br/>Instructor: Prof. Ekincan Ufuktepe (Ekin)
<br/>Project: Parser for Python Programming Language

This repository serves as documentation for our project. The project implements a parser for a simplified version of Python 3 by creating a grammar definition written in ANTLR's .g4 format to recognize and analyze Python-like source code. The purpose of this project is to demonstrate how a set of grammar rule can be used to recognize the structure and syntax of a programming language. The resulting parse tree provides a graphical representation of how an inputted source code is interpreted according to the grammar we've written.

The grammar supports several core Python language principles, including:
<br/>** Variable assignments and arithmetic operations
<br/>** Comparison and logical operators
<br/>** Conditional statements, loops, and nested loops
<br/>** Simple indentation, newline handling, and comments

## Requirements
This project uses ANTLR Lab, an online environment that allows users to test ANTLR grammars without installing ANTLR or its dependencies locally.
<br/>** Internet connection
<br/>** Web browser (ex: Chrome, Safari, Firefox)
<br/>** Access to ANTLR Lab website

No additional libraries/installations are needed on one's local machine. The ANTLR environment is already provided in the online ANTLR Lab website. The grammar file is provided in the project's repository in 'Python-3.g4'

## How to Run the Parser
** 1: Access http://lab.antlr.org/ in web browser.
<br/>** 2: Delete the existing code in both Lexer and Parser sections
<br/>** 3: Go to the grammar file in the repository titled 'Python-3.g4'
<br/>** 4: Copy all of the contents and paste it in Parser section of ANTLR Lab
<br/>** 5: Run the program

The output will be a visual parse tree, demonstrating how the grammar interprets the sample code. You can replace the input sample code with other Python code to experiment with other parts of the grammar, such as conditionals, loops, and indentation.

## Video Demo
The video demo can be accessed through the link below.

https://www.youtube.com/watch?v=a-wObcsRhDE



