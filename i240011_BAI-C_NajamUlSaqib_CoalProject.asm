INCLUDE Irvine32.inc

.data
BEEP_FREQUENCY = 1000
BEEP_DURATION = 150
PICKUP_FREQ = 800
PICKUP_DUR = 200
DROP_FREQ = 1200
DROP_DUR = 300
HIT_FREQ = 400
HIT_DUR = 100
LEVELUP_FREQ = 1500
LEVELUP_DUR = 500

fileName BYTE "highscores.txt", 0
fileHandle DWORD ?
MAX_LEADERBOARD_ENTRIES = 10
leaderboardScores DWORD MAX_LEADERBOARD_ENTRIES DUP(0)
leaderboardNames BYTE MAX_LEADERBOARD_ENTRIES * 32 DUP(0)
tempBuffer BYTE 256 DUP(0)
bytesRead DWORD ?
leaderboardTitle BYTE "=== TOP 10 HIGH SCORES ===", 0
noScoresMsg BYTE "No high scores yet. Be the first!", 0
newHighScoreMsg BYTE "NEW HIGH SCORE! You made it to the leaderboard!", 0
leaderboardEntryMsg BYTE ". ", 0
dashMsg BYTE " - ", 0

titlem     BYTE " WELCOME TO RUSH HOUR GAME",0
opt1       BYTE "1. Start New Game",0
opt2       BYTE "2. Continue Game",0
opt3       BYTE "3. Change Difficulty",0
opt4       BYTE "4. Leaderboard",0
opt5       BYTE "5. Instructions",0
opt6       BYTE "6. Exit",0
prompt     BYTE "Choose option (1-6): ",0
taxiColorMsg     BYTE "Choose Taxi Color:",0
taxiOptRed       BYTE "1. Red Taxi",0
taxiOptYellow    BYTE "2. Yellow Taxi",0
chooseTaxiPrompt BYTE "Select (1 or 2): ",0
namePrompt       BYTE "Enter your name: ",0
playerName       BYTE 32 DUP(0)
chosenTaxi       BYTE ?
wrongChoiceMsg   BYTE "Invalid choice. Red Taxi selected by default.",0
BOARD_SIZE = 20
board BYTE BOARD_SIZE*BOARD_SIZE DUP(?)
boardOriginCol BYTE 2
boardOriginRow BYTE 2
taxiRow DWORD 0
taxiCol DWORD 0
score DWORD 0
scoreMsg BYTE "Score: ",0
initMsg BYTE "Controls: Arrow keys=Move | SPACE=Pick/Drop | P=Pause | Q=Quit",0
pauseMsg BYTE "PAUSED - Press any key to continue",0
quitMsg BYTE "Thanks for playing!",0
hitPassengerMsg BYTE "Ran over passenger! -5 points",0
passenger1X BYTE ?
passenger1Y BYTE ?
passenger1State BYTE 0
passenger2X BYTE ?
passenger2Y BYTE ?
passenger2State BYTE 0
passenger3X BYTE ?
passenger3Y BYTE ?
passenger3State BYTE 0
destX BYTE ?
destY BYTE ?
hasPassenger BYTE 0
currentPassenger BYTE 0
pickupMsg BYTE "Passenger picked up! Destination marked.",0
dropMsg BYTE "Passenger delivered! +10 points",0
noPassengerMsg BYTE "No passenger to drop here.",0
MAX_OBSTACLES = 10
NUM_OBSTACLES BYTE 2
obstacleX BYTE MAX_OBSTACLES DUP(?)
obstacleY BYTE MAX_OBSTACLES DUP(?)
obstacleType BYTE MAX_OBSTACLES DUP(?)
obstacleMsg BYTE "Hit obstacle! Points deducted.",0
modePrompt BYTE "Choose Game Mode:",0
mode1 BYTE "1. Career Mode",0
mode2 BYTE "2. Endless Mode",0
mode3 BYTE "3. Time Mode ",0
modeChoice BYTE ?
gameMode BYTE 1
startTime DWORD ?
timeLeft DWORD 60
timeMsg BYTE "Time Left: ",0
gameOverMsg BYTE "TIME'S UP! Game Over!",0
careerMsg BYTE "Career Mode: Deliver as many passengers as possible!",0
endlessMsg BYTE "Endless Mode: No time limit, just keep delivering!",0
timeModeMsg BYTE "Time Mode: Fixed time to deliver as many as possible!",0
pressAnyKeyMsg BYTE "Press any key to continue...",0
MAX_NPC_CARS = 10
NUM_NPC_CARS BYTE 2
npcCarX BYTE MAX_NPC_CARS DUP(?)
npcCarY BYTE MAX_NPC_CARS DUP(?)
npcCarMsg BYTE "Hit NPC car! Points deducted.",0

level DWORD 1
levelMsg BYTE "Level: ",0
passengersDelivered DWORD 0
passengersPerLevel DWORD 3
levelCompleteMsg BYTE "Level Complete! Moving to next level...",0
gameCompleteMsg BYTE "Congratulations! You completed all 5 levels!",0
maxLevel DWORD 5

quitGameMsg BYTE "Game Ended - Final Score: ",0
quitLevelMsg BYTE " - Reached Level: ",0

difficulty BYTE 2
difficultyPrompt BYTE "Choose Difficulty Level:",0
difficulty1 BYTE "1. Easy",0
difficulty2 BYTE "2. Medium",0
difficulty3 BYTE "3. Hard",0
difficultySetMsg BYTE "Difficulty set to: ",0
easyMsg BYTE "Easy",0
mediumMsg BYTE "Medium",0
hardMsg BYTE "Hard",0

instructionsTitle BYTE "=== RUSH HOUR GAME INSTRUCTIONS ===",0
instructions1 BYTE "OBJECTIVE:",0
instructions2 BYTE "- Pick up passengers (P) and drop them at destinations (D)",0
instructions3 BYTE "- Earn points for successful deliveries",0
instructions4 BYTE "- Avoid obstacles and other cars",0
instructions5 BYTE " ",0
instructions6 BYTE "CONTROLS:",0
instructions7 BYTE "- Arrow Keys: Move taxi in four directions",0
instructions8 BYTE "- SPACEBAR: Pick up/Drop passenger",0
instructions9 BYTE "- P: Pause game",0
instructions10 BYTE "- Q: Quit to main menu",0
instructions11 BYTE " ",0
instructions12 BYTE "SCORING:",0
instructions13 BYTE "- Successful delivery: +10 points",0
instructions14 BYTE "- Hit passenger: -5 points",0
instructions15 BYTE "- Hit obstacle: -2 to -4 points (depends on taxi)",0
instructions16 BYTE "- Hit NPC car: -2 to -3 points (depends on taxi)",0
instructions17 BYTE " ",0
instructions18 BYTE "TAXI TYPES:",0
instructions19 BYTE "- Red Taxi: More durable (less penalty for obstacles)",0
instructions20 BYTE "- Yellow Taxi: Faster but more fragile",0
instructions21 BYTE " ",0
instructions22 BYTE "GAME MODES:",0
instructions23 BYTE "- Career Mode: Progress through levels",0
instructions24 BYTE "- Endless Mode: No time limit",0
instructions25 BYTE "- Time Mode: Race against the clock",0
instructions26 BYTE " ",0
instructions27 BYTE "Press any key to return to main menu...",0

.code

; ================================= MAIN PROGRAM =================================
main PROC
MainLoop:
    call ClrScr
    mov edx, OFFSET titlem
    call WriteString
    call Crlf
    call Crlf
    mov edx, OFFSET opt1
    call WriteString
    call Crlf
    mov edx, OFFSET opt2
    call WriteString
    call Crlf
    mov edx, OFFSET opt3
    call WriteString
    call Crlf
    mov edx, OFFSET opt4
    call WriteString
    call Crlf
    mov edx, OFFSET opt5
    call WriteString
    call Crlf
    mov edx, OFFSET opt6
    call WriteString
    call Crlf
    call Crlf
    mov edx, OFFSET prompt
    call WriteString
    call ReadChar
    mov bl, al
    cmp bl, '1'
    je StartNewGame
    cmp bl, '2'
    je Sub_Continue
    cmp bl, '3'
    je Sub_Difficulty
    cmp bl, '4'
    je Sub_Leaderboard
    cmp bl, '5'
    je Sub_Instructions
    cmp bl, '6'
    je ExitProgram
    jmp MainLoop
    
StartNewGame:
    call Sub_StartGame
    jmp MainLoop
    
Sub_Continue:
    call ClrScr
    mov edx, OFFSET opt2
    call WriteString
    call Crlf
    call ReadChar
    jmp MainLoop
    
Sub_Difficulty:
    call ChangeDifficulty
    jmp MainLoop
    
Sub_Leaderboard:
    call ShowLeaderboard
    jmp MainLoop
    
Sub_Instructions:
    call ShowInstructions
    jmp MainLoop
    
ExitProgram:
    call ClrScr
    mov edx, OFFSET quitMsg
    call WriteString
    call Crlf
    exit
main ENDP

