# PROMCODE Service Specification

PROMCODE Service is a service to exchange project management data
defined by the PROMCODE domain model specification described in section
3.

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
                                                                  

  Unknown properties and content     MUST                         OSLC services MAY ignore unknown content and OSLC clients MUST preserve unknown content
                                                                  

  Resource Operations                MUST                         OSLC service MUST support resource operations defined by [LDP](#bib-LDP)
                                                                  

  Resource Paging                    MAY                          OSLC services MAY provide paging for resources defined by Linked Data Platform Paging 1.0 [LDPPaging](#bib-LDPPaging)
                                                                  

  Delegated UI Dialogs               MAY                          OSLC Services MAY offer delegated UI dialogs (creation and selection) 
                                                                  

  UI Preview                         MAY                          OSLC Services MAY offer UI previews for resources that may be referenced by other resources. UI preview is defined by [OSLCPreview3](#bib-OSLCPreview3)
                                                                  

  HTTP Basic Authentication          MAY                          OSLC Services MAY support Basic Authentication and SHOULD only do so only over HTTPS
                                                                  

  OAuth Authentication               MAY                          OSLC Services MAY support OAuth and can indicate the required OAuth URLs via the service provider resource.
                                                                  

  Error Responses                    MAY                          OSLC Services MAY provide error responses using Core defined error formats [OSLCVocab3](#bib-OSLCVocab3).
                                                                  

  Turtle Representations             MUST                         OSLC services MUST provide a Turtle representations for HTTP GET requests and SHOULD support Turtle representations on POST and PUT requests.
                                                                  

  JSON-LD Representations            MUST                         OSLC services MUST provide a JSON-LD representation for HTTP GET, POST and PUT requests

  XML Representations                MAY                          OSLC services MAY provide a XML representation for HTTP GET, POST and PUT requests

  HTML Representations               MAY                          OSLC services MAY provide HTML representations for HTTP GET requests
                                                                  
  ---------------------------------- ---------------------------- ----------------------------------------------------------------------------------------------------------------------------------------------------------------------

## Specification Versioning

Service providers that support the resource formats and services in this
specification MUST use HTTP response header of OSLC-Core-Version with a
value of 3.0. Consumers MAY request formats and services defined in this
document by providing a HTTP request header of OSLC-Core-Version with
value of 3.0. 

## Namespaces

In addition to the namespace URIs and namespace prefixes oslc, rdf,
dcterms and foaf defined in the Core Specification, PROMCODE defines the
namespace URI of http://open-services.net/ns/promcode\# with a preferred
namespace prefix oslc\_promcode.

## PROMCODE LDP Containers

OSLC PROMCODE service providers **MUST** provide set of LDP containers.
The diagram below illustrates the PROMCODE LDP containers and relationshops
with PROMCODE resources.

<figure id="fig-containers">
<img src="img/containers.png" width="80%"/>
<figcaption>`PROMCODE LDP Containers`</figcaption>
</figure>

Black boxes are PROMCODE resources and orange boxes are PROMCODE LDP containers.

All PROMCODE LDP containers **MUST** be a [LDP Basic Contaiener](http://www.w3.org/TR/ldp/#ldpbc).

### Project Container Resource

OSLC PROMCODE service providers **MUST** provide a 
[Project Container Resource](#Project_Container_Resource) that can be 
retrieved at a implementation dependent URI.

The Project Container resource **MUST** be a [LDP Basic Contaiener](http://www.w3.org/TR/ldp/#ldpbc) for [Project](#project-1) resource.

### Creation of Resources

OSLC PROMCODE consumers can create a PROMCODE resource through a corresponding PROMCODE LDP container.
For example, [Plan](#plan-1) resource can be created by sending an HTTP POST resuest to a PlanContainer resource. 
The behaviors are described in [LDP](#bib-LDP).


### Query Capabilities

OSLC PROMCODE service providers **MAY** provide query capabilities.

OSLC PROMCODE service providers **MAY** include the target URI of a 
Link: <query-URI>; rel="http://open-services.net/ns/core#queryType"
header on an HTTP response to a Project Container resource.

~~~~~{.example}
Link: <http://example.com/promcode/sparql>; rel="http://open-services.net/ns/core#queryType" 
~~~~~
