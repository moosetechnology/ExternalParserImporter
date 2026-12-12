"
I am the step that builds the Famix model from the ASTs, directly or through an intermediate representation.

Collaborators: the importer, which holds the ASTs or the place of their files (from the get-AST step) and receives the model (`famixModel:`); a language subclass visits its own AST format.

Invariants:
- I run after the get-AST step of the same language.
- I set the importer's `famixModel`: the later steps work on it.

Main API: `#runOn: anImporter`, in a language subclass (FamixPHPASTToFamixStep…).
"
Class {
	#name : 'ProjectImportASTToFamixStep',
	#superclass : 'ProjectImportStep',
	#category : 'Famix-Importer-Core-Steps',
	#package : 'Famix-Importer-Core',
	#tag : 'Steps'
}

{ #category : 'testing' }
ProjectImportASTToFamixStep class >> isAbstract [

	^ self == ProjectImportASTToFamixStep
]

{ #category : 'accessing' }
ProjectImportASTToFamixStep >> description [

	^ 'Building the Famix model'
]
