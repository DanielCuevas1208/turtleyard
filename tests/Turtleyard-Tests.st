"Package Turtleyard-Tests"
!
TestCase subclass: #TYTurtleTest
    instanceVariableNames: 'turtle'
    classVariableNames: ''
    package: 'Turtleyard-Tests'
!
!TYTurtleTest methodsFor: 'running' stamp: 'Turtleyard 2026-08-02'!
setUp
    super setUp.
    turtle := TYTurtle new
! !

!TYTurtleTest methodsFor: 'tests' stamp: 'Turtleyard 2026-08-02'!
testForwardDrawsEast
    | segment |
    turtle forward: 10.
    self assert: (turtle position x closeTo: 10.0).
    self assert: (turtle position y closeTo: 0.0).
    self assert: turtle segments size equals: 1.
    segment := turtle segments first.
    self assert: segment start equals: 0 @ 0.
    self assert: (segment end x closeTo: 10.0)
!

testTurningChangesHeading
    turtle turnLeft: 90.
    turtle forward: 10.
    self assert: (turtle heading closeTo: 90.0).
    self assert: (turtle position x closeTo: 0.0).
    self assert: (turtle position y closeTo: 10.0)
!

testPenUpSkipsSegment
    turtle forward: 10.
    turtle penUp.
    turtle forward: 5.
    turtle penDown.
    turtle forward: 5.
    self assert: turtle segments size equals: 2.
    self assert: (turtle position x closeTo: 20.0)
!

testResetReturnsToOrigin
    turtle turnRight: 45.
    turtle forward: 20.
    turtle reset.
    self assert: turtle position equals: 0 @ 0.
    self assert: (turtle heading closeTo: 0.0).
    self assert: turtle isPenDown.
    self assert: turtle segments isEmpty
!

testBackReversesDirection
    turtle back: 10.
    self assert: (turtle position x closeTo: -10.0).
    self assert: (turtle position y closeTo: 0.0).
    self assert: turtle segments size equals: 1
!

testMoveAliasesForward
    turtle move: 10.
    self assert: (turtle position x closeTo: 10.0).
    self assert: turtle segments size equals: 1
!

testTurnLeftWrapsPastFullTurn
    turtle turnLeft: 370.
    self assert: (turtle heading closeTo: 10.0)
!

testTurnRightWrapsBelowZero
    turtle turnRight: 90.
    self assert: (turtle heading closeTo: 270.0)
!

testBoundsTracksVisitedPoints
    turtle forward: 10.
    turtle turnLeft: 90.
    turtle forward: 5.
    self assert: turtle bounds equals: (0 @ 0 corner: 10 @ 5)
!

testStateCapturesPenState
    | state |
    turtle penUp.
    state := turtle state.
    self deny: state isPenDown.
    self assert: state position equals: 0 @ 0
!

testDefaultPenAppearance
    self assert: turtle penColor equals: Color black.
    self assert: turtle penWidth equals: 2.
    self assert: turtle penStyle equals: #solid
!

testSegmentRecordsPenAppearance
    turtle penColor: Color red.
    turtle penWidth: 5.
    turtle penStyle: #dashed.
    turtle forward: 10.
    self assert: turtle segments first color equals: Color red.
    self assert: turtle segments first width equals: 5.
    self assert: turtle segments first style equals: #dashed
!

testPenAppearanceDoesNotAffectOldSegments
    turtle forward: 10.
    turtle penColor: Color blue.
    turtle penWidth: 4.
    turtle forward: 10.
    self assert: turtle segments first color equals: Color black.
    self assert: turtle segments second color equals: Color blue.
    self assert: turtle segments second width equals: 4
!

testResetRestoresDefaultPenAppearance
    turtle penColor: Color red.
    turtle penWidth: 7.
    turtle penStyle: #dashed.
    turtle reset.
    self assert: turtle penColor equals: Color black.
    self assert: turtle penWidth equals: 2.
    self assert: turtle penStyle equals: #solid
!

testNegativePenWidthRaisesError
    self should: [turtle penWidth: -1] raise: TYSyntaxError
! !

TestCase subclass: #TYScriptProgramTest
    instanceVariableNames: 'turtle'
    classVariableNames: ''
    package: 'Turtleyard-Tests'
!
!TYScriptProgramTest methodsFor: 'running' stamp: 'Turtleyard 2026-08-02'!
setUp
    super setUp.
    turtle := TYTurtle new
! !

!TYScriptProgramTest methodsFor: 'tests' stamp: 'Turtleyard 2026-08-02'!
testRepeatDrawsFourSides
    | program |
    program := TYScriptProgram parse: 'repeat 4 [ forward 10 right 90 ]'.
    program runOn: turtle.
    self assert: turtle segments size equals: 4.
    self assert: (turtle position x closeTo: 0.0).
    self assert: (turtle position y closeTo: 0.0)
