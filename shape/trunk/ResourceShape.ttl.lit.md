# Appendix
## ResourceShape
An appendix of the OASIS OSLC Lyfecycle Integration for Project Management of Contracted Delivery (OSLC PROMCODE)

## Overview

This defines the definitions of the OSLC PROMCODE defined resources utilizing the OSLC Core Shape Resource definition. Implementations may use these shapes to as a basis for their work, providing their own property additions and additional constraints on OSLC defined properties.

## Conventions
In this section, Resource Shape is represented in RDF+Turtl format. The following common URI prefixes are used throughout this section.

    $ ResourceShape.ttl
    @prefix rdf: <http://www.w3.org/1999/02/22-rdf-syntax-ns#> .
    @prefix dcterms: <http://purl.org/dc/terms/> .
    @prefix xsd: <http://www.w3.org/2001/XMLSchema#> .
    @prefix oslc: <http://open-services.net/ns/core#> .
    @prefix ext: <http://ww.w3.org/TODO:extendsShapeNameSpace> .
    @prefix oslc_promcode: <http://docs.open-services.net/oslc-promcode/ns#> .

    @base <http://docs.open-services.net/oslc-promcode/shape/> .

## ManagedItem

| Prefixed Name | Occurs | Read-only | Value-type | Rep. | Range | Description |
| ------------- | ------ | --------- | ---------- | ---- | ----- | ----------- |
| dcterms:identifier | Exactly-one | unspecified | xsd:string | unspecified | unspecified |A unique identifier for a ManagedItem and ManagedItemCollection. |
| dcterms:title | Exactly-one | unspecified | xsd:string | unspecified | unspecified |A title string for a ManagedItem and ManagedItemCollection. |
| dcterms:description | Zero-or-one | unspecified | xsd:string | unspecified | unspecified |A description string for a ManagedItem. |
| dcterms:type | Zero-or-one | unspecified | xsd:string | unspecified | unspecified | A type definition for a ManagedItem. |

    $ ResourceShape.ttl (+)
    
    <ManagedItem> a oslc:ResourceShape ;
      dcterms:title "Creation shape of ManagedItem"^^rdf:XMLLiteral ;
      oslc:describes oslc_promcode:ManagedItem ;
      oslc:property
        <ManagedItem#dcterms-identifier> ,
        <ManagedItem#dcterms-title> ,
        <ManagedItem#dcterms-description> ,
        <ManagedItem#dcterms-type>.
    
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
    
    <ManagedItem#dcterms-type> a oslc:Property ;
    oslc:propertyDefinition dcterms:type ;
    oslc:name "type" ;
    oslc:valueType xsd:string ;
    oslc:occurs oslc:Exactly-one .

## ManagedItemCollection

