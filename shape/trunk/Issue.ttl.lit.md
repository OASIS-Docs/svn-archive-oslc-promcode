## Conventions
In this section, Resource Shape is represented in RDF+Turtl format. The following common URI prefixes are used throughout this section.

    $ Issue.ttl
    @prefix rdf: <http://www.w3.org/1999/02/22-rdf-syntax-ns#> .
    @prefix dcterms: <http://purl.org/dc/terms/> .
    @prefix xsd: <http://www.w3.org/2001/XMLSchema#> .
    @prefix oslc: <http://open-services.net/ns/core#> .
    @prefix ext: <http://ww.w3.org/TODO:extendsShapeNameSpace> .
    @prefix promcode: <http://open-services.net/ns/promcode#> .

    @base <https://wiki.open-services.net/oslc-promcode/shape/> .

## Issue
An issue is a situation that must be resolved in order to meet the objectives of a project. Failure to resolve the situation may result in negative consequences for the project, such as a schedule delay.

| Prefixed Name | Occurs | Value-type | Range | Description |
| ------------- | ------ | ---------- | ----- | ----------- |
| promcode:raisedBy | Zero-or-many | oslc:Resource | promcode:ManagedItem | raisedBy is a relation between issues and managed items. An issue may be raised by one or more managed items. Note that that property is closely related to dcterms:relation and should be regarded as a subproperty of it.|
| promcode:raisedDate | Zero-or-one | xsd:dateTime | unspecified | raisedDate is a attribute which describes the date of the issue raised on.|

    $ Issue.ttl (+)
    <Issue> a oslc:ResourceShape ;
        dcterms:title "Creation shape of Issue"^^rdf:XMLLiteral ;
        oslc:describes promcode:Issue ;
        ext:extendsShape <ManagedItem> ;
        oslc:property  <Issue#raisedBy>, <Issue#rasedDate>
        .
    
    <Issue#raisedBy> a oslc:Property ;
        oslc:propertyDefinition promcode:raisedBy;
        oslc:name "raisedBy" ;
        oslc:occurs oslc:Zero-or-many ;
        oslc:valueType oslc:Resource ;
        oslc:valueShape <ManagedItem> ;
        oslc:range promcode:ManagedItem ;
        .

    <Issue#raisedDate> a oslc:Property ;
        oslc:propertyDefinition promcode:raisedDate;
        oslc:name "raisedDate";
        oslc:occurs oslc:Zero-or-one;
        oslc:valueType xsd:dateTime
        .
