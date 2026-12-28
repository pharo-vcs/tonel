private
splitMethodSource: aMethodDefinition into: aBlock
	| keywords source declaration start char |

	keywords := aMethodDefinition selector keywords.
	source := aMethodDefinition source readStream.
	"Skip spaces"
	(source peek isSeparator) ifTrue: [ self skipSeparators: source ].
	"Skip comments"
	(source peek = $") ifTrue: [ self skipComment: source ].
	start := source position + 1.
	"Parse declaration, without its comments: they may contain a keyword of the selector"
	declaration := String new writeStream.
	[ (self selectorIsComplete: keywords in: declaration originalContents) not
		or: [ ':+-/\*~<>=@,%|&?!' includes: declaration contents trimRight last ] ]
	whileTrue: [
		"stop infinite loop if no match was found"
		source atEnd ifTrue: [ TonelWriteError signal: 'Cannot find selector in source for ', aMethodDefinition asString ].
		"get separators"
		[ source atEnd not and: [ source peek isSeparator ] ]
			whileTrue: [ declaration nextPut: source next ].
		"take next word until we find a separator or a dot"
		[ source atEnd not and: [ (char := source peek) ~= $. and: [ char isSeparator not ] ] ]
			whileTrue: [
				char = $"
					ifTrue: [ self skipComment: source ]
					ifFalse: [ declaration nextPut: source next ] ] ].
	aBlock
		value: ((aMethodDefinition source copyFrom: start to: source position) trimLeft withLineEndings: self newLine)
		value: (source upToEnd withLineEndings: self newLine)