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

| Prefixed Name | Occurs | Value-type | Range | Description |
| --------------| ------ | ---------- | ----- | ----------- |
| dcterms:identifier | Exactly-one | xsd:string | unspecified |A unique identifier for a ManagedItem and ManagedItemCollection. |
| dcterms:title | Exactly-one | xsd:string | unspecified | A title string for a ManagedItem and ManagedItemCollection. |
| dcterms:description | Zero-or-one | xsd:string | unspecified |A description string for a ManagedItem. |
| dcterms:type | Zero-or-one | xsd:string | unspecified | A type definition for a ManagedItem. |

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

| Prefixed Name | Occurs | Value-type | Range | Description |
| ------------- | ------ | ---------- | ----- | ----------- |
| dcterms:date | Exactly-one | xsd:dateTime | unspecified | date is either a property of Measurements or a property of ManagementItemCollection. It is the date on which the measurement was made when it is used in Measurements. It is the date on which the collection is held when it is used in ManagedItemCollection.|
| oslc_promcode:belongsTo | Zero-or-one | oslc:AnyResource | oslc_promcode:Project | belongsTo is a relation between ManagedItemCollections and a project. A project has several snapshots until completion. Sometimes a supplier or an acquirer operates several projects in parallel. The supplier or the acquirer identifies which snapshot should belong to a project. This relation may be omitted when the project is obvious between a supplier and an acquirer. |
| oslc_promcode:collects | One-or-many | oslc:AnyResource | oslc_promcode:ManagedItem | collects is a relation between a ManagedItemCollection and ManagedItems. ManagedItemCollection collects any combination of subclass such as a scope item, work item, artifact or issue.|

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
        oslc:valueType oslc:AnyResource ;
        oslc:range oslc_promcode:Project ;
	oslc:valueShape <Project> ;
        oslc:occurs oslc:Zero-or-one .
    
    <ManagedItemCollection#collects> a oslc:Property ;
        oslc:propertyDefinition oslc_promcode:collects;
        oslc:name "collects" ;
        oslc:valueType oslc:AnyResource ;
        oslc:occurs oslc:One-or-many ;
        oslc:range oslc_promcode:ManagedItem ;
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

| Prefixed Name | Occurs | Value-type | Range | Description |
| ------------- | ------ | ---------- | ----- | ----------- |
| oslc_promcode:raisedBy | One-or-many | oslc:Resource | oslc_promcode:ManagedItem | raisedBy is a relation between issues and managed items. An issue may be raised by one or more managed items. Note that that property is closely related to dcterms:relation and should be regarded as a subproperty of it.|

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
        oslc:valueType oslc:Resource ;
        oslc:valueShape <ManagedItem> ;
        oslc:range oslc_promcode:ManagedItem ;
        .

## ScopeItem

| Prefixed Name | Occurs | Value-type | Range | Description |
| ------------- | ------ | ---------- | ----- | ----------- |
| oslc_promcode:plannedSize | Zero-or-one | xsd:decimal | unspecified | plannedSize is an estimate of the planned size of a scope item. The unit of size is implicit because an acquirer and suppliers preliminarily agree the unit of size.|
| oslc_promcode:actualSize | Zero-or-one |  xsd:decimal | unspecified | actualSize is a measurement of the actual size of a scope item. The unit of size is implicit because an acquirer and suppliers preliminarily agree the unit of size.|
| oslc_promcode:isPartOf | Zero-or-one | oslc:Resource | oslc_promcode:ScopeItem | unspecified | |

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
        oslc:valueType oslc:Resource ;
        oslc:valueShape <ScopeItem> ;
        oslc:range oslc_promcode:ScopeItem
        .

