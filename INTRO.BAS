'ษอออออออออออ THE MARVELOUS WORLD OF EAMON DELUXE v5.0 อออออออออออป
'บ                  by Frank Black Productions                    บ
'บ                                                                บ
'บ      Originally based upon the classic Eamon                   บ
'บ              computerized fantasy role-playing system          บ
'บ                                                                บ
'บ                BASE ADVENTURE INTRO PROGRAM 5.0                บ
'บ                                                                บ
'บ  Stronghold of Kahr-Dur                  Finished: 13 JUN 2012 บ
'บ    by Derek C. Jeter                     Revision: 10 JUL 2012 บ
'บ                                            Update: 03 DEC 2012 บ
'บ                                                                บ
'ศออออออออออ ALL NON-COMMERCIAL DISTRIBUTION ENCOURAGED ออออออออออผ

' Standalone edition: plays on its own, without the Eamon Deluxe system. START.BAS
' takes the place of the Main Hall. Changes from the EDX release are marked
' "Standalone".

DECLARE SUB EDXMenuM (c, c1, be, en, tc1, tc2)
DIM SHARED adventure$, author$, q$, sex
ON ERROR GOTO ErrHandler

adventure$ = "Stronghold of Kahr-Dur": author$ = "by Derek C. Jeter"

TYPE RECORD
  CNAME AS STRING * 40: Status AS INTEGER: A1 AS INTEGER: A2 AS INTEGER
  A3 AS INTEGER: SP1 AS INTEGER: SP2 AS INTEGER: SP3 AS INTEGER
  SP4 AS INTEGER: WA1 AS INTEGER: WA2 AS INTEGER: WA3 AS INTEGER
  WA4 AS INTEGER: WA5 AS INTEGER: ae AS INTEGER: sex AS INTEGER: gold AS LONG
  bank AS LONG: ac AS INTEGER: WN1 AS STRING * 20: WN2 AS STRING * 20
  WN3 AS STRING * 20: WN4 AS STRING * 20: WCOMPLX1 AS INTEGER
  WCOMPLX2 AS INTEGER: WCOMPLX3 AS INTEGER: WCOMPLX4 AS INTEGER
  WTYPE1 AS INTEGER: WTYPE2 AS INTEGER: WTYPE3 AS INTEGER: WTYPE4 AS INTEGER
  WDICE1 AS INTEGER: WDICE2 AS INTEGER: WDICE3 AS INTEGER: WDICE4 AS INTEGER
  WSIDES1 AS INTEGER: WSIDES2 AS INTEGER: WSIDES3 AS INTEGER
  WSIDES4 AS INTEGER
END TYPE
DIM SHARED Z AS RECORD

' Load system settings
DIM SHARED dly#, CC1#, CC2#, CC3#, s%(10)
OPEN "SETTINGS.DAT" FOR INPUT AS #1
    INPUT #1, dly#, CC1#, CC2#, CC3#: FOR x = 1 TO 10: INPUT #1, s%(x): NEXT
CLOSE
' Init choices for EDXMenuM
DIM SHARED em0: RESTORE EDXMenuStrings: READ em0: DIM SHARED em$(em0)
FOR x = 1 TO em0: READ em$(x): NEXT: em$(0) = CHR$(13) + CHR$(32) + CHR$(27) '(Enter, Space, Escape)
'  Load useful character data
OPEN "NEW-MEAT" FOR RANDOM AS #1 LEN = 200: GET #1, 1, Z: CLOSE
name$ = LTRIM$(RTRIM$(Z.CNAME$)): sex = Z.sex: q$ = CHR$(34)

SCREEN 0: WIDTH 80: CLS : GOSUB Title
a$ = "This is Official Eamon Deluxe Adventure #24"
LOCATE 7: COLOR 2: GOSUB Center: LOCATE 20: GOSUB KeyWait

OPEN "GAMEDIR.DAT" FOR INPUT AS #1: INPUT #1, a: CLOSE
IF ASC(MID$(name$, 1)) = 0 THEN
  COLOR 15: PRINT "WARNING! This adventure has a corrupt file. Repairing the ";
  PRINT "file and returning to": PRINT "Main System Menu...": GOSUB KeyWait
  OPEN "GAMEDIR.DAT" FOR OUTPUT AS #1:  PRINT #1, -1
      FOR m = 1 TO 5: PRINT #1, "(none)": NEXT
  CLOSE : RUN "START" ' Standalone
END IF
IF a = -1 THEN
  OPEN "GAMEDIR.DAT" FOR OUTPUT AS #1
      a = -2: PRINT #1, a: FOR m = 1 TO 5: PRINT #1, "(none)": NEXT
  CLOSE
