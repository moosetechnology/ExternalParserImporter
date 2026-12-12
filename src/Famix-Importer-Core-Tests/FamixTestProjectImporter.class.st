"
I am a FamixProjectImporter for tests: my steps record that they ran, one of them fails, and my entity check fails on the entities given in `badEntities`.

Collaborators: FamixProjectImporterTest.

Main API: `#ranSteps` (selectors of the steps that ran to their end, in order), `#badEntities:`.
"
Class {
	#name : 'FamixTestProjectImporter',
	#superclass : 'FamixProjectImporter',
	#instVars : [
		'ranSteps',
		'badEntities'
	],
	#category : 'Famix-Importer-Core-Tests',
	#package : 'Famix-Importer-Core-Tests'
}

{ #category : 'accessing' }
FamixTestProjectImporter >> badEntities: entities [

	badEntities := entities
]

{ #category : 'run' }
FamixTestProjectImporter >> checkEntity: anEntity [

	(badEntities includes: anEntity) ifTrue: [ self error: 'bad entity' ]
]

{ #category : 'run' }
FamixTestProjectImporter >> createModel [

	famixModel := MooseModel new.
	famixModel
		add: MooseEntity new;
		add: MooseEntity new.
	ranSteps add: #createModel
]

{ #category : 'run' }
FamixTestProjectImporter >> failingStep [

	self error: 'failing step'.
	ranSteps add: #failingStep
]

{ #category : 'run' }
FamixTestProjectImporter >> importSteps [

	^ {
		  (ProjectImportTestStep description: 'Create model' action: [ :importer | importer createModel ]).
		  (ProjectImportTestStep description: 'Failing step' action: [ :importer | importer failingStep ]).
		  (ProjectImportTestStep description: 'Post import sanity checks' action: [ :importer | importer postImportChecks ]) }
]

{ #category : 'initialization' }
FamixTestProjectImporter >> initialize [

	super initialize.
	ranSteps := OrderedCollection new.
	badEntities := #(  )
]

{ #category : 'accessing' }
FamixTestProjectImporter >> ranSteps [

	^ ranSteps
]
