"Package Turtleyard-Core"
!

Error subclass: #TYSyntaxError
    instanceVariableNames: ''
    classVariableNames: ''
    package: 'Turtleyard-Core'
!
Object subclass: #TYTurtleSegment
    instanceVariableNames: 'startPoint endPoint color width style'
    classVariableNames: ''
    package: 'Turtleyard-Core'
!
Object subclass: #TYTurtleState
    instanceVariableNames: 'position heading penIsDown'
    classVariableNames: ''
    package: 'Turtleyard-Core'
!
Object subclass: #TYTurtle
    instanceVariableNames: 'position heading penIsDown penColor penWidth penStyle segments visitedPoints changeHandlers'
    classVariableNames: ''
    package: 'Turtleyard-Core'
!
Object subclass: #TYScriptLexer
    instanceVariableNames: ''
    classVariableNames: ''
    package: 'Turtleyard-Core'
!
Object subclass: #TYScriptNode
    instanceVariableNames: ''
    classVariableNames: ''
    package: 'Turtleyard-Core'
!
TYScriptNode subclass: #TYScriptSequence
    instanceVariableNames: 'nodes'
    classVariableNames: ''
    package: 'Turtleyard-Core'
!
TYScriptNode subclass: #TYScriptCommand
    instanceVariableNames: 'selector argument'
    classVariableNames: ''
    package: 'Turtleyard-Core'
!
TYScriptNode subclass: #TYScriptRepeat
    instanceVariableNames: 'count body'
    classVariableNames: ''
    package: 'Turtleyard-Core'
!
TYScriptNode subclass: #TYScriptProcedure
    instanceVariableNames: 'name body'
    classVariableNames: ''
    package: 'Turtleyard-Core'
!
TYScriptNode subclass: #TYScriptCall
    instanceVariableNames: 'name'
    classVariableNames: ''
    package: 'Turtleyard-Core'
!
Object subclass: #TYScriptExecution
    instanceVariableNames: 'turtle procedures callStack afterStep'
    classVariableNames: ''
    package: 'Turtleyard-Core'
!
Object subclass: #TYScriptProgram
    instanceVariableNames: 'body procedures'
    classVariableNames: ''
    package: 'Turtleyard-Core'
!
Object subclass: #TYScriptParser
    instanceVariableNames: 'tokens cursor'
    classVariableNames: ''
    package: 'Turtleyard-Core'
!
Object subclass: #TYLSystem
    instanceVariableNames: 'axiom rules iterations angle step'
    classVariableNames: ''
    package: 'Turtleyard-Core'
!
Object subclass: #TYTurtleRenderer
    instanceVariableNames: 'turtle targetRectangle margin scale drawingBounds'
    classVariableNames: ''
    package: 'Turtleyard-Core'
!
Object subclass: #TYColorPalette
    instanceVariableNames: ''
    classVariableNames: 'NamedColors'
    package: 'Turtleyard-Core'
!
Morph subclass: #TYTurtleMorph
    instanceVariableNames: 'turtle'
    classVariableNames: ''
    package: 'Turtleyard-Core'
!
Object subclass: #TYImageExporter
    instanceVariableNames: ''
    classVariableNames: ''
    package: 'Turtleyard-Core'
!
!TYTurtleSegment class methodsFor: 'instance creation' stamp: 'Turtleyard 2026-08-02'!
from: aStartPoint to: anEndPoint
    ^ self from: aStartPoint to: anEndPoint color: Color black width: 2 style: #solid
!

from: aStartPoint to: anEndPoint color: aColor width: aWidth style: aStyle
    ^ self new initializeFrom: aStartPoint to: anEndPoint color: aColor width: aWidth style: aStyle! !

!TYTurtleSegment methodsFor: 'initialization' stamp: 'Turtleyard 2026-08-02'!
initializeFrom: aStartPoint to: anEndPoint color: aColor width: aWidth style: aStyle
    startPoint := aStartPoint.
    endPoint := anEndPoint.
    color := aColor.
    width := aWidth.
    style := aStyle.
    ^ self! !

