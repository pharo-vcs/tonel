private
removeComments: aString
	"I replace each comment by a space, because it can be all that separates two words."

	| inComment |
	inComment := false.
	^ String streamContents: [ :result |
		  aString do: [ :char |
			  char = $"
				  ifTrue: [
					  inComment := inComment not.
					  result space ]
				  ifFalse: [ inComment ifFalse: [ result nextPut: char ] ] ] ]