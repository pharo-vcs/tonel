tests
testReadWhatWasWrittenForCommentsInDeclarations

	| sources |
	"The selector of each method, and its source"
	sources := {
		           (#foo -> 'foo"a comment"
	^ 1').
		           (#foo -> 'foo "a [ comment"
	^ 1').
		           (#+ -> '+ "it''s [ + b" a "another [ comment"
	^ a').
		           (#foo: -> 'foo: "a comment" a
	^ a').
		           (#foo: -> 'foo:"foo: b"a"foo: c"
	^ [ a ]').
		           (#foo:bar: -> 'foo: "comment on x" a bar: "the bar" b
	^ a').
		           (#foo:bar: -> 'foo: "bar: c" a bar: b
	^ a').
		           (#foo:bar: -> 'foo: a"a comment"bar: b
	^ a').
		           (#foo:bar: -> 'foo: a "a ""quoted"" [ bar: c"
	"and [ another" bar: "" b
	^ [ :x | x ]').
		           "the body can touch the last comment, or the last argument"
		           (#foo -> 'foo"["^ 1').
		           (#+ -> '+ a"c"| x | ^ x').
		           (#foo: -> 'foo: a"c"[ a ] value').
		           (#foo: -> 'foo: a"c"<foo> ^ a').
		           (#foo: -> 'foo: "c" a[a] value').
		           (#foo:bar: -> 'foo: a bar: b"["| x | ^ x') }.

	self withTonelWriterClassesDo: [ :writerClass |
		| written methods |
		written := String streamContents: [ :stream |
			           sources do: [ :each |
				           writerClass new
					           writeMethodDefinition: (MCMethodDefinition
							            className: #SomeClass
							            selector: each key
							            category: 'accessing'
							            timeStamp: nil
							            source: each value)
					           on: stream ] ].
		methods := (TonelParser on: written readStream) methodDefList.

		self
			assert: (methods collect: [ :each | each selector -> each source withInternalLineEndings ])
			equals: (sources collect: [ :each | each key -> each value withInternalLineEndings ]) ]