| Prefixed Name | Occurs | Read-only | Value-type | Rep. | Range | Description |
| ------------- | ------ | --------- | ---------- | ---- | ----- | ----------- |
| dcterms:date | Exactly-one | unspecified | xsd:dateTime | unspecified | unspecified | date is either a property of Measurements or a property of ManagementItemCollection. It is the date on which the measurement was made when it is used in Measurements. It is the date on which the collection is held when it is used in ManagedItemCollection.|
| oslc_promcode:belongsTo | Zero-or-one | unspecified | xsd:dateTime | unspecified | unspecified | belongsTo is a relation between ManagedItemCollections and a project. A project has several snapshots until completion. Sometimes a supplier or an acquirer operates several projects in parallel. The supplier or the acquirer identifies which snapshot should belong to a project. This relation may be omitted when the project is obvious between a supplier and an acquirer. |
| oslc_promcode:collects | One-or-many | unspecified | xsd:dateTime | ManagedItem | unspecified | collects is a relation between a ManagedItemCollection and ManagedItems. ManagedItemCollection collects any combination of subclass such as a scope item, work item, artifact or issue.|

    $ ResourceShape.ttl (+)
    <ManagedItemCollection> a oslc:ResourceShape ;
        dcterms:title "Creation shape of ManagedItemCollection"^^rdf:XMLLiteral ;
        oslc:describes oslc_promcode:ManagedItemCollection ;
        oslc:property
    <ManagedItem#dcterms-identifier> ,
    <ManagedItem#dcterms-title> ,
    <ManagedItemCollection#dcterms-date> ,
    <ManagedItemCollection#belongsTo> ,
    <ManagedItemCollection#collects>
        .
    
    <ManagedItemCollection#dcterms-date> a oslc:Property ;
        oslc:propertyDefinition dcterms:date ;
        oslc:name "date" ;
        oslc:valueType xsd:dateTime ;
        oslc:occurs oslc:Exactly-one .
    
    <ManagedItemCollection#belongsTo> a oslc:Property ;
        oslc:propertyDefinition oslc_promcode:belongsTo ;
        oslc:name "belongsTo" ;
        oslc:occurs oslc:Zero-or-one .
    
    <ManagedItemCollection#collects> a oslc:Property ;
        oslc:propertyDefinition oslc_promcode:collects;
        oslc:name "collects" ;
        oslc:occurs oslc:One-or-many ;
        oslc:valueShape <ManagedItem>
        .
## Plan
A Plan is a resource which is a subclass of ManagedItemCollection to descripe a plan.

    $ ResourceShape.ttl (+)
    <Plan> a oslc:ResourceShape ;
        dcterms:title "Creation shape of Plan"^^rdf:XMLLiteral ;
        oslc:describes oslc_promcode:Plan ;
        ext:extendsShape <ManagedItemCollection>
        .

## Report
A Report is a resource which is a subclass of ManagedItemCollection to describe a report.

    $ ResourceShape.ttl (+)
        <Report> a oslc:ResourceShape ;
            dcterms:title "Creation shape of Report"^^rdf:XMLLiteral ;
            oslc:describes oslc_promcode:Report ;
            ext:extendsShape <ManagedItemCollection>
            .

## Issue

| Prefixed Name | Occurs | Read-only | Value-type | Rep. | Range | Description |
| ------------- | ------ | --------- | ---------- | ---- | ----- | ----------- |
| oslc_promcode:raisedBy | One-or-many | unspecified | oslc_promcode:ManagedItem | unspecified | unspecified | raisedBy is a relation between issues and managed items. An issue may be raised by one or more managed items. Note that that property is closely related to dcterms:relation and should be regarded as a subproperty of it.|

    $ ResourceShape.ttl (+)
    <Issue> a oslc:ResourceShape ;
        dcterms:title "Creation shape of Issue"^^rdf:XMLLiteral ;
        oslc:describes oslc_promcode:Issue ;
        ext:extendsShape <ManagedItem> ;
        oslc:property
    <Issue#raisedBy>
        .
    
    <Issue#raisedBy> a oslc:Property ;
        oslc:propertyDefinition oslc_promcode:raisedBy;
        oslc:name "raisedBy" ;
        oslc:occurs oslc:One-or-many ;
        oslc:valueShape oslc_promcode:ManagedItem
        .

## ScopeItem

