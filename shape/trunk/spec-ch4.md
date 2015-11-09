# PROMCODE Service Specification

PROMCODE services are a set of services to exchange project management data
defined by the PROMCODE resource definitions described in section
5.

This section defines service interfaces which PROMCODE service providers
**MUST**, **SHOULD**, or **MAY** support.

## Compliance

This specification is based on OSLC Core 3.0 [OSLCCore3](#bib-OSLCCore3).
PROMCODE consumers and service providers MUST be compliant with both the
[OSLCCore3](#bib-OSLCCore3) specification and this PROMCODE specification, 
and SHOULD follow all the guidelines and recommendations in both these specifications. 

Note that this specification further restricts some of the requirements for [OSLCCore3](#bib-OSLCCore3). 
See further sections in this specification or the [OSLCCore3](#bib-OSLCCore3) 
to get further details on each of these requirements.

----------------------------------------------------------------------------------------------------------------------------------------------------------------------

## Specification Versioning

PROMCODE service providers that support the resource formats and services in this
specification MUST use HTTP response header of OSLC-PROMCODE-Version with a
value of 1.0. Consumers MAY request formats and services defined in this
document by providing a HTTP request header of OSLC-PROMCODE-Version with
value of 1.0. 

## Namespaces

In addition to the namespace URIs and namespace prefixes oslc, rdf,
dcterms and foaf defined in the [OSLCCore3](#bib-OSLCCore3), PROMCODE defines the
namespace URI of http://open-services.net/ns/promcode\# with a preferred
namespace prefix oslc\_promcode. 
Prefix promcode is used in this specification.

## Service Discovery

There are two approaches described in OSLC Discovery 3.0 specification. 
PROMCODE service providers **SHOULD** support Dynamic Incremental discovery approach which is based on [LDP](#bib-LDP), 
and **MAY** support Static Up-Front discovery approach which is compatible with [OSLCCore2](#bib-OSLCCore2).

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
For example, [Plan](#plan-1) resource can be created by sending an HTTP POST request to a PlanContainer resource. 
The detailed behaviors are described in [LDP](#bib-LDP).

To create Measure resources, create an Artifact or Measurement in RDF which has Measures, then submit HTTP POST request to ManagedItemContainer or MeasurementContainer.

PlanContainer, ReportContainer, ManagedItemContainer, RiskCollectionContainer, and IssueCollectionContainer resources are created implicitly when a Project resource is created.
A MeasurementContainer resource is created implicitly when an Artifact resource is created.

#### Update Resources

PROMCODE service provider may support HTTP PUT or HTTP PATCH method to update resources. The detailed behaviors are described in [LDP](#bib-LDP).

Because Measure is an inline resource, to update a Measure resource in a Artifact resource, update the Artifact resource by using HTTP PUT or PATCH method. 
To update a Measure resource in a Measurement resource, update the Measurement resource by using HTTP PUT or PATCH method.

#### Delete Resources

PROMCODE service provider may support HTTP DELETE method to delete resources. The detailed behaviors are described in [LDP](#bib-LDP).

Because Measure is an inline resource, deleting an Artifact resource or a Measurement resource results in deleting Measure resources implicitly. 

PlanContainer, ReportContainer, ManagedItemContainer, RiskCollectionContainer, and IssueCollectionContainer resources are deleted implicitly when the Project resource which has the resources is deleted.
A MeasurementContainer resource is deleted implicitly when the Artifact resource which has the MeasurementContainer resource is deleted.


### Query Capabilities

PROMCODE LDP containers **MAY** include the target URI of a 
Link: <query-URI>; rel="http://open-services.net/ns/core#queryCapability"
header on an HTTP response to a PROMCODE LDP container resource.

~~~~~{.example}
Link: <http://example.com/promcode/query>; rel="http://open-services.net/ns/core#queryCapability"; type="oslcQuery" ,
~~~~~

~~~~~{.example}
Link: <http://example.com/promcode/sparql>; rel="http://open-services.net/ns/core#queryCapability"; type="http://www.w3.org/TR/sparql11-query/" 
~~~~~
