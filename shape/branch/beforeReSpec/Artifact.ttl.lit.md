
# A Resource Shape Document of promcode:Artifact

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

    $ Artifact.ttl
    @prefix rdf: <http://www.w3.org/1999/02/22-rdf-syntax-ns#> .
    @prefix dcterms: <http://purl.org/dc/terms/> .
    @prefix xsd: <http://www.w3.org/2001/XMLSchema#> .
    @prefix oslc: <http://open-services.net/ns/core#> .
    @prefix ext: <http://ww.w3.org/TODO:extendsShapeNameSpace> .
    @prefix promcode: <http://open-services.net/ns/promcode#> .

    @base <https://wiki.open-services.net/oslc-promcode/shape/> .

## Artifact
An artifact is a work product that is produced in a project. An artifact may be physical or digital.

| Prefixed Name | Occurs | Value-type | Range | Description |
| ------------- | ------ | ---------- | ----- | ----------- |
| promcode:isPartOf | Zero-or-one | oslc:Resource | promcode:Artifact | isPartOf is a relation between a child Artifact and its parent Artifact. This relation is intended to express an artifact group. |
| promcode:producedFor | Zero-or-many | oslc:Resource | promcode:ScopeItem, promcode:WorkItem | producedBy is a relation between artifacts and scope items or work items. Artifacts are produced in the course of implementing scope and work items. |

    $ Artifact.ttl (+)
    <Artifact> a oslc:ResourceShape ;
        dcterms:title "Creation shape of Artifact"^^rdf:XMLLiteral ;
        oslc:describes promcode:Artifact ;
        ext:extendsShape <ManagedItem> ;
        oslc:property
            <Artifact#isPartOf>,
            <Artifact#producedBy>
        .
    
    <Artifact#isPartOf> a oslc:Property ;
        oslc:propertyDefinition promcode:isPartOf;
        oslc:name "isPartOf" ;
        oslc:occurs oslc:Zero-or-one ;
        oslc:valueType oslc:Resource ;
        oslc:range promcode:Artifact ;
        oslc:valueShape <Artifact> ;
        .
    
    <Artifact#producedFor> a oslc:Property ;
        oslc:propertyDefinition promcode:producedFor;
        oslc:name "producedFor" ;
        oslc:occurs oslc:Zeor-or-many ;
        oslc:valueType oslc:Resource ;
        oslc:range promcode:ScopeItem, promcode:WorkItem ;
        oslc:valueShape
            <ScopeItem> ,
            <WorkItem>
        .
