"
I am the last step of an import: work on the finished model, such as sanity checks of its entities.

Collaborators: the importer and its model; a language subclass decides what to check or do (and may record each problem with the importer's error handler, an entity as context, so that all problems are reported).

Invariants:
- I run last, on a finished model.

Main API: `#runOn: anImporter`, in a language subclass. A language without post-import work does not put me in its steps.
"
Class {
	#name : 'ProjectImportPostStep',
	#superclass : 'ProjectImportStep',
	#category : 'Famix-Importer-Core-Steps',
	#package : 'Famix-Importer-Core',
	#tag : 'Steps'
}

{ #category : 'testing' }
ProjectImportPostStep class >> isAbstract [

	^ self == ProjectImportPostStep
]

{ #category : 'accessing' }
ProjectImportPostStep >> description [

	^ 'Post-import work'
]
