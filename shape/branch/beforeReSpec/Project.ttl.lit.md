# A Resource Shape Document of promcode:Project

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

    $ Project.ttl
    @prefix rdf: <http://www.w3.org/1999/02/22-rdf-syntax-ns#> .
    @prefix dcterms: <http://purl.org/dc/terms/> .
    @prefix xsd: <http://www.w3.org/2001/XMLSchema#> .
    @prefix oslc: <http://open-services.net/ns/core#> .
    @prefix ext: <http://ww.w3.org/TODO:extendsShapeNameSpace> .
    @prefix promcode: <http://open-services.net/ns/promcode#> .

    @base <https://wiki.open-services.net/oslc-promcode/shape/> .

## Project
A project is software development work to achive some business goal.

| Prefixed Name | Occurs | Value-type | Range | Description |
| ------------- | ------ | --------- | ---------- | ---- | ----- | ----------- |
| dcterms:identifier | Exactly-one | xsd:string | unspecified | identifier is a property of Projects to distinguish each other for systems.|
| dcterms:title | Zero-or-one | xsd:string | unspecified | title is a property of Projects to distinguish each other for human. It should be simple but descriptive.|
| dcterms:description | Zero-or-one | xsd:string | unspecified | description is a property of Projects to help human to understand the abstract of the Project.|
| promcode:plannedStartDate | Zero-or-one | xsd:dateTime | unspecified | plannedStartDate is a property of Project that defines when the project should be started.|
| promcode:actualStartDate | Zero-or-one | xsd:dateTime | unspecified | actualStartDate is a property of Project that stands for actual start date of the project.|
| promcode:plannedEndDate | Zero-or-one | xsd:dateTime | unspecified | plannedEndDate is a property of Project that defines when the project should be end.|
| promcode:actualEndDate | Zero-or-one | xsd:dateTime | unspecified | actualEndDate is a property of Project that stands for actual end date of the project.|
| promcode:typeOfScopeItemSize | Zero-or-one | oslc:Resource | unspecified | typeOfScopeItemSize is a relation between Project and MeasureType. It defines type of size which all the ScopeItems refer to in a project. |
| promcode:unitOfScopeItemSize | Zero-or-one | oslc:Resource | unspecified | unitOfScopeItemSize is a relation between Project and UnitType. It is unit of volume. It defines volume of size which all the ScopeItems refer to in a project. |

    $ Project.ttl (+)
    <Project> a oslc:ResourceShape ;
        dcterms:title "Creation shape of Project"^^rdf:XMLLiteral ;
        oslc:describes promcode:Project ;
        oslc:property
            <Project#typeOfScopeItemSize> ,
            <Project#unitOfScopeItemSize> ,
            <Project#dcterms-identifier> ,
			<Project#dcterms-title> ,
			<Project#dcterms-description> ,
			<Project#plannedStartDate> ,
			<Project#actualStartDate> ,
			<Project#plannedEndDate> ,
			<Project#actualEndDate>
    .
    <Project#dcterms-identifier> a oslc:Property ;
		oslc:propertyDefinition dcterms:identifier;
		oslc:name "identifier";
		oslc:occurs oslc:Exactly-one;
		oslc:valueType xsd:string
		.
	<Project#dcterms-title> a oslc:Property ;
		oslc:propertyDefinition dcterms:title;
		oslc:name "title";
		oslc:occurs oslc:Zero-or-one;
		oslc:valueType xsd:string
		.
	<Project#dcterms-description> a oslc:Property ;
		oslc:propertyDefinition dcterms:description;
		oslc:name "description";
		oslc:occurs oslc:Zero-or-one;
		oslc:valueType xsd:string
		.
	<Project#plannedStartDate> a oslc:Property ;
		oslc:propertyDefinition promcode:plannedStartDate;
		oslc:name "plannedStartDate";
		oslc:occurs oslc:Zero-or-one;
		oslc:valueType xsd:dateTime
		.
	<Project#actualStartDate> a oslc:Property ;
		oslc:propertyDefinition promcode:actualStartDate;
		oslc:name "actualStartDate";
		oslc:occurs oslc:Zero-or-one;
		oslc:valueType xsd:dateTime
		.
	<Project#plannedEndDate> a oslc:Property ;
		oslc:propertyDefinition promcode:plannedEndDate;
		oslc:name "plannedEndDate";
		oslc:occurs oslc:Zero-or-one;
		oslc:valueType xsd:dateTime
		.
	<Project#actualEndDate> a oslc:Property ;
		oslc:propertyDefinition promcode:actualEndDate;
		oslc:name "actualEndDate";
		oslc:occurs oslc:Zero-or-one;
		oslc:valueType xsd:dateTime
		.
    <Project#typeOfScoleItemSize> a oslc:Property ;
        oslc:propertyDefinition promcode:typeOfScopeItemSize;
        oslc:name "typeOfScopeItemSize";
        oslc:occurs oslc:Zero-or-one;
        oslc:valueType oslc:Resource
        .
    <Project#unitOfScopeItemSize> a oslc:Property ;
        oslc:propertyDefinition promcode:unitOfScopeItemSize;
        oslc:name "unitOfScopeItemSize";
        oslc:occurs oslc:Zero-or-one;
        oslc:valueType oslc:Resource
        .
