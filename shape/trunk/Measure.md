# A Resource Shape Document of promcode:Measure

## Navigation
* [Shape Document Root](./)
* [Artifact](./Artifact.html)
* [IssueCollection](./IssueCollection.html)
* [Issue](./Issue.html)
* [ManagedItemCollection](./ManagedItemCollection.html)
* [ManagedItem](./ManagedItem.html)
* [Measure](./Measure.html)
* [Measurement](./Measurement.html)
* [Plan](./Plan.html)
* [Project](./Project.html)
* [Report](./Report.html)
* [ScopeItem](./ScopeItem.html)
* [Target](./Target.html)
* [WorkItem](./WorkItem.html)

## Conventions
In this section, Resource Shape is represented in RDF+Turtle format. The following common URI prefixes are used throughout this section.

    $ Measure.ttl
    @prefix rdf: <http://www.w3.org/1999/02/22-rdf-syntax-ns#> .
    @prefix dcterms: <http://purl.org/dc/terms/> .
    @prefix xsd: <http://www.w3.org/2001/XMLSchema#> .
    @prefix oslc: <http://open-services.net/ns/core#> .
    @prefix ext: <http://ww.w3.org/TODO:extendsShapeNameSpace> .
    @prefix promcode: <http://open-services.net/ns/promcode#> .

    @base <https://wiki.open-services.net/oslc-promcode/shape/> .

## Measure
A measure is an observation of some measurable aspect of an artifact. The rate of progress in developing an artifact is assessed by comparing the actual value to the planned value. Note that measure resources use dcterms:type to specify what is being measured. This practice is deprecated in OSLC Core 3.0. This class is related to similar classes in the OSLC EMS vocabulary which should be used instead.

<div title='Shape of Measure' 
 data-include='./Measure.ttl' 
 data-oninclude='shapeToSpec' 
 data-include-sync='true' 
 data-include-replace='true' 
 data-include-format='html'></div> 
