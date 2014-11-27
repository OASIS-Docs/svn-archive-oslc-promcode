# A Resource Shape Document of promcode:IssueCollection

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

    $ IssueCollection.ttl
    @prefix rdf: <http://www.w3.org/1999/02/22-rdf-syntax-ns#> .
    @prefix dcterms: <http://purl.org/dc/terms/> .
    @prefix xsd: <http://www.w3.org/2001/XMLSchema#> .
    @prefix oslc: <http://open-services.net/ns/core#> .
    @prefix ext: <http://ww.w3.org/TODO:extendsShapeNameSpace> .
    @prefix promcode: <http://open-services.net/ns/promcode#> .

    @base <https://wiki.open-services.net/oslc-promcode/shape/> .

## IssueCollection
An IssueCollection is a resource which is a subclass of ManagedItemCollection. An IssueCollection only collects a set of Issues.

| Prefixed Name | Occurs | Value-type | Range | Description |
| ------------- | ------ | ---------- | ----- | ----------- |
| promcode:collects | Zero-or-one | oslc:Resource | promcode:Issue | collects is a relation between IssueCollection and Issue. Issues are usually managed differently to other ManagedItems.|

    $ IssueCollection.ttl (+)
        <IssueCollection> a oslc:ResourceShape ;
            dcterms:title "Creation shape of IssueCollection"^^rdf:XMLLiteral ;
            oslc:describes promcode:IssueCollection ;
            ext:extendsShape <ManagedItemCollection>;
			oslc:property <IssueCollection#collects>
            .
        <IssueCollection#collects> a oslc:Property ;
            oslc:propertyDefinition promcode:collects ;
            oslc:name "collects" ;
            oslc:occurs oslc:Zero-or-many ;
            oslc:valueType oslc:AnyResource ;
            oslc:range promcode:Issue ;
            oslc:valueShape <Issue>
            .
