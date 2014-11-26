## Conventions
In this section, Resource Shape is represented in RDF+Turtl format. The following common URI prefixes are used throughout this section.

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

    $ Report.ttl (+)
        <Report> a oslc:ResourceShape ;
            dcterms:title "Creation shape of Report"^^rdf:XMLLiteral ;
            oslc:describes promcode:Report ;
            ext:extendsShape <ManagedItemCollection>
            .
