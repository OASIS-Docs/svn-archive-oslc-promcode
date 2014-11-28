# A Resource Shape Document of promcode:WorkItem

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

    $ WorkItem.ttl
    @prefix rdf: <http://www.w3.org/1999/02/22-rdf-syntax-ns#> .
    @prefix dcterms: <http://purl.org/dc/terms/> .
    @prefix xsd: <http://www.w3.org/2001/XMLSchema#> .
    @prefix oslc: <http://open-services.net/ns/core#> .
    @prefix ext: <http://ww.w3.org/TODO:extendsShapeNameSpace> .
    @prefix promcode: <http://open-services.net/ns/promcode#> .

    @base <https://wiki.open-services.net/oslc-promcode/shape/> .

## WorkItem
A work item describes work to be performed in a project delivery contract. It adds detail to the description of work that is described by a scope item. These details typically include cost, schedule, and resource requirements. The set of all work items in a project form a work breakdown structure.

| Prefixed Name | Occurs | Value-type | Range | Description |
| ------------- | ------ | ---------- | ----- | ----------- |
| promcode:plannedStartDate | Zero-or-one | xsd:dateTime | unspecified | plannedStartDate is a property of WorkItem that defines when the project should be started.|
| promcode:actualStartDate | Zero-or-one | xsd:dateTime | unspecified | actualStartDate is a property of WorkItem that stands for actual start date of the project.|
| promcode:plannedEndDate | Zero-or-one | xsd:dateTime | unspecified | plannedEndDate is a property of WorkItem that defines when the project should be end.|
| promcode:actualEndDate | Zero-or-one | xsd:dateTime | unspecified | actualEndDate is a property of WorkItem that stands for actual end date of the project.|
| promcode:isPartOf | Zero-or-one | oslc:Resource | promcode:WorkItem | isPartOf is a relation between child WorkItem and its parent WorkItem. A WorkItem may have multiple child WorkItems. |
| promcode:requiredBy | Zero-or-many | oslc:Resource | promcode:ScopeItem, promcode:Artifact | requiredBy is a relation between work items and managed items. A work item may be required by a scope item or an artifact.|
| promcode:representedBy | Zero-or-one | oslc:Resource | unspecified | representedBy is a relation between work items and people. A work item may be represented by a person who acts as the contact for the work item. This person is responsible for the progress of this work item. This person may or may not actually do the required work.|

    $ WorkItem.ttl (+)
    <WorkItem> a oslc:ResourceShape ;
        dcterms:title "Creation shape of WorkItem"^^rdf:XMLLiteral ;
        oslc:describes promcode:WorkItem ;
        ext:extendsShape <ManagedItem> ;
        oslc:property
            <WorkItem#plannedStartDate> ,
            <WorkItem#actualStartDate> ,
            <WorkItem#plannedEndDate> ,
            <WorkItem#actualEndDate> ,
            <WorkItem#isPartOf> ,
            <WorkItem#requiredBy> ,
            <WorkItem#representedBy>		
        .
    
    <WorkItem#plannedStartDate> a oslc:Property ;
        oslc:propertyDefinition promcode:plannedStartDate;
        oslc:name "plannedStartDate" ;
        oslc:valueType xsd:dateTime ;
        oslc:occurs oslc:Zero-or-one
        .
    <WorkItem#actualStartDate> a oslc:Property ;
        oslc:propertyDefinition promcode:actualStartDate;
        oslc:name "actualStartDate" ;
        oslc:valueType xsd:dateTime ;
        oslc:occurs oslc:Zero-or-one
        .
    <WorkItem#plannedEndDate> a oslc:Property ;
        oslc:propertyDefinition promcode:plannedEndDate;
        oslc:name "plannedEndDate" ;
        oslc:valueType xsd:dateTime ;
        oslc:occurs oslc:Zero-or-one
        .
    <WorkItem#acutalEndDate> a oslc:Property ;
        oslc:propertyDefinition promcode:actualEndDate;
        oslc:name "actualEndDate" ;
        oslc:valueType xsd:dateTime ;
        oslc:occurs oslc:Zero-or-one
        .
    
    <WorkItem#isPartOf> a oslc:Property ;
        oslc:propertyDefinition promcode:isPartOf;
        oslc:name "isPartOf" ;
        oslc:occurs oslc:Zero-or-one ;
        oslc:valueType oslc:Resource ;
        oslc:range promcode:WorkItem;
        oslc:valueShape <WorkItem>
        .
    
    <WorkItem#requiredBy> a oslc:Property ;
        oslc:propertyDefinition promcode:requiredBy;
        oslc:name "requiredBy" ;
        oslc:occurs oslc:Zero-or-many ;
        oslc:valueType oslc:Resource ;
        oslc:range promcode:ScopeItem, promcode:Artifact ;
        oslc:valueShape
            <ScopeItem> ,
            <Artifact>
        .
    
    <WorkItem#representedBy> a oslc:Property ;
        oslc:propertyDefinition promcode:representedBy;
        oslc:name "representedBy" ;
        oslc:occurs oslc:Zero-or-one;
        oslc:valueType oslc:AnyResource
        .