; ================================= INSTRUCTIONS SCREEN =================================
ShowInstructions PROC
    call ClrScr
    mov eax, 14
    call SetTextColor
    mov edx, OFFSET instructionsTitle
    call WriteString
    call Crlf
    call Crlf
    mov eax, 11
    call SetTextColor
    mov edx, OFFSET instructions1
    call WriteString
    call Crlf
    mov eax, 7
    call SetTextColor
    mov edx, OFFSET instructions2
    call WriteString
    call Crlf
    mov edx, OFFSET instructions3
    call WriteString
    call Crlf
    mov edx, OFFSET instructions4
    call WriteString
    call Crlf
    call Crlf
    mov eax, 11
    call SetTextColor
    mov edx, OFFSET instructions6
    call WriteString
    call Crlf
    mov eax, 7
    call SetTextColor
    mov edx, OFFSET instructions7
    call WriteString
    call Crlf
    mov edx, OFFSET instructions8
    call WriteString
    call Crlf
    mov edx, OFFSET instructions9
    call WriteString
    call Crlf
    mov edx, OFFSET instructions10
    call WriteString
    call Crlf
    call Crlf
    mov eax, 11
    call SetTextColor
    mov edx, OFFSET instructions12
    call WriteString
    call Crlf
    mov eax, 7
    call SetTextColor
    mov edx, OFFSET instructions13
    call WriteString
    call Crlf
    mov edx, OFFSET instructions14
    call WriteString
    call Crlf
    mov edx, OFFSET instructions15
    call WriteString
    call Crlf
    mov edx, OFFSET instructions16
    call WriteString
    call Crlf
    call Crlf
    mov eax, 11
    call SetTextColor
    mov edx, OFFSET instructions18
    call WriteString
    call Crlf
    mov eax, 7
    call SetTextColor
    mov edx, OFFSET instructions19
    call WriteString
    call Crlf
    mov edx, OFFSET instructions20
    call WriteString
    call Crlf
    call Crlf
    mov eax, 11
    call SetTextColor
    mov edx, OFFSET instructions22
    call WriteString
    call Crlf
    mov eax, 7
    call SetTextColor
    mov edx, OFFSET instructions23
    call WriteString
    call Crlf
    mov edx, OFFSET instructions24
    call WriteString
    call Crlf
    mov edx, OFFSET instructions25
    call WriteString
    call Crlf
    call Crlf
    mov eax, 15
    call SetTextColor
    mov edx, OFFSET instructions27
    call WriteString
    call ReadChar
    ret
ShowInstructions ENDP

; ================================= DIFFICULTY SETTING =================================
ChangeDifficulty PROC
    call ClrScr
    mov edx, OFFSET difficultyPrompt
    call WriteString
    call Crlf
    call Crlf
    mov edx, OFFSET difficulty1
    call WriteString
    call Crlf
    mov edx, OFFSET difficulty2
    call WriteString
    call Crlf
    mov edx, OFFSET difficulty3
    call WriteString
    call Crlf
    call Crlf
    mov edx, OFFSET prompt
    call WriteString
    call ReadChar
    cmp al, '1'
    je SetEasy
    cmp al, '2'
    je SetMedium
    cmp al, '3'
    je SetHard
    jmp ChangeDifficulty
    
SetEasy:
    mov difficulty, 1
    mov edx, OFFSET easyMsg
    jmp DifficultySet
    
SetMedium:
    mov difficulty, 2
    mov edx, OFFSET mediumMsg
    jmp DifficultySet
    
SetHard:
    mov difficulty, 3
    mov edx, OFFSET hardMsg
    
DifficultySet:
    call ClrScr
    mov edx, OFFSET difficultySetMsg
    call WriteString
    mov edx, OFFSET easyMsg
    cmp difficulty, 1
    je DisplayDiff
    mov edx, OFFSET mediumMsg
    cmp difficulty, 2
    je DisplayDiff
    mov edx, OFFSET hardMsg
    
DisplayDiff:
    call WriteString
    call Crlf
    call Crlf
    mov edx, OFFSET pressAnyKeyMsg
    call WriteString
    call ReadChar
    ret
ChangeDifficulty ENDP

; ================================= GAME INITIALIZATION =================================
Sub_StartGame PROC
    call ClrScr
    mov edx, OFFSET taxiColorMsg
    call WriteString
    call Crlf
    mov edx, OFFSET taxiOptRed
    call WriteString
    call Crlf
    mov edx, OFFSET taxiOptYellow
    call WriteString
    call Crlf
    mov edx, OFFSET chooseTaxiPrompt
    call WriteString
    call ReadChar
    mov bl, al
    cmp bl, '1'
    je SelectRed
    cmp bl, '2'
    je SelectYellow
    mov chosenTaxi, 1
    mov edx, OFFSET wrongChoiceMsg
    call Crlf
    call WriteString
    jmp AskName
    
SelectRed:
    mov chosenTaxi, 1
    jmp AskName
    
SelectYellow:
    mov chosenTaxi, 2
    
AskName:
    call Crlf
    call Crlf
    mov edx, OFFSET namePrompt
    call WriteString
    mov edx, OFFSET playerName
    mov ecx, 32
    call ReadString
    
SelectMode:
    call ClrScr
    mov edx, OFFSET modePrompt
    call WriteString
    call Crlf
    call Crlf
    mov edx, OFFSET mode1
    call WriteString
    call Crlf
    mov edx, OFFSET mode2
    call WriteString
    call Crlf
    mov edx, OFFSET mode3
    call WriteString
    call Crlf
    call Crlf
    mov edx, OFFSET prompt
    call WriteString
    call ReadChar
    mov modeChoice, al
    cmp modeChoice, '1'
    je SetCareerMode
    cmp modeChoice, '2'
    je SetEndlessMode
    cmp modeChoice, '3'
    je SetTimeMode
    jmp SelectMode
    
SetCareerMode:
    mov gameMode, 1
    mov edx, OFFSET careerMsg
    jmp ModeSelected
    
SetEndlessMode:
    mov gameMode, 2
    mov edx, OFFSET endlessMsg
    jmp ModeSelected
    
SetTimeMode:
    mov gameMode, 3
    mov edx, OFFSET timeModeMsg
    
ModeSelected:
    call ClrScr
    call WriteString
    call Crlf
    mov edx, OFFSET pressAnyKeyMsg
    call WriteString
    call ReadChar

    cmp gameMode, 1
    jne SkipCareerInit
    mov level, 1
    mov passengersDelivered, 0
    cmp difficulty, 1
    je EasyCareer
    cmp difficulty, 3
    je HardCareer
    mov NUM_OBSTACLES, 2
    mov NUM_NPC_CARS, 2
    jmp GameVarsReset
    
EasyCareer:
    mov NUM_OBSTACLES, 1
    mov NUM_NPC_CARS, 1
    jmp GameVarsReset
    
HardCareer:
    mov NUM_OBSTACLES, 3
    mov NUM_NPC_CARS, 3
    jmp GameVarsReset
    
SkipCareerInit:
    cmp gameMode, 2
    jne TimeModeSetup
    mov NUM_OBSTACLES, 5
    mov NUM_NPC_CARS, 3
    jmp GameVarsReset
    
TimeModeSetup:
    cmp difficulty, 1
    je EasyTime
    cmp difficulty, 3
    je HardTime
    mov timeLeft, 60
    mov NUM_OBSTACLES, 5
    mov NUM_NPC_CARS, 3
    jmp GameVarsReset
    
EasyTime:
    mov timeLeft, 90
    mov NUM_OBSTACLES, 5
    mov NUM_NPC_CARS, 3
    jmp GameVarsReset
    
HardTime:
    mov timeLeft, 40
    mov NUM_OBSTACLES, 5
    mov NUM_NPC_CARS, 3
    
GameVarsReset:
    mov score, 0
    mov hasPassenger, 0
    mov currentPassenger, 0
    mov passenger1State, 0
    mov passenger2State, 0
    mov passenger3State, 0
    mov taxiRow, 0
    mov taxiCol, 0
    call Randomize
    call InitializeBoard
    call InitializeObstacles
    call InitializeNPCCars
    call InitializePassenger1
    call InitializePassenger2
    call InitializePassenger3
    cmp gameMode, 3
    jne StartGame
    call GetMSeconds
    mov startTime, eax
    
StartGame:
    call GameLoop
    ret
Sub_StartGame ENDP

; ================================= GAME LOOP =================================
GameLoop PROC
    pushad 
GameLoopStart:
    call DrawBoard
    call DrawPassenger1
    call DrawPassenger2
    call DrawPassenger3
    call DrawDestination
    call DrawObstacles
    call DrawNPCCars
    call DrawScore
    call DrawLevel
    call DrawControls
    call DrawTimer
    call UpdateTimer
    cmp gameMode, 3
    jne ContinueGame
    cmp timeLeft, 0
    jle ExitGame
    
ContinueGame:
    call ReadChar
    cmp al, ' '
    je HandleSpacebar
    cmp al, 'q'
    je QuitGameWithStats
    cmp al, 'Q'
    je QuitGameWithStats
    cmp al, 'p'
    je PauseGame
    cmp al, 'P'
    je PauseGame
    cmp al, 0
    je CheckExtended
    jmp GameLoopStart

QuitGameWithStats:
    call DisplayFinalStats
    jmp ExitGame

HandleSpacebar:
    call HandlePickDrop
    jmp GameLoopStart
    
