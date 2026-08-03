[ | suite result names |
CodeImporter evaluateFileNamed: 'src/Turtleyard-Core.st'.
CodeImporter evaluateFileNamed: 'tests/Turtleyard-Tests.st'.
suite := TestSuite named: 'Turtleyard'.
names := #(TYTurtleTest TYScriptProgramTest TYLSystemTest TYImageExporterTest TYColorPaletteTest).
names do: [ :name | suite addTest: ((Smalltalk globals at: name) suite) ].
result := suite run.
Transcript show: result printString; cr.
(result errors isEmpty and: [ result failures isEmpty ])
    ifTrue: [SmalltalkImage current exitSuccess]
    ifFalse: [SmalltalkImage current exitFailure].
] value