## WorkItem
| Prefixed Name | Occurs | Value-type | Range | Description |
| ------------- | ------ | ---------- | ----- | ----------- |
| oslc_promcode:plannedStartDate | Zero-or-one | xsd:dateTime | unspecified | |
| oslc_promcode:actualStartDate | Zero-or-one | xsd:dateTime | unspecified | |
| oslc_promcode:plannedEndDate | Zero-or-one | xsd:dateTime | unspecified | |
| oslc_promcode:actualEndDate | Zero-or-one | xsd:dateTime | unspecified | |
| oslc_promcode:isPartOf | Zero-or-one | oslc:Resource | oslc_promcode:WorkItem | |
| oslc_promcode:requiredBy | Zero-or-one | oslc:Resource | oslc_promcode:ScopeItem, oslc_promcode:Artifact | requiredBy is a relation between work items and managed items. A work item may be required by a scope item or an artifact.|
| oslc_promcode:representedBy | Zero-or-one | oslc:Resource | unspecified | representedBy is a relation between work items and people. A work item may be represented by a person who acts as the contact for the work item. This person is responsible for the progress of this work item. This person may or may not actually do the required work.|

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
        oslc:occurs oslc:Zero-or-one ;
        oslc:valueType oslc:Resource ;
        oslc:range oslc_promcode:WorkItem;
        oslc:valueShape <WorkItem>
        .
    
    <WorkItem#requiredBy> a oslc:Property ;
        oslc:propertyDefinition oslc_promcode:requiredBy;
        oslc:name "requiredBy" ;
        oslc:occurs oslc:Zero-or-one ;
        oslc:valueType oslc:Resource ;
        oslc:range oslc_promcode:ScopeItem, oslc_promcode:Artifact ;
        oslc:valueShape
            <ScopeItem> ,
            <Artifact> ;
        .
    
    <WorkItem#representedBy> a oslc:Property ;
        oslc:propertyDefinition oslc_promcode:representedBy;
        oslc:name "representedBy" ;
        oslc:occurs oslc:Zero-or-one;
        oslc:valueType oslc:AnyResource
        .

## Artifact
| Prefixed Name | Occurs | Value-type | Range | Description |
| ------------- | ------ | ---------- | ----- | ----------- |
| oslc_promcode:isPartOf | Zero-or-one | oslc:Resource | oslc_promcode:Artifact | |
| oslc_promcode:producedBy | Zero-or-one | oslc:Resource | oslc_promcode:ScopeItem, oslc_promcode:WorkItem | producedBy is a relation between artifacts and scope items or work items. Artifacts are produced in the course of implementing scope and work items. |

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
        oslc:occurs oslc:Zero-or-one ;
        oslc:valueType oslc:Resource ;
        oslc:range oslc_promcode:Artifact ;
        oslc:valueShape <Artifact> ;
        .
    
    <Artifact#producedBy> a oslc:Property ;
        oslc:propertyDefinition oslc_promcode:producedBy;
        oslc:name "producedBy" ;
        oslc:occurs oslc:Zeor-or-one ;
        oslc:valueType oslc:Resource ;
        oslc:range oslc_promcode:ScopeItem, oslc_promcode:WorkItem ;
        oslc:valueShape
            <ScopeItem> ,
            <WorkItem>
        .

## Measure
| Prefixed Name | Occurs | Value-type | Range | Description |
| ------------- | ------ | ---------- | ----- | ----------- |
| oslc_promcode:title | Zero-or-one | xsd:string | unspecified | |
| oslc_promcode:type | Zero-or-one |  xsd:string | unspecified | |
| oslc_promcode:value | Zero-or-one | xsd:decimal | unspecified | value is a property of measure resources. It is either the actual value of a measurement or criteria value of a MeasurementCriteria.|
| oslc_promcode:unitOfMeasure | Zero-or-one | oslc:Resource | unspecified | unitOfMeasure is a property of measure resources. It is unit of volume. If acquirer sums up same type of measures in report, the value should be converted according to the unit.|
| oslc_promcode:typeOfMeasure | Zero-or-one | oslc:Resource | unspecified | |

    $ ResourceShape.ttl (+)
    <Measure> a oslc:ResourceShape ;
        dcterms:title "Creation shape of Measure"^^rdf:XMLLiteral ;
        oslc:describes oslc_promcode:Measure ;
        oslc:property <Measure#title>, <Measure#type>, <Measure#value>,<Measure#unitOfMeasure>, <Measure#typeOfMeasure>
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
    
    <Measure#unitOfMeasure> a oslc:Property ;
        oslc:propertyDefinition oslc_promcode:unitOfMeasure ;
        oslc:name "unitOfMeasure" ;
        oslc:occurs oslc:Zero-or-one ;
        oslc:valueType oslc:Resource
        .
    <Measure#typeOfMeasure> a oslc:Property ;
        oslc:propertyDefinition oslc_promcode:typeOfMeasure ;
        oslc:name "typeOfMeasure" ;
        oslc:occurs oslc:Zero-or-one ;
        oslc:valueType oslc:Resource
        .

