## Conventions
In this section, Resource Shape is represented in RDF+Turtl format. The following common URI prefixes are used throughout this section.

    $ Project.ttl
    @prefix rdf: <http://www.w3.org/1999/02/22-rdf-syntax-ns#> .
    @prefix dcterms: <http://purl.org/dc/terms/> .
    @prefix xsd: <http://www.w3.org/2001/XMLSchema#> .
    @prefix oslc: <http://open-services.net/ns/core#> .
    @prefix ext: <http://ww.w3.org/TODO:extendsShapeNameSpace> .
    @prefix promcode: <http://open-services.net/ns/promcode#> .

    @base <http://open-services.net/oslc-promcode/shape/> .

## Project
A project is software development work to achive some business goal.

| Prefixed Name | Occurs | Value-type | Range | Description |
| ------------- | ------ | --------- | ---------- | ---- | ----- | ----------- |
| promcode:typeOfScopeItemSize | Zero-or-one | oslc:Resource | unspecified | typeOfScopeItemSize is a relation between Project and MeasureType. It defines type of size which all the ScopeItems refer to in a project. |
| promcode:unitOfScopeItemSize | Zero-or-one | oslc:Resource | unspecified | unitOfScopeItemSize is a relation between Project and UnitType. It is unit of volume. It defines volume of size which all the ScopeItems refer to in a project. |

    $ Project.ttl (+)
    <Project> a oslc:ResourceShape ;
        dcterms:title "Creation shape of Project"^^rdf:XMLLiteral ;
        oslc:describes promcode:Project ;
        oslc:property
            <Project#typeOfScopeItemSize> ,
            <Project#unitOfScopeItemSize>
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
