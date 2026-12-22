tests
testTypeDefOfScopedExtension

	| definition |
	definition := self
		              parse: '
"
this is a test
"
ScopedExtension {
	#name : ''XOnY'',
	#extendedClass : ''Y'',
	#category : ''Z-T'',
	#package : ''Z'',
	#tag : ''T''
}'
		              rule: #typeDef.

	self assert: definition isExtensionDefinition.
	self assert: definition className equals: 'XOnY'.
	self assert: definition extendedClassName equals: 'Y'.
	self assert: definition packageName equals: 'Z'.
	self assert: definition tagName equals: 'T'.
	self assert: definition comment equals: 'this is a test'