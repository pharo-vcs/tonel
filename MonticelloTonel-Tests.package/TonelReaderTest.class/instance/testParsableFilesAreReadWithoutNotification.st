tests
testParsableFilesAreReadWithoutNotification

	self withTonelWriterClassesDo: [ :writerClass |
		| snapshot mem reader |
		snapshot := self mockSnapshot.
		mem := self newMemoryFileSystemSnapshot: snapshot writtenBy: writerClass.
		reader := TonelReader on: mem fileName: 'MonticelloTonel-Tests-Mocks'.

		self shouldnt: [ reader loadDefinitions ] raise: TonelFileSkipped.
		self assert: reader definitions size equals: snapshot definitions size ]