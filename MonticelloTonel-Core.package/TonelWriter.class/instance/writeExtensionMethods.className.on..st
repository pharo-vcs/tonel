writing
writeExtensionMethods: methods className: className on: aStream

	| definition |
	definition := Dictionary new.
	self at: #name put: className in: definition.
	aStream << 'Extension ' << (self toSTON: definition) << self newLine.
	(methods sorted: [ :a :b | a selector < b selector or: [ a selector = b selector and: [ a classIsMeta ] ] ]) do: [ :each |
		self writeMethodDefinition: each on: aStream ]