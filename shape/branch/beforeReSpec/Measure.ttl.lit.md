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

| Prefixed Name | Occurs | Value-type | Range | Description |
| ------------- | ------ | ---------- | ----- | ----------- |
| promcode:title | Zero-or-one | xsd:string | unspecified | title is a property of measure resources to distinguish each other for human. It should be simple but descriptive.|
| promcode:value | Exactly-one | xsd:decimal | unspecified | value is a property of measure resources. It is either the actual value of a measurement or criteria value of a MeasurementCriteria.|
| promcode:unitOfMeasure | Zero-or-one | oslc:Resource | unspecified | unitOfMeasure is a property of measure resources. It is unit of volume. If acquirer sums up same type of measures in report, the value should be converted according to the unit.|
| promcode:typeOfMeasure | Zero-or-one | oslc:Resource | unspecified | |

    $ Measure.ttl (+)
    <Measure> a oslc:ResourceShape ;
        dcterms:title "Creation shape of Measure"^^rdf:XMLLiteral ;
        oslc:describes promcode:Measure ;
        oslc:property <Measure#title>, <Measure#type>, <Measure#value>,<Measure#unitOfMeasure>, <Measure#typeOfMeasure>
        .
    
    <Measure#title> a oslc:Property ;
        oslc:propertyDefinition dcterms:title ;
        oslc:name "title" ;
        oslc:valueType xsd:string ;
        oslc:occurs oslc:Zero-or-one .
    
    <Measure#value> a oslc:Property ;
        oslc:propertyDefinition promcode:value ;
        oslc:name "value" ;
        oslc:valueType xsd:decimal ;
        oslc:occurs oslc:Exactly-one .
    
    <Measure#unitOfMeasure> a oslc:Property ;
        oslc:propertyDefinition promcode:unitOfMeasure ;
        oslc:name "unitOfMeasure" ;
        oslc:occurs oslc:Zero-or-one ;
        oslc:valueType oslc:Resource
        .
    <Measure#typeOfMeasure> a oslc:Property ;
        oslc:propertyDefinition promcode:typeOfMeasure ;
        oslc:name "typeOfMeasure" ;
        oslc:occurs oslc:Zero-or-one ;
        oslc:valueType oslc:Resource
        .
