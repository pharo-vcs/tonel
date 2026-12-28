tests
testMethodWithSquareBracketInsideCommentOfDeclaration

	self
		assertParse: 'Object >> name: "a [ comment" aString [ I do not care ]'
		rule: #method
		equals: #(('Object' nil) 'name: "a [ comment" aString').

	"Older writers could cut a declaration inside a comment. The method is refused, not read with a wrong selector."
	self
		shouldParse: 'Object >> name: "a [ comment" aString
	^ aString ifEmpty: [ nil ]
]'
		rule: #methodDefList
		raise: TonelParseError