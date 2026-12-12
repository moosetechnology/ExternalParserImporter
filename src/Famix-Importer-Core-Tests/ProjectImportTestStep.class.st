"
I am an import step for tests: my description is given, and my work is a block that receives the importer.

Collaborators: FamixTestProjectImporter, FamixProjectImporterTest.

Invariants:
- my action receives the importer that runs me; my description does not change.

Main API:
```st
ProjectImportTestStep description: 'Create model' action: [ :importer | ... ].
```
"
Class {
	#name : 'ProjectImportTestStep',
	#superclass : 'ProjectImportStep',
	#instVars : [
		'description',
		'action'
	],
	#category : 'Famix-Importer-Core-Tests',
	#package : 'Famix-Importer-Core-Tests'
}

{ #category : 'instance creation' }
ProjectImportTestStep class >> description: aString action: aBlock [

	^ self new description: aString action: aBlock
]

{ #category : 'accessing' }
ProjectImportTestStep >> description [

	^ description
]

{ #category : 'initialization' }
ProjectImportTestStep >> description: aString action: aBlock [

	description := aString.
	action := aBlock
]

{ #category : 'running' }
ProjectImportTestStep >> runOn: anImporter [

	action value: anImporter
]
