private
methodNameFrom: anArray
	"anArray is what #method answers: the class name and side, then the selector as written"

	| selectorLines |
	selectorLines := anArray second lines.
	^ (' ' join: (anArray first copyWithout: nil)) , ' >> '
	  , (selectorLines ifEmpty: [ '' ] ifNotEmpty: [ selectorLines first trimBoth ])