END IF
IF a = -2 THEN GOTO Intro
PRINT "Welcome back to "; adventure$; "!": PRINT
PRINT "Do you want to read the intro story again? (Y/N):"; : GOSUB KeyWait3
IF k$ <> "Y" THEN GOTO IntroDone

Intro:
c = 10: c1 = 23: CALL EDXMenuM(c, c1, 1, 2, 7, 0): GOSUB Title
IF c1 = 3 OR c = 2 THEN RUN "START" ' Standalone: Escape, or "Return to the Guild Hall"

'                        Stronghold of Kahr-Dur
'                       ------------------------
LOCATE 6: COLOR 2
PRINT "You are milling about the hall of free adventurers when the burly Irishman"
PRINT "approaches. "; q$; "A raven just arrived carrying a message for you,"; q$; " he says grimly."
PRINT "You take the piece of parchment from him and read the hastily scribbled letter."
PRINT "It is from your brother, Jollifrud, who lives in the wealthy city of Fahrnor."
PRINT
PRINT "He states that a terrible menace has haunted a long-abandoned mountain"
PRINT "fortress, known as Kahr-Dur, that overlooks the town. This unnamed menace has"
PRINT "been quietly kidnapping the city's denizens during the night which has led to a"
PRINT "general state of fear and anxiety. Even worse, Jollifrud's daughter Lady"
PRINT "Mirabelle is among those who have been seized. He begs you to journey to"
PRINT "Fahrnor and help him rid the city of this great evil once and for all. Your"
PRINT "brother was once a great adventurer but has since retired after making his"
PRINT "fortune plundering the great haunted tombs of the kings of old. The chance to"
PRINT "stand next to him again in glorious battle is very tempting indeed."
LOCATE 20: GOSUB KeyWait: LOCATE 7: COLOR 2
PRINT "You decide to set out for Fahrnor to help your brother and, after a week's"
PRINT "journey on horseback, you arrive. A sense of doom pervades the city. Homes and"
PRINT "shops are shuttered up and the usual bustle expected of such an opulent"
PRINT "metropolis is nowhere to be found."
PRINT ""
PRINT "Jollifrud greets you at the gates to his spacious home. He says there is no"
PRINT "time to waste and you both set off for Kahr-Dur to confront its resident"
PRINT "horror..."
LOCATE 20: GOSUB KeyWait

IntroDone:
LOCATE 7: PRINT "(Waking up the monsters...)": FOR x# = 1 TO dly# * 3: NEXT
RUN "KAHR-DUR"

AdventureReview:
CLS : COLOR 7: OPEN "EDX024RV.TXT" FOR INPUT AS #1
DO UNTIL EOF(1)
  LINE INPUT #1, a$
  IF RIGHT$(a$, 1) = "}" THEN
    x = VAL(MID$(a$, LEN(a$) - 2, 2)): COLOR x: a$ = LEFT$(a$, LEN(a$) - 4)
  END IF
  IF a$ = "<paws>" THEN
    LOCATE 24: COLOR 8: PRINT "[MORE]"; : COLOR 7: k$ = INKEY$
    DO
      k$ = INKEY$
    LOOP UNTIL k$ <> ""
    CLS
  END IF
  IF a$ <> "<paws>" THEN PRINT a$
LOOP
CLOSE #1: GOTO Title