CheckExtended:
    mov bl, ah
    cmp bl, 48h
    je MoveUp
    cmp bl, 50h
    je MoveDown
    cmp bl, 4Bh
    je MoveLeft
    cmp bl, 4Dh
    je MoveRight
    jmp GameLoopStart
    
MoveUp:
    call MoveTaxiUp
    jmp GameLoopStart
    
MoveDown:
    call MoveTaxiDown
    jmp GameLoopStart
    
MoveLeft:
    call MoveTaxiLeft
    jmp GameLoopStart
    
MoveRight:
    call MoveTaxiRight
    jmp GameLoopStart
    
PauseGame:
    mov dh, 24
    mov dl, 0
    call Gotoxy
    mov edx, OFFSET pauseMsg
    call WriteString
    call ReadChar
    jmp GameLoopStart
    
ExitGame:
    popad
    ret
GameLoop ENDP

; ================================= TAXI MOVEMENT =================================
MoveTaxiUp PROC
    pushad
    cmp taxiRow, 0
    je CannotMove
    mov eax, taxiRow
    dec eax
    mov ecx, taxiCol
    call IsRoad
    cmp al, 0
    je CannotMove
    movzx ecx, NUM_OBSTACLES
    mov esi, 0
    
CheckObstaclesUp:
    mov al, BYTE PTR taxiCol
    cmp al, obstacleX[esi]
    jne NextObstacleUp
    mov al, BYTE PTR taxiRow
    dec al
    cmp al, obstacleY[esi]
    jne NextObstacleUp
    call HandleObstacleCollision
    jmp CannotMove
    
NextObstacleUp:
    inc esi
    loop CheckObstaclesUp
    movzx ecx, NUM_NPC_CARS
    mov esi, 0
    
CheckNPCCarsUp:
    mov al, BYTE PTR taxiCol
    cmp al, npcCarX[esi]
    jne NextNPCCarUp
    mov al, BYTE PTR taxiRow
    dec al
    cmp al, npcCarY[esi]
    jne NextNPCCarUp
    call HandleNPCCarCollision
    jmp CannotMove
    
NextNPCCarUp:
    inc esi
    loop CheckNPCCarsUp
    dec taxiRow
    
CannotMove:
    popad
    ret
MoveTaxiUp ENDP

MoveTaxiDown PROC
    pushad
    mov eax, taxiRow
    cmp eax, BOARD_SIZE - 1
    jge CannotMoveDown
    mov eax, taxiRow
    inc eax
    mov ecx, taxiCol
    call IsRoad
    cmp al, 0
    je CannotMoveDown
    movzx ecx, NUM_OBSTACLES
    mov esi, 0
    
CheckObstaclesDown:
    mov al, BYTE PTR taxiCol
    cmp al, obstacleX[esi]
    jne NextObstacleDown
    mov al, BYTE PTR taxiRow
    inc al
    cmp al, obstacleY[esi]
    jne NextObstacleDown
    call HandleObstacleCollision
    jmp CannotMoveDown
    
NextObstacleDown:
    inc esi
    loop CheckObstaclesDown
    movzx ecx, NUM_NPC_CARS
    mov esi, 0
    
CheckNPCCarsDown:
    mov al, BYTE PTR taxiCol
    cmp al, npcCarX[esi]
    jne NextNPCCarDown
    mov al, BYTE PTR taxiRow
    inc al
    cmp al, npcCarY[esi]
    jne NextNPCCarDown
    call HandleNPCCarCollision
    jmp CannotMoveDown
    
NextNPCCarDown:
    inc esi
    loop CheckNPCCarsDown
    inc taxiRow
    
CannotMoveDown:
    popad
    ret
MoveTaxiDown ENDP

MoveTaxiLeft PROC
    pushad
    cmp taxiCol, 0
    je CannotMoveLeft
    mov eax, taxiRow
    mov ecx, taxiCol
    dec ecx
    call IsRoad
    cmp al, 0
    je CannotMoveLeft
    movzx ecx, NUM_OBSTACLES
    mov esi, 0
    
CheckObstaclesLeft:
    mov al, BYTE PTR taxiCol
    dec al
    cmp al, obstacleX[esi]
    jne NextObstacleLeft
    mov al, BYTE PTR taxiRow
    cmp al, obstacleY[esi]
    jne NextObstacleLeft
    call HandleObstacleCollision
    jmp CannotMoveLeft
    
NextObstacleLeft:
    inc esi
    loop CheckObstaclesLeft
    movzx ecx, NUM_NPC_CARS
    mov esi, 0
    
CheckNPCCarsLeft:
    mov al, BYTE PTR taxiCol
    dec al
    cmp al, npcCarX[esi]
    jne NextNPCCarLeft
    mov al, BYTE PTR taxiRow
    cmp al, npcCarY[esi]
    jne NextNPCCarLeft
    call HandleNPCCarCollision
    jmp CannotMoveLeft
    
NextNPCCarLeft:
    inc esi
    loop CheckNPCCarsLeft
    dec taxiCol
    
CannotMoveLeft:
    popad
    ret
MoveTaxiLeft ENDP

MoveTaxiRight PROC
    pushad
    mov eax, taxiCol
    cmp eax, BOARD_SIZE - 1
    jge CannotMoveRight
    mov eax, taxiRow
    mov ecx, taxiCol
    inc ecx
    call IsRoad
    cmp al, 0
    je CannotMoveRight
    movzx ecx, NUM_OBSTACLES
    mov esi, 0
    
CheckObstaclesRight:
    mov al, BYTE PTR taxiCol
    inc al
    cmp al, obstacleX[esi]
    jne NextObstacleRight
    mov al, BYTE PTR taxiRow
    cmp al, obstacleY[esi]
    jne NextObstacleRight
    call HandleObstacleCollision
    jmp CannotMoveRight
    
NextObstacleRight:
    inc esi
    loop CheckObstaclesRight
    movzx ecx, NUM_NPC_CARS
    mov esi, 0
    
CheckNPCCarsRight:
    mov al, BYTE PTR taxiCol
    inc al
    cmp al, npcCarX[esi]
    jne NextNPCCarRight
    mov al, BYTE PTR taxiRow
    cmp al, npcCarY[esi]
    jne NextNPCCarRight
    call HandleNPCCarCollision
    jmp CannotMoveRight
    
NextNPCCarRight:
    inc esi
    loop CheckNPCCarsRight
    inc taxiCol
    
CannotMoveRight:
    popad
    ret
MoveTaxiRight ENDP

IsRoad PROC
    push ebx
    push edx
    cmp eax, 0
    jl NotRoad
    cmp eax, BOARD_SIZE
    jge NotRoad
    cmp ecx, 0
    jl NotRoad
    cmp ecx, BOARD_SIZE
    jge NotRoad
    mov ebx, eax
    imul ebx, BOARD_SIZE
    add ebx, ecx
    movzx eax, BYTE PTR [board + ebx]
    cmp al, '.'
    je IsRoadTrue
    jmp NotRoad
    
NotRoad:
    mov al, 0
    jmp IsRoadEnd
    
IsRoadTrue:
    mov al, 1
    
IsRoadEnd:
    pop edx
    pop ebx
    ret
IsRoad ENDP

; ================================= BOARD MANAGEMENT =================================
InitializeBoard PROC
    pushad
    mov ecx, BOARD_SIZE * BOARD_SIZE
    mov edi, OFFSET board
    mov al, '.'
    rep stosb
    mov esi, 1
    mov edi, 1
    call Place_2x2
    mov esi, 1
    mov edi, 6
    call Place_2x3
    mov esi, 2
    mov edi, 11
    call Place_3x2
    mov esi, 1
    mov edi, 17
    call Place_2x2
    mov esi, 6
    mov edi, 2
    call Place_LShape
    mov esi, 6
    mov edi, 6
    call Place_3x3
    mov esi, 7
    mov edi, 12
    call Place_2x2
    mov esi, 6
    mov edi, 16
    call Place_TShape
    mov esi, 11
    mov edi, 1
    call Place_3x2
    mov esi, 12
    mov edi, 7
    call Place_2x2
    mov esi, 11
    mov edi, 11
    call Place_LShape
    mov esi, 11
    mov edi, 17
    call Place_2x3
    mov esi, 16
    mov edi, 2
    call Place_2x2
    mov esi, 17
    mov edi, 6
    call Place_3x2
    mov esi, 16
    mov edi, 16
    call Place_2x3
    mov eax, 0
    
ClearHRoads:
    mov ecx, BOARD_SIZE
    
ClearHCols:
    push eax
    push ecx
    mov ebx, eax
    cmp ebx, 0
    je SetRoad
    cmp ebx, 5
    je SetRoad
    cmp ebx, 10
    je SetRoad
    cmp ebx, 15
    je SetRoad
    jmp SkipRoad
    
SetRoad:
    mov ebx, eax
    imul ebx, BOARD_SIZE
    add ebx, ecx
    dec ebx
    mov BYTE PTR [board + ebx], '.'
    
SkipRoad:
    pop ecx
    pop eax
    dec ecx
    jnz ClearHCols
    inc eax
    cmp eax, BOARD_SIZE
    jl ClearHRoads
    mov eax, 0
    
ClearVRoads:
    mov ecx, BOARD_SIZE
    
ClearVCols:
    push eax
    push ecx
    mov ebx, ecx
    dec ebx
    cmp ebx, 0
    je SetVRoad
    cmp ebx, 5
    je SetVRoad
    cmp ebx, 10
    je SetVRoad
    cmp ebx, 15
    je SetVRoad
    jmp SkipVRoad
    
