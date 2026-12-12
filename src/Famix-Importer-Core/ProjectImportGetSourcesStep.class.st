"
I am the step that chooses the source files to import: the files of the importer's source folder and its sub-folders whose extension is one of `extensions`.

Collaborators: the importer, which gives the source folder and receives the files (`sourceFiles:`).

Invariants: `extensions` are file extensions without the dot ('php').

Main API:
```st
ProjectImportGetSourcesStep extensions: #( 'php' ).
```
"
Class {
	#name : 'ProjectImportGetSourcesStep',
	#superclass : 'ProjectImportStep',
	#instVars : [
		'extensions'
	],
	#category : 'Famix-Importer-Core-Steps',
	#package : 'Famix-Importer-Core',
	#tag : 'Steps'
}

{ #category : 'instance creation' }
ProjectImportGetSourcesStep class >> extensions: fileExtensions [

	^ self new extensions: fileExtensions
]

{ #category : 'accessing' }
ProjectImportGetSourcesStep >> description [

	^ 'Getting the source files'
]

{ #category : 'accessing' }
ProjectImportGetSourcesStep >> extensions [

	^ extensions
]

{ #category : 'accessing' }
ProjectImportGetSourcesStep >> extensions: fileExtensions [
	"File extensions without the dot: #( 'php' )"

	extensions := fileExtensions
]

{ #category : 'running' }
ProjectImportGetSourcesStep >> runOn: anImporter [

	anImporter sourceFiles: (anImporter collectFilesIn: anImporter sourceFolder withExtensions: extensions)
]
