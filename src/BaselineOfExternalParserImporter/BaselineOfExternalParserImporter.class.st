"
I load the ExternalParserImporter repository: Famix-Importer-Core, the language-independent importer of a source project into a Famix model (FamixProjectImporter, FamixImportErrorManager), for importers built on a parser outside Pharo. Moose-PHP (BaselineOfMoosePHP) depends on me.

Collaborators: Metacello; BaselineOfFamix (moosetechnology/Famix, groups Core and Minimal) for MooseModel and MooseEntity, loaded only when the image has no Famix (a Moose image already has it).

Invariants:
- Famix is a dependency only in an image without BaselineOfFamix (attribute #NeedsFamix, see #customProjectAttributes).

Groups:
- default, core: Famix-Importer-Core
- tests: core and Famix-Importer-Core-Tests

Main API:
```st
Metacello new
	baseline: 'ExternalParserImporter';
	repository: 'github://moosetechnology/ExternalParserImporter:master/src';
	load.
```
"
Class {
	#name : 'BaselineOfExternalParserImporter',
	#superclass : 'BaselineOf',
	#category : 'BaselineOfExternalParserImporter',
	#package : 'BaselineOfExternalParserImporter'
}

{ #category : 'baselines' }
BaselineOfExternalParserImporter >> baseline: spec [

	<baseline>
	spec for: #common do: [
			spec for: #NeedsFamix do: [ self famix: spec ].
			self definePackages: spec.
			self defineGroups: spec ]
]

{ #category : 'accessing' }
BaselineOfExternalParserImporter >> customProjectAttributes [
	"Famix is loaded only in an image that does not have it"

	'BaselineOfFamix' asPackageIfAbsent: [ ^ #( #NeedsFamix ) ].
	^ #(  )
]

{ #category : 'baselines' }
BaselineOfExternalParserImporter >> defineGroups: spec [

	spec
		group: 'default' with: #( 'core' );
		group: 'core' with: #( 'Famix-Importer-Core' );
		group: 'tests' with: #( 'core' 'Famix-Importer-Core-Tests' )
]

{ #category : 'baselines' }
BaselineOfExternalParserImporter >> definePackages: spec [

	spec
		package: 'Famix-Importer-Core';
		package: 'Famix-Importer-Core-Tests' with: [ spec requires: #( 'Famix-Importer-Core' ) ].
	spec for: #NeedsFamix do: [ spec package: 'Famix-Importer-Core' with: [ spec requires: #( 'Famix' ) ] ]
]

{ #category : 'baselines' }
BaselineOfExternalParserImporter >> famix: spec [
	"Minimal holds Moose-Core (MooseModel, MooseEntity)"

	spec baseline: 'Famix' with: [
			spec
				loads: #( 'Core' 'Minimal' );
				repository: 'github://moosetechnology/Famix' ]
]
