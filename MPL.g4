grammar MPL;        //dosya adıyla aynı olmalı (dosyalar g4 formatıyla kayıt edilir)

            //Parser
// 1 - Değişkenler begin'den sonra tanımlanır
// 2 - int , float , char destekler
// 3 - formatımız int x , y ;

program : BEGIN declaration* statement* END ;
type : INT | FLOAT | CHAR ;
idList : ID (COMMA ID)* ;
declaration : type COLON idList SEMI ;

statement : assignment | ifStatement ;
assignment : ID ASSIGN expression SEMI ;
ifStatement : IF LPAREN expression RPAREN THEN
                statement*
               (ELSE IF LPAREN expression RPAREN THEN statement*)*
               END_UPPER IF;

expression : LPAREN expression RPAREN
           | expression ( MUL | DIV ) expression
           | expression ( PLUS | MINUS ) expression
           | expression GT expression
           | expression ( AND | OR ) expression
           | ID
           | INT_VAL
           | FLOAT_VAL ;


            // LEXER
// BÜYÜK harfle tanımlanan her şey lexerdir

BEGIN : 'begin' ;
END : 'end' ;
INT : 'int' ;
FLOAT : 'float' ;
CHAR : 'char' ;
IF : 'IF' ;
THEN : 'THEN' ;
ELSE : 'ELSE' ;
END_UPPER : 'END' ;

SEMI   : ';' ;      // Noktalı virgül
COLON  : ':' ;      // İki nokta üst üste
COMMA  : ',' ;      // Virgül
DOT    : '.' ;      // Nokta
ASSIGN : '=' ;      // Atama işareti
LPAREN : '(' ;      // Sol parantez
RPAREN : ')' ;      // Sağ parantez

PLUS   : '+' ;
MINUS  : '-' ;
MUL    : '*' ;
DIV    : '/' ;
AND    : '&' ;
OR     : '|' ;
GT     : '>' ;

ID : [a-zA-Z] [a-zA-Z0-9]* ;

INT_VAL   : [0-9]+ ;
FLOAT_VAL : [0-9]+ '.' [0-9]+ ;

WS : [ \t\r\n]+ -> skip ; // " -> " bu tokenlar gelirse normal akışı boz ve bunu yap

