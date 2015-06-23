# PROMCODE Service Specification

PROMCODE services are a set of services to exchange project management data
defined by the PROMCODE resource definitions described in section
5.

This section defines service interfaces which PROMCODE service providers
**MUST**, **SHOULD**, or **MAY** support.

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
                                                                  

  Unknown properties and content     MUST                         PROMCODE service providers MAY ignore unknown content and OSLC clients MUST preserve unknown content
                                                                  

  Resource Operations                MUST                         PROMCODE service providers MUST support resource operations defined by [LDP](#bib-LDP)
                                                                  

  Resource Paging                    MAY                          PROMCODE service providers MAY provide paging for resources defined by Linked Data Platform Paging 1.0 [LDPPaging](#bib-LDPPaging)
                                                                  

  Delegated UI Dialogs               MAY                          PROMCODE service providers MAY offer delegated UI dialogs (creation and selection) 
                                                                  

  UI Preview                         MAY                          PROMCODE service providers MAY offer UI previews for resources that may be referenced by other resources. UI preview is defined by [OSLCPreview3](#bib-OSLCPreview3)
                                                                  

  HTTP Basic Authentication          MAY                          PROMCODE service providers MAY support Basic Authentication and SHOULD only do so only over HTTPS
                                                                  

  OAuth Authentication               MAY                          PROMCODE service providers MAY support OAuth and can indicate the required OAuth URLs via the service provider resource.
                                                                  

  Error Responses                    MAY                          PROMCODE service providers MAY provide error responses using Core defined error formats [OSLCVocab3](#bib-OSLCVocab3).
                                                                  

  Turtle Representations             MUST                         PROMCODE service providers MUST provide a Turtle representations for HTTP GET requests and SHOULD support Turtle representations on POST and PUT requests.
                                                                  

  JSON-LD Representations            MUST                         PROMCODE service providers MUST provide a JSON-LD representation for HTTP GET, POST and PUT requests

  XML Representations                MAY                          PROMCODE service providers MAY provide a XML representation for HTTP GET, POST and PUT requests

  HTML Representations               MAY                          PROMCODE service providers MAY provide HTML representations for HTTP GET requests
                                                                  
  ---------------------------------- ---------------------------- ----------------------------------------------------------------------------------------------------------------------------------------------------------------------

## Specification Versioning

PROMCODE service providers that support the resource formats and services in this
specification MUST use HTTP response header of OSLC-PROMCODE-Version with a
value of 1.0. Consumers MAY request formats and services defined in this
document by providing a HTTP request header of OSLC-PROMCODE-Version with
value of 1.0. 

## Namespaces

In addition to the namespace URIs and namespace prefixes oslc, rdf,
dcterms and foaf defined in the Core Specification, PROMCODE defines the
namespace URI of http://open-services.net/ns/promcode\# with a preferred
namespace prefix oslc\_promcode. 
Prefix promcode is used in this specification.

## PROMCODE LDP Containers

PROMCODE service providers **MUST** provide set of LDP containers.
The diagram below illustrates the PROMCODE LDP containers and relationshops
with PROMCODE resources.

<figure id="fig-containers">
<img src="img/containers.png" width="80%"/>
<figcaption>`PROMCODE LDP Containers`</figcaption>
</figure>

Black boxes are PROMCODE resources, orange boxes are PROMCODE LDP containers, and lightblue boxes are inline resources.

All PROMCODE LDP containers **MUST** be a [LDP Basic Container](http://www.w3.org/TR/ldp/#ldpbc).

### Project Container Resource

PROMCODE service providers **MUST** provide a 
[Project Container Resource](#Project_Container_Resource) that can be 
retrieved at a implementation dependent URI.

The Project Container resource **MUST** be a [LDP Basic Contaiener](http://www.w3.org/TR/ldp/#ldpbc) for [Project](#project-1) resource.

### Resource Operations

PROMCODE service providers MUST support resource operations defined by [LDP](#bib-LDP). 
This section describes some notable behaviors.

#### Create Resources

PROMCODE consumers can create a PROMCODE resource through a corresponding PROMCODE LDP container.
For example, [Plan](#plan-1) resource can be created by sending an HTTP POST resuest to a PlanContainer resource. 
The detailed behaviors are described in [LDP](#bib-LDP).

To create Target and Measure resources, create an Artifact in RDF which has a Target and associated Measures, then submit HTTP POST request to ManagedItemContainer.

PlanContainer, ReportContainer, ManagedItemContainer, RiskCollectionContainer, and IssueCollectionContainer resources are created implicitly when a Project resource is created.
A MeasurementContainer resource is created implicitly when an Artifact resource is created.

#### Update Resources

PROMCODE service provider may support HTTP PUT or HTTP PATCH method to update resources. The detailed behaviors are described in [LDP](#bib-LDP).

Because Target and Measure are inline resources, to update a Target resource in an Artifact resource and Measure resources in the Target resource, update the Artifact resource which has the Target resource by using HTTP PUT or PATCH method. 
To update Measure resources in a Measurement resource, update the Measurement resource by using HTTP PUT or PATCH method.

#### Delete Resources

PROMCODE service provider may support HTTP DELETE method to delete resources. The detailed behaviors are described in [LDP](#bib-LDP).

Because Target and Measure are inline resources, deleting an Artifact resource or a Measurement resource results in deleting Target and Measure resources implicitly. 

PlanContainer, ReportContainer, ManagedItemContainer, RiskCollectionContainer, and IssueCollectionContainer resources are deleted implicitly when the Project resource which has the resources is deleted.
A MeasurementContainer resource is deleted implicitly when the Artifact resource which has the MeasurementContainer resource is deleted.


### Query Capabilities

PROMCODE LDP containers **MAY** provide query capabilities.

PROMCODE LDP containers **MAY** include the target URI of a 
Link: <query-URI>; rel="http://open-services.net/ns/core#queryType"
header on an HTTP response to a PROMCODE LDP container resource.

~~~~~{.example}
Link: <http://example.com/promcode/query>; rel="oslcQuery" ,
~~~~~

~~~~~{.example}
Link: <http://example.com/promcode/sparql>; rel="http://open-services.net/ns/core#queryCapability"; type="http://www.w3.org/TR/sparql11-query/" 
~~~~~
