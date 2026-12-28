private - parsing
declaration
	"I read up to the [ that opens the body. After an odd number of quotes, a [ is inside a comment.
	Older writers could put the [ that opens the body inside a comment: what follows is then no declaration, and I stop at this [."

	| first position result |
	first := result := self untilExcluding: '['.
	first ifEmpty: [ TonelParseError signal: 'Can''t parse method declaration' ].
	position := stream position.
	[ (result occurrencesOf: $") odd and: [ stream skip: 1. stream atEnd not ] ] whileTrue: [
		result := result , '[' , (self untilExcluding: '[') ].
	(first == result or: [ self isDeclaration: result ]) ifTrue: [ ^ result ].
	stream position: position.
	^ first