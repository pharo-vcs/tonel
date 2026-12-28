private
isDeclaration: aString
	"Is it a unary selector, a binary selector and its argument, or keywords that each have an argument?"

	| words |
	words := ((self removeComments: aString) copyReplaceAll: ':' with: ': ') substrings.
	words size odd ifTrue: [ ^ words size = 1 ].
	(words size = 2 and: [ words first first isLetter not ]) ifTrue: [ ^ true ].
	^ (1 to: words size by: 2) allSatisfy: [ :index | (words at: index) last = $: ]