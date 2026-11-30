tests
testMethodDefListNamesTheMethodWhoseBodyIsNotClosed

	self
		should: [
			self
				parse: '
Object>>one [
	^ 1
]

Object class>>at: index put: value [
	^ ''not closed
]

Object>>three [
	^ 3
]'
				rule: #methodDefList ]
		raise: TonelParseError
		withExceptionDo: [ :error | self assert: (error messageText includesSubstring: 'Object class >> at: index put: value') ]