!TYTurtleSegment methodsFor: 'accessing' stamp: 'Turtleyard 2026-08-02'!
start
    ^ startPoint
!

end
    ^ endPoint
!

color
    ^ color
!

width
    ^ width
!

style
    ^ style
!

length
    ^ startPoint distanceTo: endPoint! !

!TYTurtleState class methodsFor: 'instance creation' stamp: 'Turtleyard 2026-08-02'!
position: aPoint heading: anAngle penIsDown: aBoolean
    ^ self new initializePosition: aPoint heading: anAngle penIsDown: aBoolean! !

!TYTurtleState methodsFor: 'initialization' stamp: 'Turtleyard 2026-08-02'!
initializePosition: aPoint heading: anAngle penIsDown: aBoolean
    position := aPoint.
    heading := anAngle.
    penIsDown := aBoolean.
    ^ self! !

!TYTurtleState methodsFor: 'accessing' stamp: 'Turtleyard 2026-08-02'!
position
    ^ position
!

heading
    ^ heading
!

isPenDown
    ^ penIsDown! !

!TYTurtle methodsFor: 'initialization' stamp: 'Turtleyard 2026-08-02'!
initialize
    super initialize.
    position := 0 @ 0.
    heading := 0.0.
    penIsDown := true.
    penColor := Color black.
    penWidth := 2.
    penStyle := #solid.
    segments := OrderedCollection new.
    visitedPoints := OrderedCollection with: position.
    changeHandlers := OrderedCollection new.
    ^ self
!

reset
    position := 0 @ 0.
    heading := 0.0.
    penIsDown := true.
    penColor := Color black.
    penWidth := 2.
    penStyle := #solid.
    segments removeAll.
    visitedPoints removeAll; add: position.
    self announceChange.
    ^ self! !

!TYTurtle methodsFor: 'movement' stamp: 'Turtleyard 2026-08-02'!
forward: aDistance
    | start radians destination |
    start := position.
    radians := (heading * Float pi) / 180.0.
    destination := (position x + (aDistance * radians cos)) @
        (position y + (aDistance * radians sin)).
    position := destination.
    visitedPoints add: destination.
    penIsDown ifTrue: [
        segments add: (TYTurtleSegment
            from: start
            to: destination
            color: penColor
            width: penWidth
            style: penStyle)].
    self announceChange.
    ^ destination
!

move: aDistance
    ^ self forward: aDistance
!

back: aDistance
    ^ self forward: aDistance negated
!

turnLeft: degrees
    heading := self normalizedHeading: heading + degrees.
    self announceChange.
    ^ heading
!

turnRight: degrees
    ^ self turnLeft: degrees negated
! !

!TYTurtle methodsFor: 'pen' stamp: 'Turtleyard 2026-08-02'!
penUp
    penIsDown := false.
    self announceChange.
    ^ self
!

penDown
    penIsDown := true.
    self announceChange.
    ^ self
!

isPenDown
    ^ penIsDown
!

penColor
    ^ penColor
!

penColor: aColor
    penColor := aColor.
    ^ self
!

penWidth
    ^ penWidth
!

penWidth: aWidth
    aWidth < 0 ifTrue: [TYSyntaxError signal: 'Pen width cannot be negative'].
    penWidth := aWidth.
    ^ self
!

penStyle
    ^ penStyle
!

penStyle: aStyle
    penStyle := aStyle.
    ^ self
! !

!TYTurtle methodsFor: 'state' stamp: 'Turtleyard 2026-08-02'!
state
    ^ TYTurtleState position: position heading: heading penIsDown: penIsDown
!

restoreState: aState
    position := aState position.
    heading := aState heading.
    penIsDown := aState isPenDown.
    visitedPoints add: position.
    self announceChange.
    ^ self