## MeasurementCriteria
| Prefixed Name | Occurs | Value-type | Range | Description |
| ------------- | ------ | ---------- | ----- | ----------- |
| oslc_promcode:definedFor | Exactly-one | oslc:Resource | oslc_promcode:Artifact | definedFor is a relation between a MeasurementCriteria and an Artifact. Before project execution, an acquirer and a supplier define a criterion for an artifact. The criterion may relate quality assurance. The supplier makes effort to achieve the criteria until project completion. Some artifact may define no criterion. |
| oslc_promcode:determines | Zero-or-many | oslc:Resource | oslc_promcode:Measure | determins is a relation between a MeasurementCriteria and Measures. Before project execution, an acquirer and a supplier determine which type of measure should be used. Once selected, the measures are traced until project completion.|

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
        oslc:occurs oslc:Exactly-one ;
        oslc:valueType oslc:Resource ;
        oslc:range oslc_promcode:Artifact ;	
        oslc:valueShape <Artifact> ;
        .
        
    <MeasurementCriteria#determines> a oslc:Property ;
        oslc:propertyDefinition oslc_promcode:determines;
        oslc:name "determines";
        oslc:occurs oslc:Zero-or-many;
        oslc:valueType oslc:Resource;
        oslc:range oslc_promcode:Measure;
        oslc:valueShape <Measure>
        .

## Measurement
| Prefixed Name | Occurs | Value-type | Range | Description |
| ------------- | ------ | --------- | ---------- | ---- | ----- | ----------- |
| oslc_promcode:measures | Exactly-one | oslc:Resource | oslc_promcode:Artifact | measures is a relation between measurements and artifacts. A measurement measures an artifact. Note that this property is related to similar properties in the OSLC EMS specification which should by used instead.|
| oslc_promcode:observes | Exactly-one | oslc:Resource | oslc_promcode:Measure |  observes is a relation between measurements and measures. A measurement observes a measure. Note that is property is related to similar properties in the OSLC EMS specification which should by used instead.|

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
        oslc:occurs oslc:Exactly-one;
        oslc:valueType oslc:Resource;
        oslc:range oslc_promcode:Artifact;
        oslc:valueShape <Artifact>
        .
    
    <Measurement#observes> a oslc:Property ;
        oslc:propertyDefinition oslc_promcode:observes;
        oslc:name "observes";
        oslc:occurs oslc:Zero-or-many;
        oslc:valueType oslc:Resource;
        oslc:range oslc_promcode:Artifact;
        oslc:valueShape <Measure>
        .
## Project
| Prefixed Name | Occurs | Value-type | Range | Description |
| ------------- | ------ | --------- | ---------- | ---- | ----- | ----------- |
| oslc_promcode:typeOfScopeItemSize | One-or-many | oslc:Resource | unspecified | |

    $ ResourceShape.ttl (+)
    <Project> a oslc:ResourceShape ;
        dcterms:title "Creation shape of Project"^^rdf:XMLLiteral ;
        oslc:describes oslc_promcode:Project ;
        oslc:property <Project#typeOfScoleItemSize>
        .
    
    <Project#typeOfScoleItemSize> a oslc:Property ;
        oslc:propertyDefinition oslc_promcode:typeOfScopeItemSize;
        oslc:name "typeOfScopeItemSize";
        oslc:occurs oslc:One-or-many;
        oslc:valueType oslc:Resource
        .