!

testProcedureCanBeCalled
    | program |
    program := TYScriptProgram parse: 'to step [ forward 7 ] step step'.
    program runOn: turtle.
    self assert: turtle segments size equals: 2.
    self assert: (turtle position x closeTo: 14.0)
!

testPenWordsAreParsed
    | program |
    program := TYScriptProgram parse: 'pen up forward 10 pen down forward 5'.
    program runOn: turtle.
    self assert: turtle segments size equals: 1.
    self assert: (turtle position x closeTo: 15.0)
!

testRecursiveProcedureRaisesError
    | program |
    program := TYScriptProgram parse: 'to loop [ loop ] loop'.
    self should: [program runOn: turtle] raise: TYSyntaxError
!

testBackCommandMovesBackward
    | program |
    program := TYScriptProgram parse: 'back 10'.
    program runOn: turtle.
    self assert: (turtle position x closeTo: -10.0).
    self assert: turtle segments size equals: 1
!

testCommentIsIgnored
    | program separator |
    separator := Character lf asString.
    program := TYScriptProgram parse: '# a comment', separator, 'forward 10'.
    program runOn: turtle.
    self assert: (turtle position x closeTo: 10.0)
!

testDuplicateProcedureRaisesError
    self should: [TYScriptProgram parse: 'to a [ forward 1 ] to a [ forward 1 ] a'] raise: TYSyntaxError
!

testMissingBracketRaisesError
    self should: [TYScriptProgram parse: 'repeat 4 [ forward 10'] raise: TYSyntaxError
!

testStrayBracketRaisesError
    self should: [TYScriptProgram parse: 'forward 10 [ left 90'] raise: TYSyntaxError
!

testUnknownWordRaisesError
    | program |
    program := TYScriptProgram parse: 'forward 10 wobble'.
    self should: [program runOn: turtle] raise: TYSyntaxError
!

testRepeatZeroDrawsNothing
    | program |
    program := TYScriptProgram parse: 'repeat 0 [ forward 10 ]'.
    program runOn: turtle.
    self assert: turtle segments isEmpty.
    self assert: turtle position equals: 0 @ 0
!

testTurnKeywordsAreParsed
    | program |
    program := TYScriptProgram parse: 'turnleft 90 forward 5 turnright 45'.
    program runOn: turtle.
    self assert: (turtle position x closeTo: 0.0).
    self assert: (turtle position y closeTo: 5.0).
    self assert: (turtle heading closeTo: 45.0)
!

testColorCommandSetsPenColor
    | program |
    program := TYScriptProgram parse: 'color red forward 10'.
    program runOn: turtle.
    self assert: turtle penColor equals: Color red.
    self assert: turtle segments first color equals: Color red
!

testColorNameIgnoresCase
    | program |
    program := TYScriptProgram parse: 'color GREY forward 10'.
    program runOn: turtle.
    self assert: turtle penColor equals: Color gray
!

testWidthCommandSetsPenWidth
    | program |
    program := TYScriptProgram parse: 'width 4 forward 10'.
    program runOn: turtle.
    self assert: turtle penWidth equals: 4.
    self assert: turtle segments first width equals: 4
!

testStyleCommandSetsPenStyle
    | program |
    program := TYScriptProgram parse: 'style dashed forward 10'.
    program runOn: turtle.
    self assert: turtle penStyle equals: #dashed.
    self assert: turtle segments first style equals: #dashed
!

testMissingColorRaisesError
    self should: [TYScriptProgram parse: 'color'] raise: TYSyntaxError
!

testUnknownColorRaisesError
    self should: [TYScriptProgram parse: 'color teal forward 10'] raise: TYSyntaxError
!

testNegativeWidthRaisesError
    self should: [TYScriptProgram parse: 'width -2 forward 10'] raise: TYSyntaxError
!

testUnknownStyleRaisesError
    self should: [TYScriptProgram parse: 'style dotted forward 10'] raise: TYSyntaxError
! !

TestCase subclass: #TYLSystemTest
    instanceVariableNames: 'turtle'
    classVariableNames: ''
    package: 'Turtleyard-Tests'
!
!TYLSystemTest methodsFor: 'running' stamp: 'Turtleyard 2026-08-02'!
setUp
    super setUp.
    turtle := TYTurtle new
! !

!TYLSystemTest methodsFor: 'tests' stamp: 'Turtleyard 2026-08-02'!
testOneExpansionUsesEachRule
    | rules system |
    rules := Dictionary new.
    rules at: $F put: 'F+F'.
    system := TYLSystem axiom: 'F' iterations: 1 angle: 90 step: 10 rules: rules.
    self assert: system expanded equals: 'F+F'
!