!

normalizedHeading: degrees
    | normalized |
    normalized := degrees \\ 360.
    normalized < 0 ifTrue: [normalized := normalized + 360].
    ^ normalized asFloat
! !

!TYTurtle methodsFor: 'accessing' stamp: 'Turtleyard 2026-08-02'!
position
    ^ position
!

heading
    ^ heading
!

segments
    ^ segments copy
!

bounds
    | minX maxX minY maxY |
    minX := visitedPoints first x.
    maxX := minX.
    minY := visitedPoints first y.
    maxY := minY.
    visitedPoints do: [:point |
        minX := minX min: point x.
        maxX := maxX max: point x.
        minY := minY min: point y.
        maxY := maxY max: point y].
    ^ (minX @ minY) corner: (maxX @ maxY)
! !

!TYTurtle methodsFor: 'announcements' stamp: 'Turtleyard 2026-08-02'!
whenChangedDo: aBlock
    changeHandlers add: aBlock.
    ^ aBlock
!

announceChange
    changeHandlers do: [:block | block value: self]
! !

!TYScriptLexer class methodsFor: 'scanning' stamp: 'Turtleyard 2026-08-02'!
tokensFor: source
    | stream tokens character |
    stream := source readStream.
    tokens := OrderedCollection new.
    [stream atEnd] whileFalse: [
        character := stream peek.
        character isSeparator
            ifTrue: [stream next]
            ifFalse: [
                character = $#
                    ifTrue: [
                        [stream atEnd not and: [stream peek ~= Character lf]] whileTrue: [stream next].
                        stream atEnd ifFalse: [stream next]]
                    ifFalse: [
                        (character = $[ or: [character = $]])
                            ifTrue: [tokens add: stream next asString]
                            ifFalse: [tokens add: (self nextWordFrom: stream)]]]].
    ^ tokens
!

