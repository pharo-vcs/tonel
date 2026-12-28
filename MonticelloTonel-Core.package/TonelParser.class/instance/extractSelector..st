private
extractSelector: aString
	| separators selectorStream keywords |

	separators := {
		Character space.
		Character tab.
		Character lf.
		Character newPage.
		Character cr.
		$:}.

	keywords := Array new writeStream.
	selectorStream := (self removeComments: aString) readStream.

	[ selectorStream atEnd ]
	whileFalse: [ | word ch |
		word := String new writeStream.
		[ selectorStream atEnd not and: [ (separators includes: (ch := selectorStream next)) not ] ]
		whileTrue: [ word nextPut: ch ].
		(ch = $: and: [ selectorStream peek ~= $= ]) ifTrue: [ word nextPut: ch ].
		word contents trimBoth ifNotEmpty: [ :v | keywords nextPut: v ] ].
	keywords := keywords contents.

	"Older writers could put the first words of the body after the last argument: only names are keywords"
	^ (keywords first last = $:
		ifTrue: [ '' join: (keywords select: [ :each |
			each last = $: and: [ each allButLast allSatisfy: [ :char | char isAlphaNumeric or: [ char = $_ ] ] ] ]) ]
		ifFalse: [ keywords first ])
		asSymbol