SetVRoad:
    mov ebx, eax
    imul ebx, BOARD_SIZE
    mov edx, ecx
    dec edx
    add ebx, edx
    mov BYTE PTR [board + ebx], '.'
    
SkipVRoad:
    pop ecx
    pop eax
    dec ecx
    jnz ClearVCols
    inc eax
    cmp eax, BOARD_SIZE
    jl ClearVRoads
    mov taxiRow, 0
    mov taxiCol, 0
    popad
    ret
InitializeBoard ENDP

Place_2x2 PROC
    pushad
    mov ecx, 2
Row2x2:
    push ecx
    mov ecx, 2
Col2x2:
    mov eax, esi
    mov ebx, edi
    call PlaceBlock
    inc edi
    dec ecx
    jnz Col2x2
    sub edi, 2
    inc esi
    pop ecx
    dec ecx
    jnz Row2x2
    popad
    ret
Place_2x2 ENDP

Place_3x2 PROC
    pushad
    mov ecx, 2
Row3x2:
    push ecx
    mov ecx, 3
Col3x2:
    mov eax, esi
    mov ebx, edi
    call PlaceBlock
    inc edi
    dec ecx
    jnz Col3x2
    sub edi, 3
    inc esi
    pop ecx
    dec ecx
    jnz Row3x2
    popad
    ret
Place_3x2 ENDP

Place_2x3 PROC
    pushad
    mov ecx, 3
Row2x3:
    push ecx
    mov ecx, 2
Col2x3:
    mov eax, esi
    mov ebx, edi
    call PlaceBlock
    inc edi
    dec ecx
    jnz Col2x3
    sub edi, 2
    inc esi
    pop ecx
    dec ecx
    jnz Row2x3
    popad
    ret
Place_2x3 ENDP

Place_3x3 PROC
    pushad
    mov ecx, 3
Row3x3:
    push ecx
    mov ecx, 3
Col3x3:
    mov eax, esi
    mov ebx, edi
    call PlaceBlock
    inc edi
    dec ecx
    jnz Col3x3
    sub edi, 3
    inc esi
    pop ecx
    dec ecx
    jnz Row3x3
    popad
    ret
Place_3x3 ENDP

Place_LShape PROC
    pushad
    mov ecx, 3
LVert:
    mov eax, esi
    mov ebx, edi
    call PlaceBlock
    inc esi
    dec ecx
    jnz LVert
    dec esi
    inc edi
    mov eax, esi
    mov ebx, edi
    call PlaceBlock
    inc edi
    mov eax, esi
    mov ebx, edi
    call PlaceBlock
    popad
    ret
Place_LShape ENDP

Place_TShape PROC
    pushad
    push esi
    push edi
    mov ecx, 3
THoriz:
    mov eax, esi
    mov ebx, edi
    call PlaceBlock
    inc edi
    dec ecx
    jnz THoriz
    pop edi
    pop esi
    inc edi
    inc esi
    mov eax, esi
    mov ebx, edi
    call PlaceBlock
    inc esi
    mov eax, esi
    mov ebx, edi
    call PlaceBlock
    popad
    ret
Place_TShape ENDP

PlaceBlock PROC
    pushad
    cmp eax, 0
    jl SkipPlace
    cmp eax, BOARD_SIZE
    jge SkipPlace
    cmp ebx, 0
    jl SkipPlace
    cmp ebx, BOARD_SIZE
    jge SkipPlace
    imul eax, BOARD_SIZE
    add eax, ebx
    mov BYTE PTR [board + eax], 219
    
SkipPlace:
    popad
    ret
PlaceBlock ENDP

; ================================= DRAWING & DISPLAYING =================================
DrawBoard PROC
    pushad
    xor eax, eax
    
DrawRows:
    xor ecx, ecx
    
DrawCols:
    push eax
    push ecx
    mov ebx, eax
    imul ebx, BOARD_SIZE
    add ebx, ecx
    movzx esi, BYTE PTR [board + ebx]
    movzx edx, boardOriginCol
    add dl, cl
    movzx ebx, boardOriginRow
    add bl, al
    mov dh, bl
    call Gotoxy
    pop ecx
    pop eax
    push eax
    push ecx
    cmp eax, taxiRow
    jne NotTaxi
    cmp ecx, taxiCol
    jne NotTaxi
    cmp chosenTaxi, 2
    je YellowT
    mov eax, 12
    jmp DrawT
    
YellowT:
    mov eax, 14
    
DrawT:
    call SetTextColor
    mov al, 'T'
    call WriteChar
    jmp NextCell
    
NotTaxi:
    cmp esi, '.'
    je DrawRoad
    mov eax, 8
    call SetTextColor
    mov eax, esi
    call WriteChar
    jmp NextCell
    
DrawRoad:
    mov eax, 7
    call SetTextColor
    mov al, '.'
    call WriteChar
    
NextCell:
    pop ecx
    pop eax
    inc ecx
    cmp ecx, BOARD_SIZE
    jl DrawCols
    inc eax
    cmp eax, BOARD_SIZE
    jl DrawRows
    popad
    ret
DrawBoard ENDP

DrawScore PROC
    pushad
    mov dh, 0
    mov dl, 50
    call Gotoxy
    mov eax, 15
    call SetTextColor
    mov edx, OFFSET scoreMsg
    call WriteString
    mov eax, score
    call WriteInt
    popad
    ret
DrawScore ENDP

DrawControls PROC
    pushad
    movzx eax, boardOriginRow
    add eax, BOARD_SIZE
    inc eax
    mov dh, 22
    mov dl, 0
    call Gotoxy
    mov eax, 15
    call SetTextColor
    mov edx, OFFSET initMsg
    call WriteString
    popad
    ret
DrawControls ENDP

DrawPassenger1 PROC
    pushad
    cmp passenger1State, 1
    je SkipPassenger1
    mov al, passenger1X
    add al, boardOriginCol
    mov dl, al
    mov al, passenger1Y
    add al, boardOriginRow
    mov dh, al
    call Gotoxy
    mov eax, 15
    call SetTextColor
    mov al, 'P'
    call WriteChar
    
SkipPassenger1:
    popad
    ret
DrawPassenger1 ENDP

DrawPassenger2 PROC
    pushad
    cmp passenger2State, 1
    je SkipPassenger2
    mov al, passenger2X
    add al, boardOriginCol
    mov dl, al
    mov al, passenger2Y
    add al, boardOriginRow
    mov dh, al
    call Gotoxy
    mov eax, 15
    call SetTextColor
    mov al, 'P'
    call WriteChar
    
SkipPassenger2:
    popad
    ret
DrawPassenger2 ENDP

DrawPassenger3 PROC
    pushad
    cmp passenger3State, 1
    je SkipPassenger3
    mov al, passenger3X
    add al, boardOriginCol
    mov dl, al
    mov al, passenger3Y
    add al, boardOriginRow
    mov dh, al
    call Gotoxy
    mov eax, 15
    call SetTextColor
    mov al, 'P'
    call WriteChar
    
SkipPassenger3:
    popad
    ret
DrawPassenger3 ENDP

DrawDestination PROC
    pushad
    cmp hasPassenger, 1
    jne NoDestination
    mov al, destX
    add al, boardOriginCol
    mov dl, al
    mov al, destY
    add al, boardOriginRow
    mov dh, al
    call Gotoxy
    mov eax, 10
    call SetTextColor
    mov al, 'D'
    call WriteChar
    
NoDestination:
    popad
    ret
DrawDestination ENDP

; ================================= CLEAR MESSAGE AREA =================================
ClearMessageArea PROC
    pushad
    mov dh, 23
    mov dl, 0
    call Gotoxy
    mov ecx, 80
    mov eax, 7
    call SetTextColor
    
ClearMsg:
    mov al, ' '
    call WriteChar
    loop ClearMsg
    popad
    ret
ClearMessageArea ENDP

; ================================= PASSENGER MANAGEMENT =================================
InitializePassenger1 PROC
    pushad
    
FindValidSpot1:
    mov eax, BOARD_SIZE
    call RandomRange
    mov passenger1X, al
    mov eax, BOARD_SIZE
    call RandomRange
    mov passenger1Y, al
    movzx eax, passenger1Y
    movzx ecx, passenger1X
    mov ebx, eax
    imul ebx, BOARD_SIZE
    add ebx, ecx
    mov al, BYTE PTR [board + ebx]
    cmp al, '.'
    jne FindValidSpot1
    mov al, passenger1X
    cmp al, BYTE PTR taxiCol
    jne PositionOK1
    mov al, passenger1Y
    cmp al, BYTE PTR taxiRow
    je FindValidSpot1
    
PositionOK1:
    mov passenger1State, 0
    popad
    ret
InitializePassenger1 ENDP

InitializePassenger2 PROC
    pushad
    
FindValidSpot2:
    mov eax, BOARD_SIZE
    call RandomRange
    mov passenger2X, al
    mov eax, BOARD_SIZE
    call RandomRange
    mov passenger2Y, al
    movzx eax, passenger2Y
    movzx ecx, passenger2X
    mov ebx, eax
    imul ebx, BOARD_SIZE
    add ebx, ecx
    mov al, BYTE PTR [board + ebx]
    cmp al, '.'
    jne FindValidSpot2
    mov al, passenger2X
    cmp al, BYTE PTR taxiCol
    jne PositionOK2
    mov al, passenger2Y
    cmp al, BYTE PTR taxiRow
    je FindValidSpot2
    