nextWordFrom: stream
    | word |
    word := String new writeStream.
    [stream atEnd not and: [
        stream peek isSeparator not and: [
            stream peek ~= $[ and: [stream peek ~= $] and: [stream peek ~= $#]]]]]
        whileTrue: [word nextPut: stream next].
    ^ word contents
! !

!TYScriptNode methodsFor: 'executing' stamp: 'Turtleyard 2026-08-02'!
runUsing: anExecution
    self subclassResponsibility
! !

!TYScriptSequence class methodsFor: 'instance creation' stamp: 'Turtleyard 2026-08-02'!
nodes: aCollection
    ^ self new initializeNodes: aCollection! !

!TYScriptSequence methodsFor: 'initialization' stamp: 'Turtleyard 2026-08-02'!
initializeNodes: aCollection
    nodes := aCollection copy.
    ^ self
! !

!TYScriptSequence methodsFor: 'accessing' stamp: 'Turtleyard 2026-08-02'!
nodes
    ^ nodes copy
! !

!TYScriptSequence methodsFor: 'executing' stamp: 'Turtleyard 2026-08-02'!
runUsing: anExecution
    nodes do: [:node | node runUsing: anExecution]
! !

!TYScriptCommand class methodsFor: 'instance creation' stamp: 'Turtleyard 2026-08-02'!
selector: aSelector argument: anArgument
    ^ self new initializeSelector: aSelector argument: anArgument! !

!TYScriptCommand methodsFor: 'initialization' stamp: 'Turtleyard 2026-08-02'!
initializeSelector: aSelector argument: anArgument
    selector := aSelector.
    argument := anArgument.
    ^ self
! !

!TYScriptCommand methodsFor: 'executing' stamp: 'Turtleyard 2026-08-02'!
runUsing: anExecution
    argument
        ifNil: [anExecution turtle perform: selector]
        ifNotNil: [anExecution turtle perform: selector with: argument].
    anExecution announceStep
! !

!TYScriptRepeat class methodsFor: 'instance creation' stamp: 'Turtleyard 2026-08-02'!
count: anInteger body: aSequence
    ^ self new initializeCount: anInteger body: aSequence! !

!TYScriptRepeat methodsFor: 'initialization' stamp: 'Turtleyard 2026-08-02'!
initializeCount: anInteger body: aSequence
    count := anInteger.
    body := aSequence.
    ^ self
! !

!TYScriptRepeat methodsFor: 'executing' stamp: 'Turtleyard 2026-08-02'!
runUsing: anExecution
    count timesRepeat: [body runUsing: anExecution]
! !

!TYScriptProcedure class methodsFor: 'instance creation' stamp: 'Turtleyard 2026-08-02'!
name: aName body: aSequence
    ^ self new initializeName: aName body: aSequence! !

!TYScriptProcedure methodsFor: 'initialization' stamp: 'Turtleyard 2026-08-02'!
initializeName: aName body: aSequence
    name := aName.
    body := aSequence.
    ^ self
! !

!TYScriptProcedure methodsFor: 'accessing' stamp: 'Turtleyard 2026-08-02'!
name
    ^ name
!

body
    ^ body
! !

!TYScriptCall class methodsFor: 'instance creation' stamp: 'Turtleyard 2026-08-02'!
name: aName
    ^ self new initializeName: aName! !

!TYScriptCall methodsFor: 'initialization' stamp: 'Turtleyard 2026-08-02'!
initializeName: aName
    name := aName.
    ^ self
! !

!TYScriptCall methodsFor: 'executing' stamp: 'Turtleyard 2026-08-02'!
runUsing: anExecution
    anExecution call: name.
! !

!TYScriptExecution class methodsFor: 'instance creation' stamp: 'Turtleyard 2026-08-02'!
turtle: aTurtle procedures: aDictionary afterEach: aBlock
    ^ self new initializeTurtle: aTurtle procedures: aDictionary afterEach: aBlock! !

!TYScriptExecution methodsFor: 'initialization' stamp: 'Turtleyard 2026-08-02'!
initializeTurtle: aTurtle procedures: aDictionary afterEach: aBlock
    turtle := aTurtle.
    procedures := aDictionary.
    callStack := OrderedCollection new.
    afterStep := aBlock.
    ^ self
! !

!TYScriptExecution methodsFor: 'accessing' stamp: 'Turtleyard 2026-08-02'!
turtle
    ^ turtle
! !

!TYScriptExecution methodsFor: 'executing' stamp: 'Turtleyard 2026-08-02'!
announceStep
    afterStep ifNotNil: [afterStep value: turtle]
!

call: aName
    | procedure |
    procedure := procedures at: aName ifAbsent: [TYSyntaxError signal: 'Unknown procedure: ', aName].
    (callStack includes: aName) ifTrue: [TYSyntaxError signal: 'Recursive procedure: ', aName].
    callStack add: aName.
    [procedure body runUsing: self] ensure: [callStack removeLast].
! !

!TYScriptProgram class methodsFor: 'instance creation' stamp: 'Turtleyard 2026-08-02'!
body: aSequence procedures: aDictionary
    ^ self new initializeBody: aSequence procedures: aDictionary
!

parse: source
    ^ TYScriptParser parse: source
!

fromFile: aFile
    ^ self parse: aFile asFileReference contents
! !

!TYScriptProgram methodsFor: 'initialization' stamp: 'Turtleyard 2026-08-02'!
initializeBody: aSequence procedures: aDictionary
    body := aSequence.
    procedures := aDictionary.
    ^ self
! !

!TYScriptProgram methodsFor: 'executing' stamp: 'Turtleyard 2026-08-02'!
runOn: aTurtle
    ^ self runOn: aTurtle afterEach: nil
!

runOn: aTurtle afterEach: aBlock
    | execution |
    execution := TYScriptExecution turtle: aTurtle procedures: procedures afterEach: aBlock.
    body runUsing: execution.
    ^ aTurtle
!

runLiveOn: aTurtle
    | morph |
    morph := TYTurtleMorph openOn: aTurtle.
    self runOn: aTurtle afterEach: [:ignored | Processor yield].
    ^ morph
! !

!TYScriptParser class methodsFor: 'instance creation' stamp: 'Turtleyard 2026-08-02'!
parse: source
    ^ self new parseSource: source
! !

!TYScriptParser methodsFor: 'parsing' stamp: 'Turtleyard 2026-08-02'!
parseSource: source
    | body parsedProcedures procedure |
    tokens := TYScriptLexer tokensFor: source.
    cursor := 1.
    body := OrderedCollection new.
    parsedProcedures := Dictionary new.
    [self atEnd] whileFalse: [
        self current = 'to'
            ifTrue: [
                procedure := self parseProcedure.
                (parsedProcedures includesKey: procedure name)
                    ifTrue: [TYSyntaxError signal: 'Duplicate procedure: ', procedure name].
                parsedProcedures at: procedure name put: procedure]
            ifFalse: [body add: self parseInstruction]].
    ^ TYScriptProgram body: (TYScriptSequence nodes: body) procedures: parsedProcedures
!

parseProcedure
    | name procedureBody |
    self expect: 'to'.
    self atEnd ifTrue: [TYSyntaxError signal: 'A procedure needs a name'].
    name := self take asLowercase.
    procedureBody := self parseSequence.
    ^ TYScriptProcedure name: name body: procedureBody
!

parseSequence
    | body |
    self expect: '['.
    body := OrderedCollection new.
    [self atEnd not and: [self current ~= ']']] whileTrue: [body add: self parseInstruction].
    self atEnd ifTrue: [TYSyntaxError signal: 'Missing closing bracket'].
    self expect: ']'.
    ^ TYScriptSequence nodes: body
!

parseInstruction
    | token next count |
    self atEnd ifTrue: [TYSyntaxError signal: 'Expected a command'].
    token := self take asLowercase.
    token = 'forward' ifTrue: [^ TYScriptCommand selector: #forward: argument: self number].
    token = 'move' ifTrue: [^ TYScriptCommand selector: #move: argument: self number].
    token = 'back' ifTrue: [^ TYScriptCommand selector: #back: argument: self number].
    token = 'left' ifTrue: [^ TYScriptCommand selector: #turnLeft: argument: self number].
    token = 'right' ifTrue: [^ TYScriptCommand selector: #turnRight: argument: self number].
    token = 'turnleft' ifTrue: [^ TYScriptCommand selector: #turnLeft: argument: self number].
    token = 'turnright' ifTrue: [^ TYScriptCommand selector: #turnRight: argument: self number].
    token = 'repeat' ifTrue: [
        count := self number asInteger.
        count < 0 ifTrue: [TYSyntaxError signal: 'Repeat count cannot be negative'].
        ^ TYScriptRepeat count: count body: self parseSequence].
    token = 'penup' ifTrue: [^ TYScriptCommand selector: #penUp argument: nil].
    token = 'pendown' ifTrue: [^ TYScriptCommand selector: #penDown argument: nil].
    token = 'up' ifTrue: [^ TYScriptCommand selector: #penUp argument: nil].
    token = 'down' ifTrue: [^ TYScriptCommand selector: #penDown argument: nil].
    token = 'pen' ifTrue: [
        self atEnd ifTrue: [TYSyntaxError signal: 'Pen needs up or down'].
        next := self take asLowercase.
        next = 'up' ifTrue: [^ TYScriptCommand selector: #penUp argument: nil].
        next = 'down' ifTrue: [^ TYScriptCommand selector: #penDown argument: nil].
        TYSyntaxError signal: 'Pen expects up or down'].
    token = 'color' ifTrue: [^ TYScriptCommand selector: #penColor: argument: self colorName].
    token = 'width' ifTrue: [^ TYScriptCommand selector: #penWidth: argument: self nonNegativeNumber].
    token = 'style' ifTrue: [^ TYScriptCommand selector: #penStyle: argument: self lineStyle].
    token = 'to' ifTrue: [TYSyntaxError signal: 'A procedure cannot be defined inside a block'].
    token = '[' ifTrue: [TYSyntaxError signal: 'Unexpected opening bracket'].
    token = ']' ifTrue: [TYSyntaxError signal: 'Unexpected closing bracket'].
    ^ TYScriptCall name: token
!

colorName
    | name color |
    self atEnd ifTrue: [TYSyntaxError signal: 'Color needs a name'].
    name := self take asLowercase.
    color := TYColorPalette colorNamed: name.
    color ifNil: [TYSyntaxError signal: 'Unknown color: ', name].
    ^ color
!

nonNegativeNumber
    | number |
    number := self number.
    number < 0 ifTrue: [TYSyntaxError signal: 'Width cannot be negative'].
    ^ number
!

lineStyle
    | name |
    self atEnd ifTrue: [TYSyntaxError signal: 'Style needs a name'].
    name := self take asLowercase.
    name = 'solid' ifTrue: [^ #solid].
    name = 'dashed' ifTrue: [^ #dashed].
    TYSyntaxError signal: 'Unknown style: ', name
!

number
    | token |
    self atEnd ifTrue: [TYSyntaxError signal: 'A command needs a number'].
    token := self take.
    ^ [token asNumber] on: Error do: [:error | TYSyntaxError signal: 'Expected a number, got: ', token]
!

atEnd
    ^ cursor > tokens size
!

current
    ^ self atEnd ifTrue: [nil] ifFalse: [tokens at: cursor]
!

take
    | token |
    token := self current.
    cursor := cursor + 1.
    ^ token
!

expect: token
    self current = token ifFalse: [TYSyntaxError signal: 'Expected: ', token].
    self take.
! !

!TYColorPalette class methodsFor: 'accessing' stamp: 'Turtleyard 2026-08-02'!
colorNamed: aName
    ^ self namedColors at: aName asLowercase ifAbsent: [nil]
!

names
    ^ self namedColors keys sorted
!

namedColors
    NamedColors ifNil: [self initializeNamedColors].
    ^ NamedColors
!

initializeNamedColors
    NamedColors := Dictionary new.
    NamedColors
        at: 'black' put: Color black;
        at: 'white' put: Color white;
        at: 'gray' put: Color gray;
        at: 'grey' put: Color gray;
        at: 'red' put: Color red;
        at: 'orange' put: Color orange;
        at: 'yellow' put: Color yellow;
        at: 'green' put: Color green;
        at: 'blue' put: Color blue;
        at: 'purple' put: Color purple;
        at: 'pink' put: Color pink;
        at: 'brown' put: Color brown;
        at: 'cyan' put: Color cyan;
        at: 'magenta' put: Color magenta.
    ^ NamedColors
! !

!TYLSystem class methodsFor: 'instance creation' stamp: 'Turtleyard 2026-08-02'!
axiom: anAxiom iterations: anInteger angle: anAngle step: aStep rules: aDictionary
    ^ self new initializeAxiom: anAxiom iterations: anInteger angle: anAngle step: aStep rules: aDictionary
!

fromFile: aFile
    ^ self fromText: aFile asFileReference contents
!

fromText: text
    | axiom iterations angle step rules lineHandled parts |
    axiom := nil.
    iterations := 0.
    angle := 90.
    step := 10.
    rules := Dictionary new.
    text lines do: [:line |
        | trimmed |
        trimmed := line trimBoth.
        (trimmed isEmpty or: [trimmed beginsWith: '#']) ifFalse: [
            lineHandled := false.
            parts := trimmed findTokens: ':'.
            (trimmed beginsWith: 'axiom:') ifTrue: [
                axiom := (parts at: 2) trimBoth.
                lineHandled := true].
            (trimmed beginsWith: 'iterations:') ifTrue: [
                iterations := (parts at: 2) trimBoth asInteger.
                lineHandled := true].
            (trimmed beginsWith: 'angle:') ifTrue: [
                angle := (parts at: 2) trimBoth asNumber.
                lineHandled := true].
            (trimmed beginsWith: 'step:') ifTrue: [
                step := (parts at: 2) trimBoth asNumber.
                lineHandled := true].
            (trimmed beginsWith: 'rule ') ifTrue: [
                parts := trimmed findTokens: ' '.
                rules at: (parts at: 2) first put: (parts at: 4).
                lineHandled := true].
            lineHandled ifFalse: [
                TYSyntaxError signal: 'Unknown L-system line: ', trimmed]]].
    axiom ifNil: [TYSyntaxError signal: 'An L-system needs an axiom'].
    ^ self axiom: axiom iterations: iterations angle: angle step: step rules: rules
!

koch
    | rules |
    rules := Dictionary new.
    rules at: $F put: 'F+F--F+F'.
    ^ self axiom: 'F--F--F' iterations: 2 angle: 60 step: 4 rules: rules
! !

!TYLSystem methodsFor: 'initialization' stamp: 'Turtleyard 2026-08-02'!
initializeAxiom: anAxiom iterations: anInteger angle: anAngle step: aStep rules: aDictionary
    axiom := anAxiom asString.
    iterations := anInteger.
    angle := anAngle.
    step := aStep.
    rules := Dictionary new.
    aDictionary keysAndValuesDo: [:key :value | rules at: (key isCharacter ifTrue: [key] ifFalse: [key first]) put: value asString].
    ^ self
! !

!TYLSystem methodsFor: 'accessing' stamp: 'Turtleyard 2026-08-02'!
axiom
    ^ axiom
!

iterations
    ^ iterations
!

expanded
    | current |
    current := axiom.
    iterations timesRepeat: [current := self expandOnce: current].
    ^ current
!

expandOnce: aString
    | output |
    output := String new writeStream.
    aString do: [:symbol | output nextPutAll: (rules at: symbol ifAbsent: [symbol asString])].
    ^ output contents
! !

!TYLSystem methodsFor: 'drawing' stamp: 'Turtleyard 2026-08-02'!
drawOn: aTurtle
    | stack |
    aTurtle reset.
    stack := OrderedCollection new.
    self expanded do: [:symbol |
        symbol = $F ifTrue: [aTurtle forward: step].
        symbol = $G ifTrue: [aTurtle forward: step].
        symbol = $+ ifTrue: [aTurtle turnLeft: angle].
        symbol = $- ifTrue: [aTurtle turnRight: angle].
        symbol = $[ ifTrue: [stack add: aTurtle state].
        symbol = $] ifTrue: [
            stack isEmpty ifTrue: [TYSyntaxError signal: 'L-system branch closes before it opens'].
            aTurtle restoreState: stack removeLast]].
    stack isEmpty ifFalse: [TYSyntaxError signal: 'L-system branch does not close'].
    ^ aTurtle
! !

!TYTurtleRenderer class methodsFor: 'instance creation' stamp: 'Turtleyard 2026-08-02'!
turtle: aTurtle in: aRectangle
    ^ self new initializeTurtle: aTurtle in: aRectangle
! !

!TYTurtleRenderer methodsFor: 'initialization' stamp: 'Turtleyard 2026-08-02'!
initializeTurtle: aTurtle in: aRectangle
    turtle := aTurtle.
    targetRectangle := aRectangle.
    margin := 20.
    drawingBounds := turtle bounds.
    scale := self calculateScale.
    ^ self
!

calculateScale
    | drawableWidth drawableHeight width height |
    drawableWidth := targetRectangle width - (margin * 2).
    drawableHeight := targetRectangle height - (margin * 2).
    width := drawingBounds width max: 1.0.
    height := drawingBounds height max: 1.0.
    ^ ((drawableWidth / width) min: (drawableHeight / height)) asFloat
! !

!TYTurtleRenderer methodsFor: 'drawing' stamp: 'Turtleyard 2026-08-02'!
renderOn: aCanvas
    turtle segments do: [:segment | self renderSegment: segment on: aCanvas]
!

renderSegment: aSegment on: aCanvas
    | start end |
    start := self map: aSegment start.
    end := self map: aSegment end.
    aSegment style = #dashed
        ifTrue: [
            self drawDashedLineFrom: start to: end on: aCanvas color: aSegment color width: aSegment width]
        ifFalse: [
            aCanvas line: start to: end width: aSegment width color: aSegment color]
!

drawDashedLineFrom: start to: end on: aCanvas color: aColor width: aWidth
    | length unit dashOn dashOff offset a b |
    length := start distanceTo: end.
    length isZero ifTrue: [^ self].
    unit := (end - start) / length.
    dashOn := 6.0.
    dashOff := 4.0.
    offset := 0.0.
    [offset < length] whileTrue: [
        a := start + (unit * offset).
        b := start + (unit * (length min: offset + dashOn)).
        aCanvas line: a to: b width: aWidth color: aColor.
        offset := offset + dashOn + dashOff].
!

map: aPoint
    | delta scaled targetCenter |
    delta := aPoint - drawingBounds center.
    scaled := delta * scale.
    targetCenter := targetRectangle center.
    ^ targetCenter + (scaled x @ scaled y negated)
! !

!TYTurtleMorph class methodsFor: 'instance creation' stamp: 'Turtleyard 2026-08-02'!
openOn: aTurtle
    | morph |
    morph := self new turtle: aTurtle.
    morph extent: 640 @ 480.
    ^ morph openInWindowLabeled: 'Turtleyard'
! !

!TYTurtleMorph methodsFor: 'initialization' stamp: 'Turtleyard 2026-08-02'!
initialize
    super initialize.
    self color: Color white
!

turtle: aTurtle
    turtle := aTurtle.
    turtle whenChangedDo: [:ignored | self changed].
    self changed.
    ^ self
! !

!TYTurtleMorph methodsFor: 'drawing' stamp: 'Turtleyard 2026-08-02'!
drawOn: aCanvas
    aCanvas fillRectangle: self bounds color: Color white.
    (TYTurtleRenderer turtle: turtle in: self bounds) renderOn: aCanvas
! !

!TYImageExporter class methodsFor: 'exporting' stamp: 'Turtleyard 2026-08-02'!
exportTurtle: aTurtle to: aFile
    ^ self exportTurtle: aTurtle to: aFile extent: 640 @ 480
!

exportTurtle: aTurtle to: aFile extent: anExtent
    | fileReference form canvas writer |
    fileReference := aFile asFileReference.
    fileReference parent ensureCreateDirectory.
    form := Form extent: anExtent depth: 32.
    canvas := FormCanvas on: form.
    canvas fillRectangle: form boundingBox color: Color white.
    (TYTurtleRenderer turtle: aTurtle in: form boundingBox) renderOn: canvas.
    Smalltalk at: #PNGReadWriter ifAbsent: [self error: 'PNGReadWriter is not available in this image'].
    writer := Smalltalk at: #PNGReadWriter.
    writer putForm: form onFileNamed: fileReference fullName.
    ^ fileReference
!

isValidPng: aFileReference
    | file bytes signature |
    file := aFileReference asFileReference.
    file exists ifFalse: [^ false].
    bytes := file binaryReadStream upToEnd.
    signature := #[137 80 78 71 13 10 26 10].
    ^ bytes beginsWith: signature
! !