| Prefixed Name | Occurs | Read-only | Value-type | Rep. | Range | Description |
| ------------- | ------ | --------- | ---------- | ---- | ----- | ----------- |
| oslc_promcode:plannedSize | Zero-or-one | unspecified | xsd:decimal | unspecified | unspecified | plannedSize is an estimate of the planned size of a scope item. The unit of size is implicit because an acquirer and suppliers preliminarily agree the unit of size.|
| oslc_promcode:actualSize | Zero-or-one | unspecified | xsd:decimal | unspecified | unspecified | actualSize is a measurement of the actual size of a scope item. The unit of size is implicit because an acquirer and suppliers preliminarily agree the unit of size.|
| oslc_promcode:isPartOf | Zero-or-one | unspecified | oslc_promcode:ScopeItem | unspecified | unspecified | |

    $ ResourceShape.ttl (+)
    <ScopeItem> a oslc:ResourceShape ;
        dcterms:title "Creation shape of ScopeItem"^^rdf:XMLLiteral ;
        oslc:describes oslc_promcode:ScopeItem ;
        ext:extendsShape <ManagedItem> ;
        oslc:property
    <ScopeItem#plannedSize> ,
    <ScopeItem#actualSize> ,
    <ScopeItem#isPartOf>
        .
    
    <ScopeItem#plannedSize> a oslc:Property ;
        oslc:propertyDefinition oslc_promcode:plannedSize;
        oslc:name "plannedSize" ;
        oslc:occurs oslc:Zero-or-one ;
        oslc:valueType xsd:decimal
        .
    
    <ScopeItem#actualSize> a oslc:Property ;
        oslc:propertyDefinition oslc_promcode:actualSize;
        oslc:name "actualSize" ;
        oslc:occurs oslc:Zero-or-one ;
        oslc:valueType xsd:decimal
        .
    
    <ScopeItem#isPartOf> a oslc:Property ;
        oslc:propertyDefinition oslc_promcode:isPartOf;
        oslc:name "isPartOf" ;
        oslc:occurs oslc:Zero-or-one ;
        oslc:valueShape <ScopeItem>
        .

## WorkItem
| Prefixed Name | Occurs | Read-only | Value-type | Rep. | Range | Description |
| ------------- | ------ | --------- | ---------- | ---- | ----- | ----------- |
| oslc_promcode:plannedStartDate | Zero-or-one | unspecified | xsd:dateTime | unspecified | unspecified | |
| oslc_promcode:actualStartDate | Zero-or-one | unspecified | xsd:dateTime | unspecified | unspecified | |
| oslc_promcode:plannedEndDate | Zero-or-one | unspecified | xsd:dateTime | unspecified | unspecified | |
| oslc_promcode:actualEndDate | Zero-or-one | unspecified | xsd:dateTime | unspecified | unspecified | |
| oslc_promcode:isPartOf | Zero-or-one | unspecified | oslc_promcode:WorkItem | unspecified | unspecified | |
| oslc_promcode:requiredBy | Zero-or-one | unspecified | oslc_promcode:ScopeItem, oslc_promcode:Artifact | unspecified | unspecified | requiredBy is a relation between work items and managed items. A work item may be required by a scope item or an artifact.|
| oslc_promcode:representedBy | Zero-or-one | unspecified | unspecified | unspecified | unspecified | representedBy is a relation between work items and people. A work item may be represented by a person who acts as the contact for the work item. This person is responsible for the progress of this work item. This person may or may not actually do the required work.|

    $ ResourceShape.ttl (+)
    <WorkItem> a oslc:ResourceShape ;
        dcterms:title "Creation shape of WorkItem"^^rdf:XMLLiteral ;
        oslc:describes oslc_promcode:WorkItem ;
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
        oslc:propertyDefinition oslc_promcode:plannedStartDate;
        oslc:name "plannedStartDate" ;
        oslc:valueType xsd:dateTime ;
        oslc:occurs oslc:Zero-or-one
        .
    <WorkItem#actualStartDate> a oslc:Property ;
        oslc:propertyDefinition oslc_promcode:actualStartDate;
        oslc:name "actualStartDate" ;
        oslc:valueType xsd:dateTime ;
        oslc:occurs oslc:Zero-or-one
        .
    <WorkItem#plannedEndDate> a oslc:Property ;
        oslc:propertyDefinition oslc_promcode:plannedEndDate;
        oslc:name "plannedEndDate" ;
        oslc:valueType xsd:dateTime ;
        oslc:occurs oslc:Zero-or-one
        .
    <WorkItem#acutalEndDate> a oslc:Property ;
        oslc:propertyDefinition oslc_promcode:actualEndDate;
        oslc:name "actualEndDate" ;
        oslc:valueType xsd:dateTime ;
        oslc:occurs oslc:Zero-or-one
        .
    
    <WorkItem#isPartOf> a oslc:Property ;
        oslc:propertyDefinition oslc_promcode:isPartOf;
        oslc:name "isPartOf" ;
        oslc:valueShape <WorkItem> ;
        oslc:occurs oslc:Zero-or-one .
    
    <WorkItem#requiredBy> a oslc:Property ;
        oslc:propertyDefinition oslc_promcode:requiredBy;
        oslc:name "requiredBy" ;
        oslc:valueShape
    <ScopeItem> ,
    <Artifact> ;
        oslc:occurs oslc:Zero-or-one .
    
    <WorkItem#representedBy> a oslc:Property ;
        oslc:propertyDefinition oslc_promcode:representedBy;
        oslc:name "representedBy" ;
        oslc:occurs oslc:Zero-or-one .

