# A Resource Shape Document of promcode:Report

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

    $ Report.ttl
    @prefix rdf: <http://www.w3.org/1999/02/22-rdf-syntax-ns#> .
    @prefix dcterms: <http://purl.org/dc/terms/> .
    @prefix xsd: <http://www.w3.org/2001/XMLSchema#> .
    @prefix oslc: <http://open-services.net/ns/core#> .
    @prefix ext: <http://ww.w3.org/TODO:extendsShapeNameSpace> .
    @prefix promcode: <http://open-services.net/ns/promcode#> .

    @base <https://wiki.open-services.net/oslc-promcode/shape/> .

## Report
A Report is a resource which is a subclass of ManagedItemCollection to describe a report.

| Prefixed Name          | Occurs      | Value-type       | Range         | Description |
| ---------------------- | ----------- | ---------------- | ------------- | ----------- |
| promcode:correspondsTo | Zero-or-one | oslc:AnyResource | promcode:Plan | promcode:correspondsTo is a relation from a report towards corresponding plan. |

    $ Report.ttl (+)
        <Report> a oslc:ResourceShape ;
            dcterms:title "Creation shape of Report"^^rdf:XMLLiteral ;
            oslc:describes promcode:Report ;
            ext:extendsShape <ManagedItemCollection>;
			oslc:property <Report#correspondsTo>
            .
        <Report#correspondsTo> a oslc:Property ;
            oslc:propertyDefinition promcode:correspondsTo ;
            oslc:name "correspondsTo" ;
            oslc:occurs oslc:Exactly-one ;
            oslc:valueType oslc:AnyResource ;
            oslc:range promcode:Plan ;
            oslc:valueShape <Plan>
            .
