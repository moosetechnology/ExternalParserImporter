"
I am one step of the import of a source project into a Famix model.

Purpose: a FamixProjectImporter runs its steps (`#importSteps`) in order. Each step does one stage of the import (get the sources, get their ASTs, build the Famix model, resolve symbols, post-import work) and carries its own description.

Collaborators: the FamixProjectImporter that runs me is my context: I read my inputs from it and store my results in it. It runs me inside its error handler, with my description as error context and progress title.

Invariants:
- my slots only hold my configuration, never import state: a step can be run again, on another import.

Main API:
- `#description`: what I do, shown to the user (progress) and naming my errors
- `#runOn: anImporter`: do my work

Subclasses: one abstract subclass per generic step (ProjectImportGetASTStep…), refined for each language; ProjectImportGetSourcesStep is concrete.
"
Class {
	#name : 'ProjectImportStep',
	#superclass : 'Object',
	#category : 'Famix-Importer-Core-Steps',
	#package : 'Famix-Importer-Core',
	#tag : 'Steps'
}

{ #category : 'testing' }
ProjectImportStep class >> isAbstract [

	^ self == ProjectImportStep
]

{ #category : 'accessing' }
ProjectImportStep >> description [
	"What I do, as the user reads it in the progress bar and in the context of my errors"

	^ self subclassResponsibility
]

{ #category : 'running' }
ProjectImportStep >> runOn: anImporter [
	"Does my work, reading my inputs from anImporter and storing my results in it"

	self subclassResponsibility
]
