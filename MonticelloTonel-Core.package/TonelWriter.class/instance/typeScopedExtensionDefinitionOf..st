private - definitions
typeScopedExtensionDefinitionOf: aScopedExtensionDefinition

	| definition |
	definition := OrderedDictionary new.
	self
		at: #name put: aScopedExtensionDefinition className in: definition;
		at: #extendedClass put: aScopedExtensionDefinition extendedClassName in: definition.

	self setPackageInfoOf: aScopedExtensionDefinition in: definition.

	^ self toSTON: definition