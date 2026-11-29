tests
testWriteExtensionMethodsClassNameOn

	| writer methods stream |
	writer := self actualClass new.
	methods := self mockSnapshot definitions select: [ :each | each isMethodDefinition and: [ each className = #TonelWriter ] ].
	stream := String new writeStream.
	writer writeExtensionMethods: methods className: #TonelWriter on: stream.
	self assert: stream contents equals: (self expectedTonelWriterExtensionSt withLineEndings: OSPlatform current lineEnding)