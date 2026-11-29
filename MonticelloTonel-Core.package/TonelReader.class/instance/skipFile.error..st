loading
skipFile: file error: anError
	"Skip a file that cannot be parsed, saying so. A caller can handle the notification to log the file or to fail instead."

	(TonelFileSkipped file: file error: anError) signal: 'Skipped ' , (self fileUtils fileName: file) , ': ' , anError messageText.
	^ nil