# ExternalParserImporter
A generic importer of source projects into [Moose](https://modularmoose.org) (Famix) models, for importers built on a parser that runs outside Pharo.

`FamixProjectImporter` holds what does not depend on the language: the source folder, file encoding, error management (`FamixImportErrorManager`), the run of the import steps, and file helpers. A subclass gives the steps of its language in `#importSteps`. Used by [Moose-PHP](https://github.com/NicolasAnquetil/Moose-PHP).

## Installation

In a Moose image, evaluate in a Playground:

```st
Metacello new
	baseline: 'ExternalParserImporter';
	repository: 'github://moosetechnology/ExternalParserImporter:master/src';
	load.
```

To load the tests too, replace `load` with `load: #( 'tests' )`.

In a plain Pharo image, the baseline also loads the parts of [Famix](https://github.com/moosetechnology/Famix) it needs.