## Artifact
| Prefixed Name | Occurs | Read-only | Value-type | Rep. | Range | Description |
| ------------- | ------ | --------- | ---------- | ---- | ----- | ----------- |
| oslc_promcode:isPartOf | Zero-or-one | unspecified | oslc_promcode:Artifact | unspecified | unspecified | |
| oslc_promcode:producedBy | Zero-or-one | unspecified | oslc_promcode:ScopeItem,oslc_promcode:WorkItem | unspecified | unspecified |producedBy is a relation between artifacts and scope items or work items. Artifacts are produced in the course of implementing scope and work items. |

    $ ResourceShape.ttl (+)
    <Artifact> a oslc:ResourceShape ;
        dcterms:title "Creation shape of Artifact"^^rdf:XMLLiteral ;
        oslc:describes oslc_promcode:Artifact ;
        ext:extendsShape <ManagedItem> ;
        oslc:property
    <Artifact#isPartOf>,
    <Artifact#producedBy>
        .
    
    <Artifact#isPartOf> a oslc:Property ;
        oslc:propertyDefinition oslc_promcode:isPartOf;
        oslc:name "isPartOf" ;
        oslc:valueShape <Artifact> ;
        oslc:occurs oslc:Zero-or-one
        .
    
    <Artifact#producedBy> a oslc:Property ;
        oslc:propertyDefinition oslc_promcode:producedBy;
        oslc:name "producedBy" ;
        oslc:valueShape
    <ScopeItem> ,
    <WorkItem> ;
        oslc:occurs oslc:Zeor-or-one    .

## Measure
| Prefixed Name | Occurs | Read-only | Value-type | Rep. | Range | Description |
| ------------- | ------ | --------- | ---------- | ---- | ----- | ----------- |
| oslc_promcode:title | Zero-or-one | unspecified | xsd:string | unspecified | unspecified | |
| oslc_promcode:type | Zero-or-one | unspecified | xsd:string | unspecified | unspecified | |
| oslc_promcode:value | Zero-or-one | unspecified | xsd:decimal | unspecified | unspecified | value is a property of measure resources. It is either the actual value of a measurement or criteria value of a MeasurementCriteria.|
| oslc_promcode:unit | Exactly-one | unspecified | xsd:string | unspecified | unspecified | unit is a property of measure resources. It is unit of volume. If acquirer sums up same type of measures in report, the value should be converted according to the unit.|

    $ ResourceShape.ttl (+)
    <Measure> a oslc:ResourceShape ;
        dcterms:title "Creation shape of Measure"^^rdf:XMLLiteral ;
        oslc:describes oslc_promcode:Measure ;
        oslc:property <Measure#title>, <Measure#type>, <Measure#value>,<Measure#unit>
        .
    
    <Measure#title> a oslc:Property ;
        oslc:propertyDefinition dcterms:title ;
        oslc:name "title" ;
        oslc:valueType xsd:string ;
        oslc:occurs oslc:Zero-or-one .
    
    <Measure#type> a oslc:Property ;
        oslc:propertyDefinition dcterms:type ;
        oslc:name "type" ;
        oslc:valueType xsd:string ;
        oslc:occurs oslc:Zero-or-one .
    
    <Measure#value> a oslc:Property ;
        oslc:propertyDefinition oslc_promcode:value ;
        oslc:name "value" ;
        oslc:valueType xsd:decimal ;
        oslc:occurs oslc:Zero-or-one .
    
    <Measure#unit> a oslc:Property ;
        oslc:propertyDefinition oslc_promcode:unit ;
        oslc:name "unit" ;
        oslc:valueType xsd:string ;
        oslc:occurs oslc:Exactly-one .

