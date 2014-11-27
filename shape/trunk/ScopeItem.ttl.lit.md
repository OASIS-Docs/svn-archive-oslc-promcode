# A Resource Shape Document of promcode:ScopeItem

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

    $ ScopeItem.ttl
    @prefix rdf: <http://www.w3.org/1999/02/22-rdf-syntax-ns#> .
    @prefix dcterms: <http://purl.org/dc/terms/> .
    @prefix xsd: <http://www.w3.org/2001/XMLSchema#> .
    @prefix oslc: <http://open-services.net/ns/core#> .
    @prefix ext: <http://ww.w3.org/TODO:extendsShapeNameSpace> .
    @prefix promcode: <http://open-services.net/ns/promcode#> .

    @base <https://wiki.open-services.net/oslc-promcode/shape/> .

## ScopeItem

| Prefixed Name | Occurs | Value-type | Range | Description |
| ------------- | ------ | ---------- | ----- | ----------- |
| promcode:plannedSize | Zero-or-one | xsd:decimal | unspecified | plannedSize is an estimate of the planned size of a scope item. The unit of size is implicit because an acquirer and suppliers preliminarily agree the unit of size.|
| promcode:actualSize | Zero-or-one |  xsd:decimal | unspecified | actualSize is a measurement of the actual size of a scope item. The unit of size is implicit because an acquirer and suppliers preliminarily agree the unit of size.|
| promcode:isPartOf | Zero-or-one | oslc:Resource | promcode:ScopeItem | unspecified | isPartOf is a relation between child ScopeItem and its parent ScopeItem. A ScopeItem may have multiple child ScopeItems. |

    $ ScopeItem.ttl (+)
    <ScopeItem> a oslc:ResourceShape ;
        dcterms:title "Creation shape of ScopeItem"^^rdf:XMLLiteral ;
        oslc:describes promcode:ScopeItem ;
        ext:extendsShape <ManagedItem> ;
        oslc:property
            <ScopeItem#plannedSize> ,
            <ScopeItem#actualSize> ,
            <ScopeItem#isPartOf>
        .
    
    <ScopeItem#plannedSize> a oslc:Property ;
        oslc:propertyDefinition promcode:plannedSize;
        oslc:name "plannedSize" ;
        oslc:occurs oslc:Zero-or-one ;
        oslc:valueType xsd:decimal
        .
    
    <ScopeItem#actualSize> a oslc:Property ;
        oslc:propertyDefinition promcode:actualSize;
        oslc:name "actualSize" ;
        oslc:occurs oslc:Zero-or-one ;
        oslc:valueType xsd:decimal
        .
    
    <ScopeItem#isPartOf> a oslc:Property ;
        oslc:propertyDefinition promcode:isPartOf;
        oslc:name "isPartOf" ;
        oslc:occurs oslc:Zero-or-one ;
        oslc:valueType oslc:Resource ;
        oslc:valueShape <ScopeItem> ;
        oslc:range promcode:ScopeItem
        .
