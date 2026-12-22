tests
testWriteScopedExtensionDefinitionOn

	| definition |
	definition := (MCExtensionDefinition named: #XOnY)
		              extendedClassName: #Y;
		              packageName: #Z;
		              tagName: #T;
		              comment: 'this is a test';
		              yourself.

	self
		assert: (String streamContents: [ :stream | self actualClass new writeClassDefinition: definition on: stream ])
		equals: ('"
this is a test
"
ScopedExtension {
	#name : ''XOnY'',
	#extendedClass : ''Y'',
	#category : ''Z-T'',
	#package : ''Z'',
	#tag : ''T''
}
' withLineEndings: OSPlatform current lineEnding)