## MeasurementCriteria
| Prefixed Name | Occurs | Read-only | Value-type | Rep. | Range | Description |
| ------------- | ------ | --------- | ---------- | ---- | ----- | ----------- |
| oslc_promcode:definedFor | Exactly-one | unspecified | oslc_promcode:Artifact | unspecified | unspecified | definedFor is a relation between a MeasurementCriteria and an Artifact. Before project execution, an acquirer and a supplier define a criterion for an artifact. The criterion may relate quality assurance. The supplier makes effort to achieve the criteria until project completion. Some artifact may define no criterion. |
| oslc_promcode:determines | Zero-or-many | unspecified | oslc_promcode:Measure | unspecified | unspecified | determins is a relation between a MeasurementCriteria and Measures. Before project execution, an acquirer and a supplier determine which type of measure should be used. Once selected, the measures are traced until project completion.|

    $ ResourceShape.ttl (+)
    <MeasurementCriteria> a oslc:ResourceShape ;
        dcterms:title "Creation shape of MeasurementCriteria"^^rdf:XMLLiteral ;
        oslc:describes oslc_promcode:MeasurementCriteria ;
        oslc:property
    <MeasurementCriteria#definedFor> ,
    <MeasurementCriteria#determines>
        .
        
    <MeasurementCriteria#definedFor> a oslc:Property ;
        oslc:propertyDefinition oslc_promcode:definedFor ;
        oslc:name "definedFor" ;
        oslc:valueShape <Artifact> ;
        oslc:occurs oslc:Exactly-one.
        
    <MeasurementCriteria#determines> a oslc:Property ;
        oslc:propertyDefinition oslc_promcode:determines;
        oslc:name "determines";
        oslc:valueShape <Measure>;
        oslc:occurs oslc:Zero-or-many.

## Measurement
| Prefixed Name | Occurs | Read-only | Value-type | Rep. | Range | Description |
| ------------- | ------ | --------- | ---------- | ---- | ----- | ----------- |
| oslc_promcode:measures | Exactly-one | unspecified | oslc_promcode:Artifact | unspecified | unspecified | measures is a relation between measurements and artifacts. A measurement measures an artifact. Note that this property is related to similar properties in the OSLC EMS specification which should by used instead.|
| oslc_promcode:observes | Exactly-one | unspecified | oslc_promcode:Measure | unspecified | unspecified | observes is a relation bewteen measurements and measures. A measurement observes a measure. Note that is property is related to similar properties in the OSLC EMS specification which should by used instead.|

    $ ResourceShape.ttl (+)
    <Measurement> a oslc:ResourceShape ;
        dcterms:title "Creation shape of Measurement"^^rdf:XMLLiteral ;
        oslc:describes oslc_promcode:Measurement ;
        oslc:property
    <Measurement#measures> ,
    <Measurement#observes>
        .
    
    <Measurement#measures> a oslc:Property ;
        oslc:propertyDefinition oslc_promcode:measures;
        oslc:name "measures";
        oslc:valueShape <Artifact> ;
        oslc:occurs oslc:Exactly-one.
    
    <Measurement#observes> a oslc:Property ;
        oslc:propertyDefinition oslc_promcode:observes;
        oslc:name "observes";
        oslc:valueShape <Measure>;
        oslc:occurs oslc:Zero-or-many.
    
