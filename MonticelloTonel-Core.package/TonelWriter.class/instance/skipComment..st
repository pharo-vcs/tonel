private
skipComment: aStream
	"I assume I'm on top of the begining of a comment. A doubled quote does not end it."
	[
		aStream skip: 1; upTo: $".
		aStream peek = $" ] whileTrue