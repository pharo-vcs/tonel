I am signaled when a reader skips a file it cannot parse. I answer the file and the parse error.

When I am resumed or nobody handles me, the reader skips the file and loads the rest of the package. A caller who wants a failure instead can turn me into an error:

	[ reader loadDefinitions ]
		on: TonelFileSkipped
		do: [ :notification | notification error signal ]