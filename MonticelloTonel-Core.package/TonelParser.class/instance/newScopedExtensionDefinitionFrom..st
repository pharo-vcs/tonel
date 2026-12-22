private - factory
newScopedExtensionDefinitionFrom: anArray

	| metadata definition |
	metadata := anArray sixth.
	definition := (MCExtensionDefinition named: (metadata at: #name))
		              extendedClassName: (metadata at: #extendedClass);
		              comment: (anArray second ifNil: [ '' ]);
		              yourself.
	self addPackageInfoTo: definition from: metadata.
	^ definition