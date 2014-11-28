# A Resource Shape Document of promcode:ManagedItemCollection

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

    $ ManagedItemCollection.ttl
    @prefix rdf: <http://www.w3.org/1999/02/22-rdf-syntax-ns#> .
    @prefix dcterms: <http://purl.org/dc/terms/> .
    @prefix xsd: <http://www.w3.org/2001/XMLSchema#> .
    @prefix oslc: <http://open-services.net/ns/core#> .
    @prefix ext: <http://ww.w3.org/TODO:extendsShapeNameSpace> .
    @prefix promcode: <http://open-services.net/ns/promcode#> .

    @base <https://wiki.open-services.net/oslc-promcode/shape/> .

## ManagedItemCollection
A managed item collection is container of managed items. Any combination of subclass such as a scope item, work item, artifact or issue can be hold in a ManagedItemCollection as a snapshot. ManagedItemCollection has two concrete subclasses such as Plan and Report.

| Prefixed Name | Occurs | Value-type | Range | Description |
| ------------- | ------ | ---------- | ----- | ----------- |
| dcterms:identifier | Exactly-one | xsd:string | unspecified | identifier is a attribute to distinguish ManagedItemCollection each other for systems.|
| dcterms:title | Zero-or-one | xsd:string | unspecified | title is a attribute to distinguish ManagedItemCollection each other for stakeholders. A title should be simple but descriptive.|
| dcterms:date | Zero-or-one | xsd:dateTime | unspecified | date is either a property of Measurements or a property of ManagementItemCollection. It is the date on which the measurement was made when it is used in Measurements. It is the date on which the collection is held when it is used in ManagedItemCollection.|
| promcode:belongsTo | Zero-or-one | oslc:AnyResource | promcode:Project | belongsTo is a relation between ManagedItemCollections and a project. A project has several snapshots until completion. Sometimes a supplier or an acquirer operates several projects in parallel. The supplier or the acquirer identifies which snapshot should belong to a project. This relation may be omitted when the project is obvious between a supplier and an acquirer. |
| promcode:collects | Zero-or-many | oslc:AnyResource | promcode:Artifact, promcode:ScopeItem, promcode:WorkItem | collects is a relation between a ManagedItemCollection ManagedItems. ManagedItemCollection only collects any combination of artifacts, scope items or work items.|

    $ ManagedItemCollection.ttl (+)
    <ManagedItemCollection> a oslc:ResourceShape ;
        dcterms:title "Creation shape of ManagedItemCollection"^^rdf:XMLLiteral ;
        oslc:describes promcode:ManagedItemCollection ;
        oslc:property
            <ManagedItemCollection#dcterms-identifier> ,
            <ManagedItemCollection#dcterms-title> ,
            <ManagedItemCollection#dcterms-date> ,
            <ManagedItemCollection#belongsTo> ,
            <ManagedItemCollection#collects>
        .

    <ManagedItemCollection#dcterms-identifier> a oslc:Property ;
        oslc:propertyDefinition dcterms:identifier ;
        oslc:name "identifier" ;
        oslc:valueType xsd:string ;
        oslc:occurs oslc:Exactly-one .
    <ManagedItemCollection#dcterms-title> a oslc:Property ;
        oslc:propertyDefinition dcterms:title ;
        oslc:name "title" ;
        oslc:valueType xsd:string ;
        oslc:occurs oslc:Zero-or-one .
    <ManagedItemCollection#dcterms-date> a oslc:Property ;
        oslc:propertyDefinition dcterms:date ;
        oslc:name "date" ;
        oslc:valueType xsd:dateTime ;
        oslc:occurs oslc:Zero-or-one .
    <ManagedItemCollection#belongsTo> a oslc:Property ;
        oslc:propertyDefinition promcode:belongsTo ;
        oslc:name "belongsTo" ;
        oslc:valueType oslc:AnyResource ;
        oslc:range promcode:Project ;
        oslc:valueShape <Project> ;
        oslc:occurs oslc:Zero-or-one .
    
    <ManagedItemCollection#collects> a oslc:Property ;
        oslc:propertyDefinition promcode:collects;
        oslc:name "collects" ;
        oslc:valueType oslc:AnyResource ;
        oslc:occurs oslc:Zero-or-many ;
        oslc:range promcode:Artifact, promcode:ScopeItem, promcode:WorkItem ;
        oslc:valueShape <ManagedItem>
        .
