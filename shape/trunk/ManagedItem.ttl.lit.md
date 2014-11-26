# A Resource Shape Document of promcode:ManagedItem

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

    $ ManagedItem.ttl
    @prefix rdf: <http://www.w3.org/1999/02/22-rdf-syntax-ns#> .
    @prefix dcterms: <http://purl.org/dc/terms/> .
    @prefix xsd: <http://www.w3.org/2001/XMLSchema#> .
    @prefix oslc: <http://open-services.net/ns/core#> .
    @prefix ext: <http://ww.w3.org/TODO:extendsShapeNameSpace> .
    @prefix promcode: <http://open-services.net/ns/promcode#> .

    @base <https://wiki.open-services.net/oslc-promcode/shape/> .

## ManagedItem
A managed item is a scope item, work item, artifact, issue, or some other entity that is part of a project. Managed item resources use dcterms:type to specify concrete subclasses. This practice is deprecated in OSLC Core 3.0.

| Prefixed Name | Occurs | Value-type | Range | Description |
| --------------| ------ | ---------- | ----- | ----------- |
| dcterms:identifier | Exactly-one | xsd:string | unspecified |A unique identifier for a ManagedItem and ManagedItemCollection. |
| dcterms:title | Zero-or-one | xsd:string | unspecified | A title string for a ManagedItem and ManagedItemCollection. |
| dcterms:description | Zero-or-one | xsd:string | unspecified |A description string for a ManagedItem. |

    $ ManagedItem.ttl (+)
    
    <ManagedItem> a oslc:ResourceShape ;
      dcterms:title "Creation shape of ManagedItem"^^rdf:XMLLiteral ;
      oslc:describes promcode:ManagedItem ;
      oslc:property
        <ManagedItem#dcterms-identifier> ,
        <ManagedItem#dcterms-title> ,
        <ManagedItem#dcterms-description>
    .
    
    <ManagedItem#dcterms-identifier> a oslc:Property ;
        oslc:propertyDefinition dcterms:identifier ;
		oslc:name "identifier" ;
		oslc:valueType xsd:string ;
		oslc:occurs oslc:Exactly-one .
    
    <ManagedItem#dcterms-title> a oslc:Property ;
		oslc:propertyDefinition dcterms:title ;
		oslc:name "title" ;
		oslc:valueType xsd:string ;
		oslc:occurs oslc:Zero-or-one .
    
    <ManagedItem#dcterms-description> a oslc:Property ;
		oslc:propertyDefinition dcterms:description ;
		oslc:name "description" ;
		oslc:valueType xsd:string ;
		oslc:occurs oslc:Zero-or-one .
