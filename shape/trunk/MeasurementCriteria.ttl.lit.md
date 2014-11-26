## Conventions
In this section, Resource Shape is represented in RDF+Turtl format. The following common URI prefixes are used throughout this section.

    $ MeasurementCriteria.ttl
    @prefix rdf: <http://www.w3.org/1999/02/22-rdf-syntax-ns#> .
    @prefix dcterms: <http://purl.org/dc/terms/> .
    @prefix xsd: <http://www.w3.org/2001/XMLSchema#> .
    @prefix oslc: <http://open-services.net/ns/core#> .
    @prefix ext: <http://ww.w3.org/TODO:extendsShapeNameSpace> .
    @prefix promcode: <http://open-services.net/ns/promcode#> .

    @base <http://open-services.net/oslc-promcode/shape/> .

## MeasurementCriteria

A measurement criterion is value which an artifact should be achieved by a supplier until the project completes.

| Prefixed Name | Occurs | Value-type | Range | Description |
| ------------- | ------ | ---------- | ----- | ----------- |
| promcode:definedFor | Exactly-one | oslc:Resource | promcode:Artifact | definedFor is a relation between a MeasurementCriteria and an Artifact. Before project execution, an acquirer and a supplier define a criterion for an artifact. The criterion may relate quality assurance. The supplier makes effort to achieve the criteria until project completion. Some artifact may define no criterion. |
| promcode:determines | Zero-or-many | oslc:Resource | promcode:Measure | determins is a relation between a MeasurementCriteria and Measures. Before project execution, an acquirer and a supplier determine which type of measure should be used. Once selected, the measures are traced until project completion.|

    $ MeasurementCriteria.ttl (+)
    <MeasurementCriteria> a oslc:ResourceShape ;
        dcterms:title "Creation shape of MeasurementCriteria"^^rdf:XMLLiteral ;
        oslc:describes promcode:MeasurementCriteria ;
        oslc:property
    <MeasurementCriteria#definedFor> ,
    <MeasurementCriteria#determines>
        .
        
    <MeasurementCriteria#definedFor> a oslc:Property ;
        oslc:propertyDefinition promcode:definedFor ;
        oslc:name "definedFor" ;
        oslc:occurs oslc:Exactly-one ;
        oslc:valueType oslc:Resource ;
        oslc:range promcode:Artifact ;	
        oslc:valueShape <Artifact> ;
        .
        
    <MeasurementCriteria#determines> a oslc:Property ;
        oslc:propertyDefinition promcode:determines;
        oslc:name "determines";
        oslc:occurs oslc:Zero-or-many;
        oslc:valueType oslc:Resource;
        oslc:range promcode:Measure;
        oslc:valueShape <Measure>
        .