testKochFixtureExpandsDeterministically
    | rules system |
    rules := Dictionary new.
    rules at: $F put: 'F+F--F+F'.
    system := TYLSystem axiom: 'F--F--F' iterations: 2 angle: 60 step: 4 rules: rules.
    self assert: (system expanded size = 112)
!

testBranchRestoresTurtleState
    | rules system |
    rules := Dictionary new.
    system := TYLSystem axiom: 'F[+F]F' iterations: 0 angle: 90 step: 10 rules: rules.
    system drawOn: turtle.
    self assert: turtle segments size equals: 3.
    self assert: (turtle position x closeTo: 20.0).
    self assert: (turtle position y closeTo: 0.0)
!

testTextDefinitionParses
    | system separator |
    separator := Character lf asString.
    system := TYLSystem fromText: 'axiom: F', separator, 'iterations: 1', separator, 'angle: 90', separator, 'step: 10', separator, 'rule F -> F+F'.
    self assert: system expanded equals: 'F+F'
!

testKochFixtureFromFile
    | system |
    system := TYLSystem fromFile: 'examples/koch.tyls'.
    self assert: system expanded size equals: 112.
    system drawOn: turtle.
    self assert: turtle segments size equals: 48
!

testMultipleRulesExpand
    | rules system |
    rules := Dictionary new.
    rules at: $F put: 'F+F'.
    rules at: $A put: 'F'.
    system := TYLSystem axiom: 'FA' iterations: 1 angle: 90 step: 10 rules: rules.
    self assert: system expanded equals: 'F+FF'
!

testUnmatchedBranchRaisesError
    | rules system |
    rules := Dictionary new.
    system := TYLSystem axiom: 'F]' iterations: 0 angle: 90 step: 10 rules: rules.
    self should: [system drawOn: turtle] raise: TYSyntaxError
!

testUnclosedBranchRaisesError
    | rules system |
    rules := Dictionary new.
    system := TYLSystem axiom: 'F[' iterations: 0 angle: 90 step: 10 rules: rules.
    self should: [system drawOn: turtle] raise: TYSyntaxError
!

testKochPresetDrawsSnowflake
    | system |
    system := TYLSystem koch.
    system drawOn: turtle.
    self assert: turtle segments size equals: 48.
    self assert: (turtle position distanceTo: 0 @ 0) < 0.01
! !

TestCase subclass: #TYImageExporterTest
    instanceVariableNames: ''
    classVariableNames: ''
    package: 'Turtleyard-Tests'
!
!TYImageExporterTest methodsFor: 'tests' stamp: 'Turtleyard 2026-08-02'!
testExportProducesValidPng
    | turtle file |
    turtle := TYTurtle new.
    turtle forward: 40.
    turtle turnLeft: 90.
    turtle forward: 40.
    file := FileLocator temp / ('turtleyard-export-', UUID new asString, '.png').
    TYImageExporter exportTurtle: turtle to: file extent: 120 @ 120.
    [self assert: (TYImageExporter isValidPng: file)]
        ensure: [file ensureDelete]
!

testExportCreatesParentDirectory
    | turtle dir file |
    turtle := TYTurtle new.
    dir := FileLocator temp / ('turtleyard-exporter-' , UUID new asString).
    file := dir / 'sub' / 'out.png'.
    TYImageExporter exportTurtle: turtle to: file extent: 100 @ 100.
    [self assert: (TYImageExporter isValidPng: file)]
        ensure: [dir deleteAll]
!

testExportWithAppearanceProducesValidPng
    | turtle file |
    turtle := TYTurtle new.
    turtle penColor: Color red.
    turtle penWidth: 3.
    turtle penStyle: #dashed.
    turtle forward: 30.
    turtle turnLeft: 90.
    turtle forward: 20.
    file := FileLocator temp / ('turtleyard-export-', UUID new asString, '.png').
    TYImageExporter exportTurtle: turtle to: file extent: 120 @ 120.
    [self assert: (TYImageExporter isValidPng: file)]
        ensure: [file ensureDelete]
! !

TestCase subclass: #TYColorPaletteTest
    instanceVariableNames: ''
    classVariableNames: ''
    package: 'Turtleyard-Tests'
!
!TYColorPaletteTest methodsFor: 'tests' stamp: 'Turtleyard 2026-08-02'!
testNamedColorResolves
    self assert: (TYColorPalette colorNamed: 'red') equals: Color red.
    self assert: (TYColorPalette colorNamed: 'BLUE') equals: Color blue
!

testGreyAliasesGray
    self assert: (TYColorPalette colorNamed: 'grey') equals: (TYColorPalette colorNamed: 'gray')
!

testUnknownColorIsNil
    self assert: (TYColorPalette colorNamed: 'teal') isNil
!

testPaletteHasKnownNames
    self assert: (TYColorPalette names includes: 'purple').
    self assert: (TYColorPalette names includes: 'cyan')
! !

