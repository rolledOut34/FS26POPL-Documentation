grammar Python;

//start
program :  line (NEWLINE line)* (NEWLINE)* EOF;

//intend to expand this with statements and such later
line : COMMENT
	| assign
	| if
	| loop;

assign : VAR '=' (stoken | token)
	| VAR '+=' (stoken | token)
	| VAR '-=' (stoken | token)
	| VAR '*=' (stoken | token)
	| VAR '/=' (stoken | token)
	| VAR '%=' (stoken | token);

if : 'if' '('? condition ')'? (('and' | 'or') '('? condition ')'? )*  ':' internal ((NEWLINE) (elif | else))?;

elif : 'elif'  '('? condition ')'? (('and' | 'or') '('? condition ')'? )*  ':' internal ((NEWLINE) (elif | else))?;

else: 'else' ':' internal;

//working on deliverable 3
loop : 'while' '('? condition ')'? (('and' | 'or') '('? condition ')'? )*  ':' internal
	| 'for' VAR 'in' (VAR | 'range' '(' INT (',' INT)? ')') ':' internal;

condition : (stoken | VAR) '<' (stoken | VAR)
	| (stoken | VAR) '>' (stoken | VAR)
	| (stoken | VAR) '==' (stoken | VAR)
	| (stoken | VAR) '!=' (stoken | VAR)
	| (stoken | VAR) '<=' (stoken | VAR)
	| (stoken | VAR) '>=' (stoken | VAR)
	| 'not' (stoken | VAR)
	| (stoken | VAR);

internal : (NEWLINE INDENT line0)+;

line0 : COMMENT
	| assign
	| if0
	| loop0;
	
if0 : 'if' '('? condition ')'? (('and' | 'or') '('? condition ')'? )*  ':' internal0 ((NEWLINE INDENT) (elif0 | else0))?;

elif0 : 'elif'  '('? condition ')'? (('and' | 'or') '('? condition ')'? )*  ':' internal0 ((NEWLINE INDENT) (elif0 | else0))?;

else0: 'else' ':' internal0;

loop0 : 'while' '('? condition ')'? (('and' | 'or') '('? condition ')'? )*  ':' internal0
	| 'for' VAR 'in' (VAR | 'range' '(' INT (',' INT)? ')') ':' internal0;

internal0 : (NEWLINE INDENT INDENT line1)+;

line1 : COMMENT
	| assign
	| if1
	| loop1;
	
if1 : 'if' '('? condition ')'? (('and' | 'or') '('? condition ')'? )*  ':' internal1 ((NEWLINE INDENT INDENT) (elif1 | else1))?;

elif1 : 'elif'  '('? condition ')'? (('and' | 'or') '('? condition ')'? )*  ':' internal1 ((NEWLINE INDENT INDENT) (elif1 | else1))?;

else1: 'else' ':' internal1;

loop1 : 'while' '('? condition ')'? (('and' | 'or') '('? condition ')'? )*  ':' internal1
	| 'for' VAR 'in' (VAR | 'range' '(' INT (',' INT)? ')') ':' internal1;

internal1 : (NEWLINE INDENT INDENT INDENT line2)+;

line2 : COMMENT
	| assign
	| if2
	| loop2;
	
if2 : 'if' '('? condition ')'? (('and' | 'or') '('? condition ')'? )*  ':' internal2 ((NEWLINE INDENT INDENT INDENT) (elif2 | else2))?;

elif2 : 'elif'  '('? condition ')'? (('and' | 'or') '('? condition ')'? )*  ':' internal2 ((NEWLINE INDENT INDENT INDENT) (elif2 | else2))?;

else2: 'else' ':' internal2;

loop2 : 'while' '('? condition ')'? (('and' | 'or') '('? condition ')'? )*  ':' internal2
	| 'for' VAR 'in' (VAR | 'range' '(' INT (',' INT)? ')') ':' internal2;

internal2 : (NEWLINE INDENT INDENT INDENT INDENT line3)+;
//stoken short for simple token, allows seperation of certain tokens from one another in other rules
line3 : COMMENT
	| assign
	| if3
	| loop3;
	
if3 : 'if' '('? condition ')'? (('and' | 'or') '('? condition ')'? )*  ':' internal3 ((NEWLINE INDENT INDENT INDENT INDENT) (elif3 | else3))?;

elif3 : 'elif'  '('? condition ')'? (('and' | 'or') '('? condition ')'? )*  ':' internal3 ((NEWLINE INDENT INDENT INDENT INDENT) (elif3 | else3))?;

else3: 'else' ':' internal3;

loop3 : 'while' '('? condition ')'? (('and' | 'or') '('? condition ')'? )*  ':' internal3
	| 'for' VAR 'in' (VAR | 'range' '(' INT (',' INT)? ')') ':' internal3;

internal3 : (NEWLINE INDENT INDENT INDENT INDENT INDENT line4)+;

line4 : COMMENT
	| assign;

stoken : INT
	|BOOL
	| FLOAT
	| STRING;

token : array
	| VAR
	| expr;

array : '[' stoken (',' stoken)* ']';

expr : (VAR | stoken) (OPERATOR (VAR | stoken))+;

// lexer rules
COMMENT : '#' ~[\r\n]*
	| '\'\'\'' .*? '\'\'\'';
STRING : '"' ~["\r\n]* '"'
	| '\'' ~['\r\n]* '\''
	| '""'
	| '\'\'';

BOOL : 'true' 
	| 'false'
	| 'True'
	| 'False';

VAR : [a-zA-Z_][a-zA-Z_0-9]*;

INT : '-'? [0-9]+;

FLOAT : '-'? [0-9]+ '.' [0-9]+;

OPERATOR : '-'
	| '+'
	| '*'
	| '/'
	| '%';

NEWLINE : ('\r'? '\n')+ ;

//NEWLINEINDENT : ('\r'? '\n' [ \t]+)+;

INDENT : (PSTAB | '\t');

//DEDENT : ;

PSTAB : '    ';

WS      : [ ] -> skip ; 
