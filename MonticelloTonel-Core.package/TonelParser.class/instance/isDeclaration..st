private
isDeclaration: aString
	"Is it what a writer puts before the body: a unary selector, a binary selector and its argument, or keywords that each have an argument, then just one space?"

	| words |
	(aString last = Character space and: [ (aString at: aString size - 1) isSeparator not ]) ifFalse: [ ^ false ].
	words := ((self removeComments: aString) copyReplaceAll: ':' with: ': ') substrings.
	words size odd ifTrue: [ ^ words size = 1 ].
	(words size = 2 and: [ words first first isLetter not ]) ifTrue: [ ^ true ].
	^ (1 to: words size by: 2) allSatisfy: [ :index | (words at: index) last = $: ]