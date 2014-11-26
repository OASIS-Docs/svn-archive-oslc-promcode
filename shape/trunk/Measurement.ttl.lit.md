# A Resource Shape Document of promcode:Measurement

## Navigation
* [Shape Document Root](../shape.html)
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

    $ Measurement.ttl
    @prefix rdf: <http://www.w3.org/1999/02/22-rdf-syntax-ns#> .
    @prefix dcterms: <http://purl.org/dc/terms/> .
    @prefix xsd: <http://www.w3.org/2001/XMLSchema#> .
    @prefix oslc: <http://open-services.net/ns/core#> .
    @prefix ext: <http://ww.w3.org/TODO:extendsShapeNameSpace> .
    @prefix promcode: <http://open-services.net/ns/promcode#> .

    @base <https://wiki.open-services.net/oslc-promcode/shape/> .

## Measurement
A measurement measures some aspect of an artifact at some point in time. This class is related to similar classes in the OSLC EMS vocabulary which should be used instead.

| Prefixed Name | Occurs | Value-type | Range | Description |
| ------------- | ------ | --------- | ---------- | ---- | ----- | ----------- |
| dcterms:date | Exactly-one | xsd:dateTime | unspecified | date is either a property of Measurements or a property of ManagementItemCollection. It is the date on which the measurement was made when it is used in Measurements. It is the date on which the collection is held when it is used in ManagedItemCollection. |
| promcode:measures | Exactly-one | oslc:Resource | promcode:Artifact | measures is a relation between measurements and artifacts. A measurement measures an artifact. Note that this property is related to similar properties in the OSLC EMS specification which should by used instead.|
| promcode:observes | Zero-or-many | oslc:Resource | promcode:Measure |  observes is a relation between measurements and measures. A measurement observes a measure. Note that is property is related to similar properties in the OSLC EMS specification which should by used instead.|

    $ Measurement.ttl (+)
    <Measurement> a oslc:ResourceShape ;
        dcterms:title "Creation shape of Measurement"^^rdf:XMLLiteral ;
        oslc:describes promcode:Measurement ;
        oslc:property
            <Measurement#dcterms-date> ,
            <Measurement#measures> ,
            <Measurement#observes>
        .
    <Measurement#dcterms-date> a oslc:Property ;
        oslc:propertyDefinition promcode:date ;
        oslc:name "date" ;
        oslc:occurs oslc:Exactly-one ;
        oslc:valueType xsd:dataTime	
        .
    <Measurement#measures> a oslc:Property ;
        oslc:propertyDefinition promcode:measures;
        oslc:name "measures";
        oslc:occurs oslc:Exactly-one;
        oslc:valueType oslc:Resource;
        oslc:range promcode:Artifact;
        oslc:valueShape <Artifact>
        .
    
    <Measurement#observes> a oslc:Property ;
        oslc:propertyDefinition promcode:observes;
        oslc:name "observes";
        oslc:occurs oslc:Zero-or-many;
        oslc:valueType oslc:Resource;
        oslc:range promcode:Artifact;
        oslc:valueShape <Measure>
        .