PositionOK2:
    mov passenger2State, 0
    popad
    ret
InitializePassenger2 ENDP

InitializePassenger3 PROC
    pushad
    
FindValidSpot3:
    mov eax, BOARD_SIZE
    call RandomRange
    mov passenger3X, al
    mov eax, BOARD_SIZE
    call RandomRange
    mov passenger3Y, al
    movzx eax, passenger3Y
    movzx ecx, passenger3X
    mov ebx, eax
    imul ebx, BOARD_SIZE
    add ebx, ecx
    mov al, BYTE PTR [board + ebx]
    cmp al, '.'
    jne FindValidSpot3
    mov al, passenger3X
    cmp al, BYTE PTR taxiCol
    jne PositionOK3
    mov al, passenger3Y
    cmp al, BYTE PTR taxiRow
    je FindValidSpot3
    
PositionOK3:
    mov passenger3State, 0
    popad
    ret
InitializePassenger3 ENDP

CreateDestination PROC
    pushad
    
FindValidDest:
    mov eax, BOARD_SIZE
    call RandomRange
    mov destX, al
    mov eax, BOARD_SIZE
    call RandomRange
    mov destY, al
    movzx eax, destY
    movzx ecx, destX
    mov ebx, eax
    imul ebx, BOARD_SIZE
    add ebx, ecx
    mov al, BYTE PTR [board + ebx]
    cmp al, '.'
    jne FindValidDest
    movzx ecx, NUM_OBSTACLES
    mov esi, 0
    
CheckObstaclesDest:
    mov al, destX
    cmp al, obstacleX[esi]
    jne NextObstacleDest
    mov al, destY
    cmp al, obstacleY[esi]
    je FindValidDest
    
NextObstacleDest:
    inc esi
    loop CheckObstaclesDest
    movzx ecx, NUM_NPC_CARS
    mov esi, 0
    
CheckNPCCarsDest:
    mov al, destX
    cmp al, npcCarX[esi]
    jne NextNPCCarDest
    mov al, destY
    cmp al, npcCarY[esi]
    je FindValidDest
    
NextNPCCarDest:
    inc esi
    loop CheckNPCCarsDest
    
DestinationOK:
    popad
    ret
CreateDestination ENDP

HandlePickDrop PROC
    pushad
    cmp hasPassenger, 1
    je TryDropPassenger
    cmp passenger1State, 0
    jne CheckPassenger2
    mov al, BYTE PTR taxiCol
    mov bl, passenger1X
    sub al, bl
    jns CheckCol1Positive
    neg al
    
CheckCol1Positive:
    cmp al, 1
    ja CheckPassenger2
    mov al, BYTE PTR taxiRow
    mov bl, passenger1Y
    sub al, bl
    jns CheckRow1Positive
    neg al
    
CheckRow1Positive:
    cmp al, 1
    ja CheckPassenger2
    mov al, BYTE PTR taxiCol
    cmp al, passenger1X
    jne PickupPassenger1
    mov al, BYTE PTR taxiRow
    cmp al, passenger1Y
    jne PickupPassenger1
    sub score, 5
    call ClearMessageArea
    mov dh, 23
    mov dl, 0
    call Gotoxy
    mov eax, 12
    call SetTextColor
    mov edx, OFFSET hitPassengerMsg
    call WriteString
    jmp PickDropEnd
    
PickupPassenger1:
    mov passenger1State, 1
    mov hasPassenger, 1
    mov currentPassenger, 1
    call CreateDestination
    call PlayPickupSound
    call ClearMessageArea
    mov dh, 23
    mov dl, 0
    call Gotoxy
    mov eax, 10
    call SetTextColor
    mov edx, OFFSET pickupMsg
    call WriteString
    jmp PickDropEnd
    
CheckPassenger2:
    cmp passenger2State, 0
    jne CheckPassenger3
    mov al, BYTE PTR taxiCol
    mov bl, passenger2X
    sub al, bl
    jns CheckCol2Positive
    neg al
    
CheckCol2Positive:
    cmp al, 1
    ja CheckPassenger3
    mov al, BYTE PTR taxiRow
    mov bl, passenger2Y
    sub al, bl
    jns CheckRow2Positive
    neg al
    
CheckRow2Positive:
    cmp al, 1
    ja CheckPassenger3
    mov al, BYTE PTR taxiCol
    cmp al, passenger2X
    jne PickupPassenger2
    mov al, BYTE PTR taxiRow
    cmp al, passenger2Y
    jne PickupPassenger2
    sub score, 5
    call ClearMessageArea
    mov dh, 23
    mov dl, 0
    call Gotoxy
    mov eax, 12
    call SetTextColor
    mov edx, OFFSET hitPassengerMsg
    call WriteString
    jmp PickDropEnd
    
PickupPassenger2:
    mov passenger2State, 1
    mov hasPassenger, 1
    mov currentPassenger, 2
    call CreateDestination
    call PlayPickupSound
    call ClearMessageArea
    mov dh, 23
    mov dl, 0
    call Gotoxy
    mov eax, 10
    call SetTextColor
    mov edx, OFFSET pickupMsg
    call WriteString
    jmp PickDropEnd
    
CheckPassenger3:
    cmp passenger3State, 0
    jne PickDropEnd
    mov al, BYTE PTR taxiCol
    mov bl, passenger3X
    sub al, bl
    jns CheckCol3Positive
    neg al
    
CheckCol3Positive:
    cmp al, 1
    ja PickDropEnd
    mov al, BYTE PTR taxiRow
    mov bl, passenger3Y
    sub al, bl
    jns CheckRow3Positive
    neg al
    
CheckRow3Positive:
    cmp al, 1
    ja PickDropEnd
    mov al, BYTE PTR taxiCol
    cmp al, passenger3X
    jne PickupPassenger3
    mov al, BYTE PTR taxiRow
    cmp al, passenger3Y
    jne PickupPassenger3
    sub score, 5
    call PlayHitSound
    call ClearMessageArea
    mov dh, 23
    mov dl, 0
    call Gotoxy
    mov eax, 12
    call SetTextColor
    mov edx, OFFSET hitPassengerMsg
    call WriteString
    jmp PickDropEnd
    
PickupPassenger3:
    mov passenger3State, 1
    mov hasPassenger, 1
    mov currentPassenger, 3
    call CreateDestination
    call PlayPickupSound
    call ClearMessageArea
    mov dh, 23
    mov dl, 0
    call Gotoxy
    mov eax, 10
    call SetTextColor
    mov edx, OFFSET pickupMsg
    call WriteString
    jmp PickDropEnd
    
TryDropPassenger:
    mov al, BYTE PTR taxiCol
    cmp al, destX
    jne NotAtDestination
    mov al, BYTE PTR taxiRow
    cmp al, destY
    jne NotAtDestination
    mov hasPassenger, 0
    add score, 10
    call PlayDropSound
    cmp gameMode, 1
    jne SkipCareerTracking
    inc passengersDelivered
    mov eax, passengersDelivered
    cmp eax, passengersPerLevel
    jl SkipLevelCheck
    call NextLevel
    jmp PickDropEnd
    
SkipLevelCheck:
SkipCareerTracking:
    cmp currentPassenger, 1
    je ResetPassenger1
    cmp currentPassenger, 2
    je ResetPassenger2
    
ResetPassenger3:
    mov passenger3State, 0
    call InitializePassenger3
    jmp DropComplete
    
ResetPassenger1:
    mov passenger1State, 0
    call InitializePassenger1
    jmp DropComplete
    
ResetPassenger2:
    mov passenger2State, 0
    call InitializePassenger2
    
DropComplete:
    mov currentPassenger, 0
    call ClearMessageArea
    mov dh, 23
    mov dl, 0
    call Gotoxy
    mov eax, 10
    call SetTextColor
    mov edx, OFFSET dropMsg
    call WriteString
    jmp PickDropEnd
    
NotAtDestination:
    call ClearMessageArea
    mov dh, 23
    mov dl, 0
    call Gotoxy
    mov eax, 12
    call SetTextColor
    mov edx, OFFSET noPassengerMsg
    call WriteString
    
PickDropEnd:
    cmp score, 0
    jge ScoreOK
    mov score, 0
    
ScoreOK:
    popad
    ret
HandlePickDrop ENDP

; ================================= OBSTACLE MANAGEMENT =================================
InitializeObstacles PROC
    pushad
    movzx ecx, NUM_OBSTACLES
    mov esi, 0
    
InitObstacleLoop:
    push ecx
    push esi
    cmp esi, 3
    jae SetTree
    mov obstacleType[esi], 'B'
    jmp TypeSet
    
SetTree:
    mov obstacleType[esi], 'T'
    
TypeSet:
    call InitializeSingleObstacle
    pop esi
    pop ecx
    inc esi
    loop InitObstacleLoop
    popad
    ret
InitializeObstacles ENDP

InitializeSingleObstacle PROC
    pushad
    
