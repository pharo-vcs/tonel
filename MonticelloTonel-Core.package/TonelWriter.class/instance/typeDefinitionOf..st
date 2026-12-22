private - definitions
typeDefinitionOf: aClassDefinition

	(self isTrait: aClassDefinition)
		ifTrue: [ ^ self typeTraitDefinitionOf: aClassDefinition ].
	(self isScopedExtension: aClassDefinition)
		ifTrue: [ ^ self typeScopedExtensionDefinitionOf: aClassDefinition ].
	^ self typeClassDefinitionOf: aClassDefinition