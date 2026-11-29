parsing
methodDef
	| method |
	^ self newMethodDefinitionFrom: {
		self separator.
		self try: [ self metadata ].
		self separator.
		method := self method.
		self methodBodyOf: method
	}