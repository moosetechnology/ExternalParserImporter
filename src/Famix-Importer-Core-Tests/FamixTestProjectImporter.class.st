"
I am a FamixProjectImporter for tests: my steps record that they ran, one of them fails, and the last one uses the work folder.

Collaborators: FamixProjectImporterTest, ProjectImportTestStep.

Invariants:
- `ranSteps` only lists the steps that reached their end: 'Failing step' never does.

Main API: `#ranSteps` (selectors of the steps that ran to their end, in order), `#usedWorkFolder` (the work folder the last step got).
"
Class {
	#name : 'FamixTestProjectImporter',
	#superclass : 'FamixProjectImporter',
	#instVars : [
		'ranSteps',
		'usedWorkFolder'
	],
	#category : 'Famix-Importer-Core-Tests',
	#package : 'Famix-Importer-Core-Tests'
}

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
		  (ProjectImportTestStep description: 'Use work folder' action: [ :importer | usedWorkFolder := importer workFolder ]) }
]

{ #category : 'initialization' }
FamixTestProjectImporter >> initialize [

	super initialize.
	ranSteps := OrderedCollection new
]

{ #category : 'accessing' }
FamixTestProjectImporter >> ranSteps [

	^ ranSteps
]

{ #category : 'accessing' }
FamixTestProjectImporter >> usedWorkFolder [
	"The work folder as the last step saw it"

	^ usedWorkFolder
]
