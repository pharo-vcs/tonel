accessing
forVersion: aVersion
	"A missing version is the first version of the format. Refuse a version I do not know rather than writing another."

	aVersion isEmptyOrNil ifTrue: [ ^ TonelWriterV1 ].
	^ self allSubclasses
		  detect: [ :class | class formatVersion = aVersion ]
		  ifNone: [ TonelWriteError signal: 'Unknown Tonel format version: ' , aVersion printString ]