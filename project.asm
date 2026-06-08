.MODEL SMALL
.STACK 100H

.DATA

msg1 DB 13,10,'===== STUDENT GRADING SYSTEM =====$'
msg2 DB 13,10,'Enter marks for 5 subjects (0-99):$'

sub1 DB 13,10,'Subject 1: $'
sub2 DB 13,10,'Subject 2: $'
sub3 DB 13,10,'Subject 3: $'
sub4 DB 13,10,'Subject 4: $'
sub5 DB 13,10,'Subject 5: $'

totalMsg DB 13,10,'Total Marks = $'
perMsg DB 13,10,'Percentage = $'
gradeMsg DB 13,10,'Grade = $'
cgpaMsg DB 13,10,'CGPA = $'

gradeAPlus DB 'A+$'
gradeA DB 'A$'
gradeB DB 'B$'
gradeC DB 'C$'
gradeF DB 'F$'

cg4 DB '4.0$'
cg37 DB '3.7$'
cg30 DB '3.0$'
cg20 DB '2.0$'
cg00 DB '0.0$'

marks DB 5 DUP(?)

total DW 0
percentage DB ?

.CODE

MAIN PROC

    MOV AX,@DATA
    MOV DS,AX

    LEA DX,msg1
    MOV AH,09H
    INT 21H

    LEA DX,msg2
    MOV AH,09H
    INT 21H

    LEA SI,marks

    LEA DX,sub1
    MOV AH,09H
    INT 21H

    CALL INPUT_2DIGIT
    MOV [SI],AL
    INC SI

    LEA DX,sub2
    MOV AH,09H
    INT 21H

    CALL INPUT_2DIGIT
    MOV [SI],AL
    INC SI

    LEA DX,sub3
    MOV AH,09H
    INT 21H

    CALL INPUT_2DIGIT
    MOV [SI],AL
    INC SI

    LEA DX,sub4
    MOV AH,09H
    INT 21H

    CALL INPUT_2DIGIT
    MOV [SI],AL
    INC SI

    LEA DX,sub5
    MOV AH,09H
    INT 21H

    CALL INPUT_2DIGIT
    MOV [SI],AL

    LEA SI,marks

    MOV CX,5
    MOV AX,0

SUM_LOOP:

    MOV BL,[SI]
    MOV BH,0

    ADD AX,BX

    INC SI

    LOOP SUM_LOOP

    MOV total,AX

    LEA DX,totalMsg
    MOV AH,09H
    INT 21H

    MOV AX,total
    CALL PRINT_NUM

    MOV AX,total
    MOV BL,5
    DIV BL

    MOV percentage,AL

    LEA DX,perMsg
    MOV AH,09H
    INT 21H

    MOV AL,percentage
    CALL PRINT_2DIGIT

    MOV DL,'%'
    MOV AH,02H
    INT 21H

    LEA DX,gradeMsg
    MOV AH,09H
    INT 21H

    MOV AL,percentage

    CMP AL,90
    JGE GPA4

    CMP AL,80
    JGE GPA37

    CMP AL,70
    JGE GPA30

    CMP AL,60
    JGE GPA20

    JMP GPA00

GPA4:

    LEA DX,gradeAPlus
    MOV AH,09H
    INT 21H

    LEA DX,cgpaMsg
    MOV AH,09H
    INT 21H

    LEA DX,cg4
    MOV AH,09H
    INT 21H

    JMP END_PROGRAM

GPA37:

    LEA DX,gradeA
    MOV AH,09H
    INT 21H

    LEA DX,cgpaMsg
    MOV AH,09H
    INT 21H

    LEA DX,cg37
    MOV AH,09H
    INT 21H

    JMP END_PROGRAM

GPA30:

    LEA DX,gradeB
    MOV AH,09H
    INT 21H

    LEA DX,cgpaMsg
    MOV AH,09H
    INT 21H

    LEA DX,cg30
    MOV AH,09H
    INT 21H

    JMP END_PROGRAM

GPA20:

    LEA DX,gradeC
    MOV AH,09H
    INT 21H

    LEA DX,cgpaMsg
    MOV AH,09H
    INT 21H

    LEA DX,cg20
    MOV AH,09H
    INT 21H

    JMP END_PROGRAM

GPA00:

    LEA DX,gradeF
    MOV AH,09H
    INT 21H

    LEA DX,cgpaMsg
    MOV AH,09H
    INT 21H

    LEA DX,cg00
    MOV AH,09H
    INT 21H

END_PROGRAM:

    MOV AH,4CH
    INT 21H

MAIN ENDP

INPUT_2DIGIT PROC

    MOV AH,01H
    INT 21H

    SUB AL,30H

    MOV BL,10
    MUL BL

    MOV BH,AL

    MOV AH,01H
    INT 21H

    SUB AL,30H

    ADD AL,BH

    RET

INPUT_2DIGIT ENDP

PRINT_NUM PROC

    MOV BX,10
    MOV CX,0

STORE:

    MOV DX,0
    DIV BX

    PUSH DX

    INC CX

    CMP AX,0
    JNE STORE

PRINT:

    POP DX

    ADD DL,30H

    MOV AH,02H
    INT 21H

    LOOP PRINT

    RET

PRINT_NUM ENDP

PRINT_2DIGIT PROC

    MOV AH,0
    MOV BL,10
    DIV BL

    MOV BH,AH

    ADD AL,30H

    MOV DL,AL
    MOV AH,02H
    INT 21H

    MOV DL,BH
    ADD DL,30H

    MOV AH,02H
    INT 21H

    RET

PRINT_2DIGIT ENDP

END MAIN