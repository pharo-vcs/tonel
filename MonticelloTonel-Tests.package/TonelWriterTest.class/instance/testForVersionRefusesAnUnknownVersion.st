tests
testForVersionRefusesAnUnknownVersion

	self
		should: [ TonelWriter forVersion: '99.0' ]
		raise: TonelWriteError
		withExceptionDo: [ :error | self assert: (error messageText includesSubstring: '''99.0''') ]