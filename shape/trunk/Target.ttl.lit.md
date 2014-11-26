# A Resource Shape Document of promcode:Target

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

    $ Target.ttl
    @prefix rdf: <http://www.w3.org/1999/02/22-rdf-syntax-ns#> .
    @prefix dcterms: <http://purl.org/dc/terms/> .
    @prefix xsd: <http://www.w3.org/2001/XMLSchema#> .
    @prefix oslc: <http://open-services.net/ns/core#> .
    @prefix ext: <http://ww.w3.org/TODO:extendsShapeNameSpace> .
    @prefix promcode: <http://open-services.net/ns/promcode#> .

    @base <https://wiki.open-services.net/oslc-promcode/shape/> .

## Target

A target is value which an artifact should be achieved by a supplier until the project completes.

| Prefixed Name | Occurs | Value-type | Range | Description |
| ------------- | ------ | ---------- | ----- | ----------- |
| promcode:definedFor | Exactly-one | oslc:Resource | promcode:Artifact | definedFor is a relation between a Target and an Artifact. Before project execution, an acquirer and a supplier define a criterion for an artifact. The criterion may relate quality assurance. The supplier makes effort to achieve the criteria until project completion. Some artifact may define no criterion. |
| promcode:determines | Zero-or-many | oslc:Resource | promcode:Measure | determins is a relation between a Target and Measures. Before project execution, an acquirer and a supplier determine which type of measure should be used. Once selected, the measures are traced until project completion.|

    $ Target.ttl (+)
    <Target> a oslc:ResourceShape ;
        dcterms:title "Creation shape of Target"^^rdf:XMLLiteral ;
        oslc:describes promcode:Target ;
        oslc:property
            <Target#definedFor> ,
            <Target#determines>
        .
        
    <Target#definedFor> a oslc:Property ;
        oslc:propertyDefinition promcode:definedFor ;
        oslc:name "definedFor" ;
        oslc:occurs oslc:Exactly-one ;
        oslc:valueType oslc:Resource ;
        oslc:range promcode:Artifact ;	
        oslc:valueShape <Artifact> ;
        .
        
    <Target#determines> a oslc:Property ;
        oslc:propertyDefinition promcode:determines;
        oslc:name "determines";
        oslc:occurs oslc:Zero-or-many;
        oslc:valueType oslc:Resource;
        oslc:range promcode:Measure;
        oslc:valueShape <Measure>
        .
