"
I am the step that gets the ASTs of the source files, from a parser of the language, usually run outside Pharo.

Collaborators: the importer, which gives the sources (`sourceFolder`, `sourceFiles`) and its `workFolder`; a language subclass decides how the parser runs and where the ASTs go (in the importer, or in files of the work folder for the next step).

Invariants:
- I leave the ASTs where the AST-to-Famix step of the same language expects them: the two steps of a language agree on that place.
- a language that needs the files to parse puts a get-sources step before me.

Main API: `#runOn: anImporter`, in a language subclass (FamixPHPGetASTStep…).
"
Class {
	#name : 'ProjectImportGetASTStep',
	#superclass : 'ProjectImportStep',
	#category : 'Famix-Importer-Core-Steps',
	#package : 'Famix-Importer-Core',
	#tag : 'Steps'
}

{ #category : 'testing' }
ProjectImportGetASTStep class >> isAbstract [

	^ self == ProjectImportGetASTStep
]

{ #category : 'accessing' }
ProjectImportGetASTStep >> description [

	^ 'Getting the ASTs'
]
