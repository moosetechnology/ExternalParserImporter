"
I am the step that resolves symbols: I give their targets to the references the model was built with, creating stubs for what the project does not declare.

Collaborators: the importer, which holds the model and what the AST-to-Famix step left to resolve; a language subclass applies the lookup rules of its language.

Invariants:
- I run after the AST-to-Famix step: the model exists.
- I complete the model: the only entities I create are stubs.

Main API: `#runOn: anImporter`, in a language subclass (FamixPHPResolveSymbolsStep…).
"
Class {
	#name : 'ProjectImportResolveSymbolsStep',
	#superclass : 'ProjectImportStep',
	#category : 'Famix-Importer-Core-Steps',
	#package : 'Famix-Importer-Core',
	#tag : 'Steps'
}

{ #category : 'testing' }
ProjectImportResolveSymbolsStep class >> isAbstract [

	^ self == ProjectImportResolveSymbolsStep
]

{ #category : 'accessing' }
ProjectImportResolveSymbolsStep >> description [

	^ 'Resolving symbols'
]
