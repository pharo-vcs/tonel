parsing
methodBodyOf: anArray
	"I read the body of the method anArray declares, as #method answers it. A body left open is found only at the end of the file, so the error names the method."

	^ [ self methodBody ]
		  on: TonelParseError
		  do: [ :error |
			  error messageText: error messageText , ' of ' , (self methodNameFrom: anArray).
			  error pass ]