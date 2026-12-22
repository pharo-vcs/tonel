tests
testReadWhatWasWrittenForAScopedExtension

	self withTonelWriterClassesDo: [ :writerClass |
		| methodDefinition mem reader definition |
		methodDefinition := MCMethodDefinition
			                    className: #XOnY
			                    classIsMeta: false
			                    selector: #foo
			                    category: #accessing
			                    timeStamp: nil
			                    source: 'foo

	^ 42'.
		mem := self
			       newMemoryFileSystemSnapshot: (MCSnapshot fromDefinitions: {
						        (MCOrganizationDefinition packageName: #Z).
						        ((MCExtensionDefinition named: #XOnY)
							         extendedClassName: #Y;
							         packageName: #Z;
							         yourself).
						        methodDefinition })
			       writtenBy: writerClass.

		self assertCollection: ((mem / 'Z') entries collect: #basename) hasSameElements: #( 'XOnY.scopedextension.st' 'package.st' ).

		reader := TonelReader on: mem fileName: 'Z'.
		reader loadDefinitions.
		self assert: reader definitions size equals: 3.
		definition := reader definitions detect: #isClassDefinition.
		self assert: definition isExtensionDefinition.
		self assert: definition className equals: #XOnY.
		self assert: definition extendedClassName equals: #Y.
		self assert: definition packageName equals: #Z.
		self assertDefinition: (reader definitions detect: #isMethodDefinition) and: methodDefinition ]