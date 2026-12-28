private
splitMethodSource: aMethodDefinition into: aBlock
	| keywords source declaration start char last |

	keywords := aMethodDefinition selector keywords.
	source := aMethodDefinition source readStream.
	"Skip spaces"
	(source peek isSeparator) ifTrue: [ self skipSeparators: source ].
	"Skip comments"
	(source peek = $") ifTrue: [ self skipComment: source ].
	start := source position + 1.
	"Parse declaration, without its comments: they may contain a keyword of the selector"
	declaration := String new writeStream.
	[ last isNil
		or: [ (':+-/\*~<>=@,%|&?!' includes: last)
		or: [ (self selectorIsComplete: keywords in: declaration originalContents) not ] ] ]
	whileTrue: [
		"stop infinite loop if no match was found"
		source atEnd ifTrue: [ TonelWriteError signal: 'Cannot find selector in source for ', aMethodDefinition asString ].
		"get separators"
		[ source atEnd not and: [ source peek isSeparator ] ]
			whileTrue: [ declaration nextPut: source next ].
		source peek = $" ifTrue: [ self skipComment: source ].
		"take next operator until we find a name, a separator, a dot or a comment"
		[ source atEnd or: [ (char := source peek) isAlphaNumeric or: [ char isSeparator or: [ '_."' includes: char ] ] ] ]
			whileFalse: [ declaration nextPut: (last := source next) ].
		"take next name, and stop where it ends: the body can touch the last argument"
		[ source atEnd not and: [ (char := source peek) isAlphaNumeric or: [ char = $: or: [ char = $_ ] ] ] ]
			whileTrue: [ declaration nextPut: (last := source next) ] ].
	aBlock
		value: ((aMethodDefinition source copyFrom: start to: source position) trimLeft withLineEndings: self newLine)
		value: (source upToEnd withLineEndings: self newLine)