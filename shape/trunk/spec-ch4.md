# PROMCODE Service Specification

PROMCODE Service is a service to exchange project management data
defined by the PROMCODE domain model specification described in section
3.

This section defines a set of HTTP-based RESTful interfaces in terms of
HTTP methods: GET, POST, PUT and DELETE, HTTP response codes, content
type handling and resource formats.

## Compliance

This specification is based on OSLC Core Specification Version 3.0.
PROMCODE consumers and service providers MUST be compliant with both the
core specification and this PROMCODE specification, and SHOULD follow
all the guidelines and recommendations in both these specifications. The
following table summarizes the requirements from OSLC Core Specification
as well as some additional ones specific to PROMCODE. Note that this
specification further restricts some of the requirements for OSLC Core
Specification. See further sections in this specification or the OSLC
Core Specification to get further details on each of these requirements.

  ---------------------------------- ---------------------------- ----------------------------------------------------------------------------------------------------------------------------------------------------------------------
  [**Requirement**](#sorted_table)   [**Level**](#sorted_table)   [**Meaning**](#sorted_table)
                                                                  

  Unknown properties and content     MAY/MUST                     OSLC services MAY ignore unknown content and OSLC clients MUST preserve unknown content
                                                                  

  Resource Operations                MUST                         OSLC service MUST support resource operations via standard HTTP operations
                                                                  

  Resource Paging                    MAY                          OSLC services MAY provide paging for resources but only when specifically requested by service consumer.
                                                                  

  Partial Resource Representations   MUST/MAY                     OSLC services MUST support request for a subset of a resource's properties via the oslc.properties URL parameter retrieval via HTTP GET and MAY support via HTTP PUT
                                                                  

  Partial Update                     MAY                          OSLC services MAY support partial update of resources using patch semantics
                                                                  

  Service Provider Resources         MAY/MUST                     OSLC service providers MAY provide a Service Provider Catalog and MUST provide a Service Provider resource
                                                                  

  Creation Factories                 MAY                          OSLC service providers MAY provide creation factory resource for PROMCODE resource.
                                                                  

  Query Capabilities                 MUST                         OSLC service providers MUST provide query capabilities to enable clients to query for resources
                                                                  

  Query Syntax                       MUST                         OSLC query capabilities MUST support the OSLC Core Query Syntax and MAY use other query syntax
                                                                  

  Delegated UI Dialogs               MAY                          OSLC Services MAY offer delegated UI dialogs (creation and selection) specified via service provider resource
                                                                  

  UI Preview                         MAY                          OSLC Services MAY offer UI previews for resources that may be referenced by other resources
                                                                  

  HTTP Basic Authentication          MAY                          OSLC Services MAY support Basic Authentication and SHOULD only do so only over HTTPS
                                                                  

  OAuth Authentication               MAY                          OSLC Services MAY support OAuth and can indicate the required OAuth URLs via the service provider resource.
                                                                  

  Error Responses                    MAY                          OSLC Services MAY provide error responses using Core defined error formats.
                                                                  

  RDF/XML Representations            MUST/ SHOULD                 OSLC services MUST provide an RDF/XML representations for HTTP GET requests and SHOULD support RDF/XML representations on POST and PUT requests.
                                                                  

  XML Representations                MAY                          OSLC services MAY provide a XML representation for HTTP GET, POST and PUT requests that conform to the OSLC Core Guidelines for XML
                                                                  

  JSON Representations               MAY                          OSLC services MAY provide a XML representation for HTTP GET, POST and PUT requests that conform to the OSLC Core Guidelines for JSON
                                                                  

  HTML Representations               MAY                          OSLC services MAY provide HTML representations for HTTP GET requests
                                                                  
  ---------------------------------- ---------------------------- ----------------------------------------------------------------------------------------------------------------------------------------------------------------------

## Specification Versioning

See OSLC Core Specification Versioning section.

Service providers that support the resource formats and services in this
specification MUST use HTTP response header of OSLC-Core-Version with a
value of 3.0. Consumers MAY request formats and services defined in this
document by providing a HTTP request header of OSLC-Core-Version with
value of 3.0. See section below on Version Compatibility with OSLC
PROMCODE 1.0 Specifications.

## Namespaces

In addition to the namespace URIs and namespace prefixes oslc, rdf,
dcterms and foaf defined in the Core Specification, PROMCODE defines the
namespace URI of http://open-services.net/ns/promcode\# with a preferred
namespace prefix oslc\_promcode.

## Resource Formats

In addition to the requirements for OSLC Core Resource Formats section,
this section outlines further refinements and restrictions.

For HTTP GET requests on all PROMCODE and OSLC Core defined resource
types,

1. PROMCODE Providers MUST provide RDF/XML representations.
1. PROMCODE Consumers requesting RDF/XML SHOULD be prepared for any
    valid RDF/XML document.

For HTTP PUT/POST requests on all PROMCODE and OSLC Core defined
resource types,

1.  PROMCODE Providers MAY accept RDF/XML representations. PROMCODE
    Providers accepting RDF/XML SHOULD be prepared for any valid RDF/XML
    document.

For HTTP GET response formats for Query requests,

1.  PROMCODE Providers MUST provide RDF/XML representations.
1.  When PROMCODE Consumers request:
	- application/rdf+xml: PROMCODE Providers MUST respond with RDF/XML representation without restrictions.
	- application/json: PROMCODE Providers MAY respond with JSON representation as defined in the OSLC Core Representations Guidance.
	- application/xml: PROMCODE Provider MAY respond with OSLC-defined abbreviated XML representation as defined in the OSLC Core Representations Guidance

See Query Capabilities for additional information when Resource Shapes affect representation.

### Content Negotiation

**NEEDS UPDATE**: Resource formats are expected to change. Remove this
section and defer to OSLC Core?

OSLC Core Guidance clearly points to RDF representations (and
specifically RDF/XML) as a convention that all OSLC Provider
implementations minimally provide and accept. OSLC PROMCODE Provider
implementations are strongly encouraged to adopt this convention. Future
versions of this specification are expected to require RDF
representations for all operations and relax requirements for
specialized XML representations.

**RDF/XML Representation**
: identified by the application/rdf+xml
content type. No additional guidance is given. The OSLC Core describes
an algorithm for generating consistent formats that are used as examples
only.

**XML Representation**
: identified by the application/xml content type.
Format representation rules are outlined in [OSLC Core Resource Formats
section](http://open-services.net/bin/view/Main/OSLCCoreSpecAppendixRepresentations)

**JSON Representation**
: identified by the application/json content
type. Format representation rules are outlined in [OSLC Core Resource
Formats
section](http://open-services.net/bin/view/Main/OSLCCoreSpecAppendixRepresentations).

## Authentication

**NEEDS UPDATE**: Adopt authentication requirements and recommendations from
OSLC Core 3.0.

See [OSLC Core Authentication section](#Authentication). In addition to
the OSLC Core authentication requirements, OSLC PROMCODE services
providers **SHOULD** support OAuth.

## Error Responses

See [OSLC Core Error Responses section](#Error_Responses). OSLC PROMCODE
puts no additional constraints on error responses.

## Pagination

OSLC PROMCODE service providers ***SHOULD*** support pagination of query
results and ***MAY*** support pagination of a single resource's
properties as defined by the OSLC Core Specification.

## Requesting and Updating Properties

### Requesting a Subset of Properties

A client MAY request a subset of a resource's properties as well as
properties from a referenced resource. In order to support this behavior
a service provider MUST support the oslc.properties and oslc.prefix URL
parameter on a HTTP GET request on individual resource request or a
collection of resources by query. If the oslc.properties parameter is
omitted on the request, then all resource properties MUST be provided in
the response.

### Updating a Subset of Properties

**NEEDS UPDATE**: Adopt partial update (PATCH) from W3C LDP.

A client MAY request that a subset of a resource's properties be updated
by identifying those properties to be modified using the oslc.properties
URL parameter on a HTTP PUT request.

If the parameter oslc.properties contains a valid resource property on
the request that is not provided in the content, the server MUST set the
resource's property to a null or empty value. If the parameter
oslc.properties contains an invalid resource property, then a 409
Conflict MUST be returned.

### Updating Multi-Valued Properties

For multi-valued properties that contain a large number of values, it
may be difficult and inefficient to add or remove property values. OSLC
Service Providers **SHOULD** provide support for a partial update of the
multi-valued properties as defined by [OSLC Core Partial
Update](http://open-services.net/bin/view/Main/OslcCorePartialUpdate).

## Labels for Relationships

PROMCODE relationships to other resources are represented by RDF
properties. Instances of a relationship - often called links - are RDF
triples whose predicate is the property, and whose value (aka object) is
the URI of target resource. When a PROMCODE link is to be presented in a
user interface, it may be helpful to display an informative and useful
textual label instead of or in addition to the URI. It is recommended to
use either a property from the target resource such as dcterms:title or
retrieve a label for presentation by retrieving the target resource's
[OSLCUIPreview](http://open-services.net/bin/view/Main/http:/open-services.net/bin/view/Main/OslcCoreUiPreview).
In the case where a relationship (a triple) requires a unique label that
is not available from the target resource, only then OSLC PROMCODE
providers **MAY** support a dcterms:title link property in PROMCODE
resource representations, using the anchor approach outlined in the OSLC
Core Links Guidance.

## Service Provider Capabilities

### Service Provider Resources

OSLC PROMCODE service providers **MUST** provide a [Service Provider
Resource](#Service_Provider_Resources) that can be retrieved at a
implementation dependent URI.

OSLC PROMCODE service providers **MAY** provide a [Service Provider
Catalog Resource](#Service_Provider_Catalog_Resources) that can be
retrieved at a implementation dependent URI.

OSLC PROMCODE service providers **MAY** provide a oslc:serviceProvider
property for their defined resources that will be the URI to a [Service
Provider Resource](#Service_Provider_Resources).

OSLC PROMCODE service providers ***MUST*** supply a value of
http://open-services.net/ns/promcode\# for the property oslc:domain on
either oslc:Service or oslc:ServiceProviderCatalog resources.

### Creation Factories

OSLC PROMCODE service providers **MAY** support [Creation
Factories](#Creation_Factories) and list them in the Service Provider
Resource as defined by OSLC Core.

OSLC PROMCODE service providers **MAY** support [Resource Shapes for
Creation Factories](#Resource_Shapes) as defined in [OSLC Core
Specification](#Resource_Shapes)

### Query Capabilities

**NEEDS UPDATE**: Decide what to do for query in 3.0.

OSLC PROMCODE service providers **MUST** support the [Query
Capabilities](#Query_Capabilities) as defined by OSLC Core. OSLC
PROMCODE service providers **SHOULD** support [Resource Shapes for Query
Capability](#Resource_Shapes) as defined in [OSLC Core
Specification](#Resource_Shapes)

The Query Capability MUST support these parameters:

- oslc.where
- oslc.select
- oslc.properties
- oslc.prefix

If shape information is NOT present with the Query Capability, service
providers SHOULD use these default properties to contain the result: \*
For RDF/XML and XML, use rdf:Description and rdfs:member as defined in
OSLC Core RDF/XML Examples \* For JSON, the query results are contained
within oslc:results array. See OSLC Core Representation Guidance for
JSON

### Delegated UIs

OSLC PROMCODE service providers **MAY** support the selection and
creation of resources by delegated web-based user interface dialogs
[Delegated UIs](#Delegated_User_Interface_Dialogs) as defined by OSLC
Core.

OSLC PROMCODE service providers **MAY** support the pre-filling of
creation dialogs based on the definition at [Delegated
UIs](#Delegated_User_Interface_Dialogs).