FindValidObstacleSpot:
    mov eax, BOARD_SIZE
    call RandomRange
    mov obstacleX[esi], al
    mov eax, BOARD_SIZE
    call RandomRange
    mov obstacleY[esi], al
    movzx eax, obstacleY[esi]
    movzx ecx, obstacleX[esi]
    mov ebx, eax
    imul ebx, BOARD_SIZE
    add ebx, ecx
    mov al, BYTE PTR [board + ebx]
    cmp al, '.'
    jne FindValidObstacleSpot
    mov al, obstacleX[esi]
    cmp al, BYTE PTR taxiCol
    jne CheckPassengers
    mov al, obstacleY[esi]
    cmp al, BYTE PTR taxiRow
    je FindValidObstacleSpot
    
CheckPassengers:
    mov al, obstacleX[esi]
    cmp al, passenger1X
    jne CheckPassenger2
    mov al, obstacleY[esi]
    cmp al, passenger1Y
    je FindValidObstacleSpot
    
CheckPassenger2:
    mov al, obstacleX[esi]
    cmp al, passenger2X
    jne CheckPassenger3
    mov al, obstacleY[esi]
    cmp al, passenger2Y
    je FindValidObstacleSpot
    
CheckPassenger3:
    mov al, obstacleX[esi]
    cmp al, passenger3X
    jne CheckOtherObstacles
    mov al, obstacleY[esi]
    cmp al, passenger3Y
    je FindValidObstacleSpot
    
CheckOtherObstacles:
    mov edi, 0
    
CheckObstacleLoop:
    cmp edi, esi
    je SkipObstacleCheck
    mov al, obstacleX[esi]
    cmp al, obstacleX[edi]
    jne SkipObstacleCheck
    mov al, obstacleY[esi]
    cmp al, obstacleY[edi]
    je FindValidObstacleSpot
    
SkipObstacleCheck:
    inc edi
    movzx ebx, NUM_OBSTACLES
    cmp edi, ebx
    jl CheckObstacleLoop
    
ObstacleOK:
    popad
    ret
InitializeSingleObstacle ENDP

HandleObstacleCollision PROC
    pushad
    call PlayHitSound
    call ClearMessageArea
    mov dh, 23
    mov dl, 0
    call Gotoxy
    mov eax, 12
    call SetTextColor
    mov edx, OFFSET obstacleMsg
    call WriteString
    mov al, obstacleType[esi]
    cmp al, 'B'
    je BoxCollision
    cmp al, 'T'
    je TreeCollision
    jmp PenaltyApplied
    
BoxCollision:
    cmp chosenTaxi, 2
    je YellowTaxiBox
    sub score, 2
    jmp PenaltyApplied
    
YellowTaxiBox:
    sub score, 4
    jmp PenaltyApplied
    
TreeCollision:
    cmp chosenTaxi, 2
    je YellowTaxiTree
    sub score, 2
    jmp PenaltyApplied
    
YellowTaxiTree:
    sub score, 4
    
PenaltyApplied:
    cmp score, 0
    jge ScoreOK
    mov score, 0
    
ScoreOK:
    popad
    ret
HandleObstacleCollision ENDP

DrawObstacles PROC
    pushad
    movzx ecx, NUM_OBSTACLES
    mov esi, 0
    
DrawObstacleLoop:
    push ecx
    push esi
    mov al, obstacleX[esi]
    add al, boardOriginCol
    mov dl, al
    mov al, obstacleY[esi]
    add al, boardOriginRow
    mov dh, al
    call Gotoxy
    mov al, obstacleType[esi]
    cmp al, 'B'
    je DrawBox
    cmp al, 'T'
    je DrawTree
    
DrawBox:
    mov eax, 12
    jmp DrawObstacleChar
    
DrawTree:
    mov eax, 10
    
DrawObstacleChar:
    call SetTextColor
    mov al, obstacleType[esi]
    call WriteChar
    pop esi
    pop ecx
    inc esi
    loop DrawObstacleLoop
    popad
    ret
DrawObstacles ENDP

; ================================= TIME MANAGEMENT =================================
UpdateTimer PROC
    pushad
    cmp gameMode, 3
    jne TimerEnd
    call GetMSeconds
    sub eax, startTime
    mov ebx, 1000
    xor edx, edx
    div ebx
    mov ebx, 60
    cmp difficulty, 1
    je EasyTimeCalc
    cmp difficulty, 3
    je HardTimeCalc
    jmp TimeCalcDone
    
EasyTimeCalc:
    mov ebx, 90
    jmp TimeCalcDone
    
HardTimeCalc:
    mov ebx, 40
    
TimeCalcDone:
    sub ebx, eax
    mov timeLeft, ebx
    cmp timeLeft, 0
    jg TimerEnd
    mov timeLeft, 0
    call CheckAndUpdateLeaderboard
    call ClrScr
    mov dh, 10
    mov dl, 30
    call Gotoxy
    mov eax, 12
    call SetTextColor
    mov edx, OFFSET gameOverMsg
    call WriteString
    mov dh, 12
    mov dl, 30
    call Gotoxy
    mov eax, 15
    call SetTextColor
    mov edx, OFFSET scoreMsg
    call WriteString
    mov eax, score
    call WriteInt
    mov dh, 14
    mov dl, 30
    call Gotoxy
    mov edx, OFFSET pressAnyKeyMsg
    call WriteString
    call ReadChar
    popad
    ret
    
TimerEnd:
    popad
    ret
UpdateTimer ENDP

DrawTimer PROC
    pushad
    cmp gameMode, 3
    jne TimerDisplayEnd
    mov dh, 1
    mov dl, 30
    call Gotoxy
    mov eax, 14
    call SetTextColor
    mov edx, OFFSET timeMsg
    call WriteString
    mov eax, timeLeft
    call WriteInt
    mov al, 's'
    call WriteChar
    
TimerDisplayEnd:
    popad
    ret
DrawTimer ENDP

; ================================= NPC CAR MANAGEMENT =================================
InitializeNPCCars PROC
    pushad
    movzx ecx, NUM_NPC_CARS
    mov esi, 0
    
InitNPCCarLoop:
    push ecx
    push esi
    call InitializeSingleNPCCar
    pop esi
    pop ecx
    inc esi
    loop InitNPCCarLoop
    popad
    ret
InitializeNPCCars ENDP

InitializeSingleNPCCar PROC
    pushad
    
FindValidNPCCarSpot:
    mov eax, BOARD_SIZE
    call RandomRange
    mov npcCarX[esi], al
    mov eax, BOARD_SIZE
    call RandomRange
    mov npcCarY[esi], al
    movzx eax, npcCarY[esi]
    movzx ecx, npcCarX[esi]
    mov ebx, eax
    imul ebx, BOARD_SIZE
    add ebx, ecx
    mov al, BYTE PTR [board + ebx]
    cmp al, '.'
    jne FindValidNPCCarSpot
    mov al, npcCarX[esi]
    cmp al, BYTE PTR taxiCol
    jne CheckPassengersNPC
    mov al, npcCarY[esi]
    cmp al, BYTE PTR taxiRow
    je FindValidNPCCarSpot
    
CheckPassengersNPC:
    mov al, npcCarX[esi]
    cmp al, passenger1X
    jne CheckPassenger2NPC
    mov al, npcCarY[esi]
    cmp al, passenger1Y
    je FindValidNPCCarSpot
    
CheckPassenger2NPC:
    mov al, npcCarX[esi]
    cmp al, passenger2X
    jne CheckPassenger3NPC
    mov al, npcCarY[esi]
    cmp al, passenger2Y
    je FindValidNPCCarSpot
    
CheckPassenger3NPC:
    mov al, npcCarX[esi]
    cmp al, passenger3X
    jne CheckObstaclesNPC
    mov al, npcCarY[esi]
    cmp al, passenger3Y
    je FindValidNPCCarSpot
    
CheckObstaclesNPC:
    mov edi, 0
    
CheckObstaclesNPCLoop:
    mov al, npcCarX[esi]
    cmp al, obstacleX[edi]
    jne SkipObstacleCheckNPC
    mov al, npcCarY[esi]
    cmp al, obstacleY[edi]
    je FindValidNPCCarSpot
    
SkipObstacleCheckNPC:
    inc edi
    movzx ebx, NUM_OBSTACLES
    cmp edi, ebx
    jl CheckObstaclesNPCLoop
    
CheckOtherNPCCars:
    mov edi, 0
    
CheckNPCCarLoop:
    cmp edi, esi
    je SkipNPCCarCheck
    mov al, npcCarX[esi]
    cmp al, npcCarX[edi]
    jne SkipNPCCarCheck
    mov al, npcCarY[esi]
    cmp al, npcCarY[edi]
    je FindValidNPCCarSpot
    
SkipNPCCarCheck:
    inc edi
    movzx ebx, NUM_NPC_CARS
    cmp edi, ebx
    jl CheckNPCCarLoop
    
NPCCarOK:
    popad
    ret
InitializeSingleNPCCar ENDP

HandleNPCCarCollision PROC
    pushad
    call PlayHitSound
    call ClearMessageArea
    mov dh, 23
    mov dl, 0
    call Gotoxy
    mov eax, 12
    call SetTextColor
    mov edx, OFFSET npcCarMsg
    call WriteString
    cmp chosenTaxi, 2
    je YellowTaxiNPCCar
    sub score, 3
    jmp NPCPenaltyApplied
    
