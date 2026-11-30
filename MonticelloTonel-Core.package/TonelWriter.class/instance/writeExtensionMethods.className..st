writing
writeExtensionMethods: methods className: className

	self fileUtils
		writeStreamFor: className , '.extension.st'
		in: self packageDir
		do: [ :s | self writeExtensionMethods: methods className: className on: s ]