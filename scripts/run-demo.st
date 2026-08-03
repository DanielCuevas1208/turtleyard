"Run the Turtleyard demo headlessly.
Draws the square script, the colored spiral script, and the Koch snowflake,
exports PNG files, and validates the PNG signatures."

CodeImporter evaluateFileNamed: 'src/Turtleyard-Core.st'.
!
[ | squareTurtle squarePng colorsTurtle colorsPng kochTurtle kochPng |
squareTurtle := TYTurtle new.
(TYScriptProgram fromFile: 'examples/square.ty') runOn: squareTurtle.
squarePng := TYImageExporter exportTurtle: squareTurtle to: 'output/square.png' extent: 640 @ 480.

colorsTurtle := TYTurtle new.
(TYScriptProgram fromFile: 'examples/colors.ty') runOn: colorsTurtle.
colorsPng := TYImageExporter exportTurtle: colorsTurtle to: 'output/colors.png' extent: 640 @ 480.

kochTurtle := TYTurtle new.
(TYLSystem fromFile: 'examples/koch.tyls') drawOn: kochTurtle.
kochPng := TYImageExporter exportTurtle: kochTurtle to: 'output/koch.png' extent: 640 @ 480.

Transcript show: 'square segments: ', squareTurtle segments size asString; cr.
Transcript show: 'square png: ', squarePng fullName; cr.
Transcript show: 'square png valid: ', (TYImageExporter isValidPng: squarePng) asString; cr.
Transcript show: 'colors segments: ', colorsTurtle segments size asString; cr.
Transcript show: 'colors png: ', colorsPng fullName; cr.
Transcript show: 'colors png valid: ', (TYImageExporter isValidPng: colorsPng) asString; cr.
Transcript show: 'koch segments: ', kochTurtle segments size asString; cr.
Transcript show: 'koch png: ', kochPng fullName; cr.
Transcript show: 'koch png valid: ', (TYImageExporter isValidPng: kochPng) asString; cr.

((TYImageExporter isValidPng: squarePng)
    and: [(TYImageExporter isValidPng: colorsPng)
        and: [TYImageExporter isValidPng: kochPng]])
    ifTrue: [SmalltalkImage current exitSuccess]
    ifFalse: [SmalltalkImage current exitFailure].
] value