YellowTaxiNPCCar:
    sub score, 2
    
NPCPenaltyApplied:
    cmp score, 0
    jge NPCScoreOK
    mov score, 0
    
NPCScoreOK:
    popad
    ret
HandleNPCCarCollision ENDP

DrawNPCCars PROC
    pushad
    movzx ecx, NUM_NPC_CARS
    mov esi, 0
    
DrawNPCCarLoop:
    push ecx
    push esi
    mov al, npcCarX[esi]
    add al, boardOriginCol
    mov dl, al
    mov al, npcCarY[esi]
    add al, boardOriginRow
    mov dh, al
    call Gotoxy
    mov eax, 9
    call SetTextColor
    mov al, 'C'
    call WriteChar
    pop esi
    pop ecx
    inc esi
    loop DrawNPCCarLoop
    popad
    ret
DrawNPCCars ENDP

; ================================= LEVEL DISPLAY =================================
DrawLevel PROC
    pushad
    cmp gameMode, 1
    jne LevelDisplayEnd
    mov dh, 0
    mov dl, 65
    call Gotoxy
    mov eax, 14
    call SetTextColor
    mov edx, OFFSET levelMsg
    call WriteString
    mov eax, level
    call WriteInt
    mov dh, 1
    mov dl, 65
    call Gotoxy
    mov edx, OFFSET scoreMsg
    call WriteString
    mov eax, passengersDelivered
    call WriteInt
    mov al, '/'
    call WriteChar
    mov eax, passengersPerLevel
    call WriteInt
    mov al, ' '
    call WriteChar
    mov al, 'p'
    call WriteChar
    mov al, 'a'
    call WriteChar
    mov al, 's'
    call WriteChar
    mov al, 's'
    call WriteChar
    
LevelDisplayEnd:
    popad
    ret
DrawLevel ENDP

; ================================= CAREER MODE LEVEL MANAGEMENT =================================
NextLevel PROC
    pushad
    mov dh, 20
    mov dl, 20
    call Gotoxy
    mov eax, 14
    call SetTextColor
    mov edx, OFFSET levelCompleteMsg
    call WriteString
    call PlayLevelUpSound
    inc level
    mov passengersDelivered, 0
    mov eax, level
    add eax, 1
    mov NUM_OBSTACLES, al
    mov NUM_NPC_CARS, al
    call InitializeObstacles
    call InitializeNPCCars
    call InitializePassenger1
    call InitializePassenger2
    call InitializePassenger3
    mov dh, 22
    mov dl, 20
    call Gotoxy
    mov edx, OFFSET pressAnyKeyMsg
    call WriteString
    call ReadChar
    jmp NextLevelEnd
    
GameComplete:
    call ClrScr
    mov dh, 10
    mov dl, 25
    call Gotoxy
    mov eax, 14
    call SetTextColor
    mov edx, OFFSET gameCompleteMsg
    call WriteString
    mov dh, 12
    mov dl, 25
    call Gotoxy
    mov edx, OFFSET scoreMsg
    call WriteString
    mov eax, score
    call WriteInt
    mov dh, 14
    mov dl, 25
    call Gotoxy
    mov edx, OFFSET pressAnyKeyMsg
    call WriteString
    call ReadChar
    popad
    ret
    
NextLevelEnd:
    popad
    ret
NextLevel ENDP

; ================================= FINAL STATS DISPLAY =================================
DisplayFinalStats PROC
    pushad
    call CheckAndUpdateLeaderboard
    call ClrScr
    mov dh, 8
    mov dl, 25
    call Gotoxy
    mov eax, 14
    call SetTextColor
    mov edx, OFFSET quitGameMsg
    call WriteString
    mov eax, 15
    call SetTextColor
    mov eax, score
    call WriteInt
    cmp gameMode, 1
    jne SkipLevelDisplay
    mov edx, OFFSET quitLevelMsg
    call WriteString
    mov eax, level
    call WriteInt
    
SkipLevelDisplay:
    call Crlf
    call Crlf
    mov edx, OFFSET playerName
    cmp BYTE PTR [edx], 0
    je NoName
    mov eax, 11
    call SetTextColor
    mov edx, OFFSET playerName
    call WriteString
    mov al, 's'
    call WriteChar
    mov al, ' '
    call WriteChar
    mov al, 'p'
    call WriteChar
    mov al, 'e'
    call WriteChar
    mov al, 'r'
    call WriteChar
    mov al, 'f'
    call WriteChar
    mov al, 'o'
    call WriteChar
    mov al, 'r'
    call WriteChar
    mov al, 'm'
    call WriteChar
    mov al, 'a'
    call WriteChar
    mov al, 'n'
    call WriteChar
    mov al, 'c'
    call WriteChar
    mov al, 'e'
    call WriteChar
    
NoName:
    call Crlf
    call Crlf
    mov eax, 7
    call SetTextColor
    mov edx, OFFSET pressAnyKeyMsg
    call WriteString
    call ReadChar
    popad
    ret
DisplayFinalStats ENDP

; ================================= LEADERBOARD MANAGEMENT =================================
LoadLeaderboard PROC
    pushad
    mov ecx, MAX_LEADERBOARD_ENTRIES
    mov edi, OFFSET leaderboardScores
    
InitScores:
    mov DWORD PTR [edi], 0
    add edi, 4
    loop InitScores
    mov edx, OFFSET fileName
    call OpenInputFile
    mov fileHandle, eax
    cmp eax, INVALID_HANDLE_VALUE
    je FileNotFound
    mov eax, fileHandle
    mov edx, OFFSET tempBuffer
    mov ecx, 256
    call ReadFromFile
    mov bytesRead, eax
    mov eax, fileHandle
    call CloseFile
    call ParseLeaderboardData
    jmp LoadEnd
    
FileNotFound:
LoadEnd:
    popad
    ret
LoadLeaderboard ENDP

ParseLeaderboardData PROC
    pushad
    mov esi, OFFSET tempBuffer
    mov edi, 0
    
ParseLoop:
    cmp edi, MAX_LEADERBOARD_ENTRIES
    jge ParseDone
    cmp bytesRead, 0
    jle ParseDone
    
SkipWhitespace:
    mov al, BYTE PTR [esi]
    cmp al, 0
    je ParseDone
    cmp al, 13
    je NextChar
    cmp al, 10
    je NextChar
    cmp al, ' '
    je NextChar
    jmp ReadName
    
NextChar:
    inc esi
    dec bytesRead
    jmp SkipWhitespace
    
ReadName:
    mov eax, edi
    mov ebx, 32
    mul ebx
    add eax, OFFSET leaderboardNames
    mov ebx, eax
    mov ecx, 0
    
CopyNameLoop:
    mov al, BYTE PTR [esi]
    cmp al, ','
    je NameDone
    cmp al, 0
    je ParseDone
    cmp al, 13
    je ParseDone
    cmp al, 10
    je ParseDone
    cmp ecx, 31
    jge SkipToComma
    mov BYTE PTR [ebx], al
    inc ebx
    inc ecx
    inc esi
    dec bytesRead
    jmp CopyNameLoop
    
SkipToComma:
    inc esi
    dec bytesRead
    mov al, BYTE PTR [esi]
    cmp al, ','
    jne SkipToComma
    
NameDone:
    mov BYTE PTR [ebx], 0
    inc esi
    dec bytesRead
    mov eax, 0
    mov ecx, 0
    
ReadScore:
    mov bl, BYTE PTR [esi]
    cmp bl, '0'
    jb ScoreDone
    cmp bl, '9'
    ja ScoreDone
    push edx
    mov edx, 10
    mul edx
    pop edx
    sub bl, '0'
    movzx ecx, bl
    add eax, ecx
    inc esi
    dec bytesRead
    jmp ReadScore
    
ScoreDone:
    mov ebx, edi
    shl ebx, 2
    mov DWORD PTR [leaderboardScores + ebx], eax
    inc edi
    jmp ParseLoop
    
ParseDone:
    popad
    ret
ParseLeaderboardData ENDP

SaveLeaderboard PROC
    pushad
    mov edx, OFFSET fileName
    call CreateOutputFile
    mov fileHandle, eax
    cmp eax, INVALID_HANDLE_VALUE
    je SaveError
    mov edi, OFFSET tempBuffer
    mov esi, 0
    
BuildLoop:
    cmp esi, MAX_LEADERBOARD_ENTRIES
    jge BuildDone
    mov ebx, esi
    shl ebx, 2
    mov eax, DWORD PTR [leaderboardScores + ebx]
    cmp eax, 0
    je BuildDone
    mov eax, esi
    mov ebx, 32
    mul ebx
    add eax, OFFSET leaderboardNames
    mov ebx, eax
    
CopyName:
    mov al, BYTE PTR [ebx]
    cmp al, 0
    je NameCopied
    mov BYTE PTR [edi], al
    inc edi
    inc ebx
    jmp CopyName
    
NameCopied:
    mov BYTE PTR [edi], ','
    inc edi
    mov ebx, esi
    shl ebx, 2
    mov eax, DWORD PTR [leaderboardScores + ebx]
    call ConvertScoreToString
    mov BYTE PTR [edi], 13
    inc edi
    mov BYTE PTR [edi], 10
    inc edi
    inc esi
    jmp BuildLoop
    