'                     ----------------------
'                       USEFUL SUBROUTINES
'                     ----------------------
KeyWait:
COLOR 3
KeyWait1:
PRINT : PRINT
KeyWait2:
PRINT "Press any key to continue...";
KeyWait3:
' The spinner is timed with TIMER, not by counting loop passes, so it turns at
' the same speed on any machine (about 7 frames a second)
k$ = INKEY$: BS = POS(0): spinF = 0: spinT# = TIMER
DO
   IF s%(4) <> 1 THEN
     IF TIMER < spinT# THEN spinT# = TIMER   ' TIMER went back to 0 at midnight
     IF TIMER - spinT# >= .15 THEN
       spinF = spinF MOD 3 + 1: spinT# = TIMER
       PRINT MID$("/" + CHR$(179) + "\", spinF, 1): LOCATE CSRLIN - 1, BS
     END IF
   END IF
   k$ = UCASE$(INKEY$)
LOOP UNTIL k$ <> ""

Title:
COLOR 3
Title1:
CLS : a$ = adventure$: GOSUB Center: a$ = author$: GOSUB Center
PRINT STRING$(80, 196): PRINT : RETURN

Center:
PRINT SPC(INT((80 - LEN(a$)) / 2)); a$: RETURN

'                       -----------
'                        Error Pit
'                       -----------
ErrHandler:
COLOR 15: PRINT : PRINT SPACE$(15);
PRINT "UH-OH, A PROGRAM ERROR JUST POPPED UP! (CODE"; STR$(ERR); ")": PRINT
k$ = "try and continue": IF ERR > 51 THEN k$ = "exit to Main Menu"
PRINT SPACE$(20); "Hit any key to "; k$; "...": k$ = INKEY$: k$ = ""
DO
  k$ = INKEY$
LOOP UNTIL k$ <> ""
PRINT : IF ERR > 51 THEN RUN "START" ' Standalone
PRINT "ATTEMPTING TO CONTINUE...": PRINT : l = 0: COLOR 7: RESUME NEXT

'(DATA Format: Total number of choices followed by names of each)
EDXMenuStrings:
DATA 10
DATA "  START PLAYING THIS ADVENTURE    "
DATA "  Return to the Guild Hall        "
DATA " Insert your menu choice here "
DATA " Insert your menu choice here "
DATA " Insert your menu choice here "
DATA " Insert your menu choice here "
DATA " Insert your menu choice here "
DATA " Insert your menu choice here "
DATA " Insert your menu choice here "
DATA " Insert your menu choice here "

SUB EDXMenuM (c, c1, be, en, tc1, tc2)
' // Compact version of standard Eamon Deluxe selection menu
'      Allows only a single row of choices and has no error checking
' (Updated with VI Mode alternate numeric menu: 09 JAN 2012)
'
'  Arguments passed to EDXMenuM:
'     c - Vertical cursor position to begin at (0=CSRLIN)
'    c1 - Horizontal cursor position to begin at  (0=POS)
'    be - Location in em$ array to begin at
'    en - Location in em$ array to end
'   tc1 - Text foreground color of menu
'   tc2 - Text background color of menu
'
' Values returned by EDXMenuM:
'     c - The number of the choice relative to the amount of choices
'    c1 - This holds the exit key code (Standard:1=Enter,2=Space,3=Escape)
'    en - The actual array number of em$() that was chosen
'
'  Required SHARED variables:        (same as EDXMenu)
'
'   em$() - An array which holds all available choices.  em$(0) must
'           contain exit keys
'    em0 - The maximum dimension of the em$() array.
'   s%() - Eamon Deluxe system settings. s%(4) = 1 is flag for VI Mode
'
'   Upon exit, the cursor will locate to the row just beneath the last
'   choice (or 25 if it exceeds screen), at column 1

' VI Mode Numeric Menu
EDXMenuMCVI:
IF s%(4) = 1 THEN
  CLS : l = 0
  FOR x = be TO en
     PRINT x; ": "; em$(x): l = l + 1
     IF l = 22 THEN
       PRINT "Hit any key to continue...";
       DO
       LOOP UNTIL INKEY$ <> ""
       l = 0
     END IF
  NEXT
  PRINT : LINE INPUT "Enter the number of your choice (0 to Exit):"; k$
  c = INT(VAL(k$)):  c1 = c + (be - 1)
  IF c = 0 THEN c = en + 1: c1 = 3: EXIT SUB
  IF c1 < be OR c1 > en THEN CLS : GOTO EDXMenuMCVI
  en = c1: c1 = 1: EXIT SUB
END IF

' Standard Menu
IF c = 0 THEN c = CSRLIN
IF c1 = 0 THEN c1 = POS(0)
v = c: v1 = c: h = c1: c = be: c1 = 0: ad = en - (en - be) - 1: COLOR tc1, tc2
FOR x = be TO en: LOCATE v, h: PRINT em$(x); : v = v + 1: NEXT

EDXMenuM:
IF c < be THEN c = en
IF c > en THEN c = be
v = c - ad + v1 - 1
LOCATE v, h: COLOR tc2, tc1: PRINT em$(c);
DO
  k$ = INKEY$
LOOP UNTIL k$ <> ""
c1 = INSTR(em$(0), RIGHT$(k$, 1)): k = ASC(RIGHT$(k$, 1))
LOCATE v, h: COLOR tc1, tc2: PRINT em$(c);

IF LEN(k$) > 1 THEN
  IF k = 71 THEN c = be
  IF k = 79 THEN c = en
  IF k = 72 OR k = 75 THEN c = c - 1
  IF k = 80 OR k = 77 THEN c = c + 1
  GOTO EDXMenuM
END IF

IF c1 = 0 THEN GOTO EDXMenuM
LOCATE en - ad + v1 - 1: PRINT : en = c: c = c - be + 1: EXIT SUB
END SUB

