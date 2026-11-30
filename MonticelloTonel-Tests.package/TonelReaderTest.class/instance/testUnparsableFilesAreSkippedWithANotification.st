tests
testUnparsableFilesAreSkippedWithANotification

	self withTonelWriterClassesDo: [ :writerClass |
		| snapshot mem reader notifications |
		snapshot := self mockSnapshot.
		mem := self newMemoryFileSystemSnapshot: snapshot writtenBy: writerClass.
		(mem / 'MonticelloTonel-Tests-Mocks' / 'MTMockBroken.class.st')
			ensureCreateFile;
			writeStreamDo: [ :s | s << 'This file cannot be parsed' ].
		reader := TonelReader on: mem fileName: 'MonticelloTonel-Tests-Mocks'.
		notifications := OrderedCollection new.
		[ reader loadDefinitions ]
			on: TonelFileSkipped
			do: [ :notification |
				notifications add: notification.
				notification resume ].

		self assert: reader definitions size equals: snapshot definitions size.
		self assert: notifications size equals: 1.
		self assert: notifications first file basename equals: 'MTMockBroken.class.st'.
		self assert: (notifications first error isKindOf: TonelParseError) ]