BuildDone:
    mov BYTE PTR [edi], 0
    mov eax, edi
    sub eax, OFFSET tempBuffer
    mov eax, fileHandle
    mov edx, OFFSET tempBuffer
    mov ecx, edi
    sub ecx, OFFSET tempBuffer
    call WriteToFile
    mov eax, fileHandle
    call CloseFile
    
SaveError:
    popad
    ret
SaveLeaderboard ENDP

ConvertScoreToString PROC
    push ebx
    push ecx
    push edx
    push esi
    cmp eax, 0
    jne NotZero
    mov BYTE PTR [edi], '0'
    inc edi
    jmp ConvertDone
    
NotZero:
    mov ebx, 10
    mov esi, edi
    
CountDigits:
    xor edx, edx
    div ebx
    add dl, '0'
    mov BYTE PTR [edi], dl
    inc edi
    cmp eax, 0
    jne CountDigits
    dec edi
    mov ecx, edi
    
ReverseLoop:
    cmp esi, ecx
    jge ReverseDone
    mov al, BYTE PTR [esi]
    mov bl, BYTE PTR [ecx]
    mov BYTE PTR [esi], bl
    mov BYTE PTR [ecx], al
    inc esi
    dec ecx
    jmp ReverseLoop
    
ReverseDone:
    inc edi
    
ConvertDone:
    pop esi
    pop edx
    pop ecx
    pop ebx
    ret
ConvertScoreToString ENDP

CheckAndUpdateLeaderboard PROC
    pushad
    call LoadLeaderboard
    mov ecx, MAX_LEADERBOARD_ENTRIES
    mov esi, 0
    mov edi, -1
    
FindPosition:
    mov ebx, esi
    shl ebx, 2
    mov eax, DWORD PTR [leaderboardScores + ebx]
    mov edx, score
    cmp edx, eax
    jg FoundPosition
    inc esi
    loop FindPosition
    jmp NoUpdate
    
FoundPosition:
    mov edi, esi
    call ClrScr
    mov dh, 10
    mov dl, 20
    call Gotoxy
    mov eax, 14
    call SetTextColor
    mov edx, OFFSET newHighScoreMsg
    call WriteString
    call Crlf
    call Crlf
    mov ecx, MAX_LEADERBOARD_ENTRIES - 1
    sub ecx, edi
    cmp ecx, 0
    jle InsertScore
    mov ecx, MAX_LEADERBOARD_ENTRIES - 1
    sub ecx, edi
    cmp ecx, 0
    jle InsertScore
    push edi
    mov esi, MAX_LEADERBOARD_ENTRIES - 2
    
ShiftLoop:
    cmp esi, edi
    jl ShiftDone
    mov eax, esi
    shl eax, 2
    mov ebx, DWORD PTR [leaderboardScores + eax]
    mov DWORD PTR [leaderboardScores + eax + 4], ebx
    push esi
    push edi
    mov eax, esi
    mov ebx, 32
    mul ebx
    lea esi, leaderboardNames
    add esi, eax
    mov eax, [esp]
    inc eax
    mov ebx, 32
    mul ebx
    lea edi, leaderboardNames
    add edi, eax
    mov ecx, 32
    rep movsb
    pop edi
    pop esi
    dec esi
    jmp ShiftLoop
    
ShiftDone:
    pop edi
    
InsertScore:
    mov eax, edi
    shl eax, 2
    lea ebx, leaderboardScores
    add ebx, eax
    mov eax, score
    mov DWORD PTR [ebx], eax
    mov eax, edi
    mov ebx, 32
    mul ebx
    lea edi, leaderboardNames
    add edi, eax
    mov esi, OFFSET playerName
    mov ecx, 32
    rep movsb
    call SaveLeaderboard
    mov dh, 15
    mov dl, 20
    call Gotoxy
    mov edx, OFFSET pressAnyKeyMsg
    call WriteString
    call ReadChar
    
NoUpdate:
    popad
    ret
CheckAndUpdateLeaderboard ENDP

ShowLeaderboard PROC
    pushad
    call LoadLeaderboard
    call ClrScr
    mov dh, 2
    mov dl, 28
    call Gotoxy
    mov eax, 14
    call SetTextColor
    mov edx, OFFSET leaderboardTitle
    call WriteString
    call Crlf
    call Crlf
    mov eax, DWORD PTR [leaderboardScores]
    cmp eax, 0
    jne DisplayScores
    mov dh, 5
    mov dl, 25
    call Gotoxy
    mov eax, 11
    call SetTextColor
    mov edx, OFFSET noScoresMsg
    call WriteString
    jmp WaitForKey
    
DisplayScores:
    mov esi, 0
    mov dh, 5
    
DisplayLoop:
    cmp esi, MAX_LEADERBOARD_ENTRIES
    jge WaitForKey
    mov ebx, esi
    shl ebx, 2
    mov eax, DWORD PTR [leaderboardScores + ebx]
    cmp eax, 0
    je WaitForKey
    mov dl, 25
    call Gotoxy
    mov eax, 15
    call SetTextColor
    mov eax, esi
    inc eax
    call WriteDec
    mov al, '.'
    call WriteChar
    mov al, ' '
    call WriteChar
    mov eax, 11
    call SetTextColor
    mov eax, esi
    mov ebx, 32
    mul ebx
    add eax, OFFSET leaderboardNames
    mov edx, eax
    call WriteString
    push edx
    push esi
    mov ecx, 0
    
CountNameLen:
    mov al, BYTE PTR [edx + ecx]
    cmp al, 0
    je NameLenDone
    inc ecx
    cmp ecx, 31
    jl CountNameLen
    
NameLenDone:
    mov eax, ecx
    add eax, 28
    mov ebx, esi
    inc ebx
    cmp ebx, 10
    jl SingleDigitRank
    inc eax
    
SingleDigitRank:
    mov ebx, 55
    sub ebx, eax
    mov eax, 7
    call SetTextColor
    
PaddingLoop:
    cmp ebx, 0
    jle PaddingDone
    mov al, ' '
    call WriteChar
    dec ebx
    jmp PaddingLoop
    
PaddingDone:
    pop esi
    pop edx
    mov eax, 7
    call SetTextColor
    mov al, '-'
    call WriteChar
    mov al, ' '
    call WriteChar
    mov eax, 14
    call SetTextColor
    mov ebx, esi
    shl ebx, 2
    mov eax, DWORD PTR [leaderboardScores + ebx]
    call WriteDec
    add dh, 2
    inc esi
    jmp DisplayLoop
    
WaitForKey:
    mov dh, 20
    mov dl, 25
    call Gotoxy
    mov eax, 7
    call SetTextColor
    mov edx, OFFSET pressAnyKeyMsg
    call WriteString
    call ReadChar
    popad
    ret
ShowLeaderboard ENDP

; ================================= SOUND EFFECTS =================================
PlayPickupSound PROC
    push eax
    push ebx
    mov ebx, 3
    
PickupLoop:
    mov al, 7
    call WriteChar
    mov eax, 20
    call Delay
    dec ebx
    jnz PickupLoop
    pop ebx
    pop eax
    ret
PlayPickupSound ENDP

PlayDropSound PROC
    push eax
    push ebx
    mov ebx, 4
    
DropLoop:
    mov al, 7
    call WriteChar
    mov eax, 50
    sub eax, ebx
    imul eax, 10
    call Delay
    dec ebx
    jnz DropLoop
    pop ebx
    pop eax
    ret
PlayDropSound ENDP

PlayHitSound PROC
    push eax
    mov al, 'X'
    call WriteChar
    mov eax, 8
    call WriteChar
    mov al, 7
    call WriteChar
    mov eax, 100
    call Delay
    pop eax
    ret
PlayHitSound ENDP

PlayObstacleHitSound PROC
    push eax
    push ebx
    mov ebx, 2
    
ObstacleLoop:
    mov al, '!'
    call WriteChar
    mov eax, 8
    call WriteChar
    mov al, 7
    call WriteChar
    mov eax, 60
    call Delay
    dec ebx
    jnz ObstacleLoop
    pop ebx
    pop eax
    ret
PlayObstacleHitSound ENDP

PlayNPCCarHitSound PROC
    push eax
    push ebx
    mov ebx, 3
    
NPCLoop:
    mov al, '*'
    call WriteChar
    mov eax, 5
    call Delay
    mov al, 8
    call WriteChar
    mov al, 7
    call WriteChar
    mov eax, 40
    call Delay
    dec ebx
    jnz NPCLoop
    pop ebx
    pop eax
    ret
PlayNPCCarHitSound ENDP

PlayLevelUpSound PROC
    push eax
    push ebx
    push ecx
    mov ecx, 5
    
LevelUpLoop:
    mov ebx, ecx
    
InnerLoop:
    mov al, 7
    call WriteChar
    mov eax, 15
    call Delay
    dec ebx
    jnz InnerLoop
    mov eax, 50
    imul eax, ecx
    call Delay
    loop LevelUpLoop
    mov al, 7
    call WriteChar
    mov eax, 30
    call Delay
    mov al, 7
    call WriteChar
    mov eax, 15
    call Delay
    mov al, 7
    call WriteChar
    mov eax, 200
    call Delay
    pop ecx
    pop ebx
    pop eax
    ret
PlayLevelUpSound ENDP

END main