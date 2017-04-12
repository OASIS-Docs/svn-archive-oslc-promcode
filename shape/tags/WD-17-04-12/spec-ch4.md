# PROMCODE Service Specification

PROMCODE services are a set of services to exchange project management data
defined by the PROMCODE resource definitions described in section
6.

This specification is based on OSLC Core 3.0 [[OSLCCore3]].
PROMCODE servers and clients MUST be compliant with both the
[[OSLCCore3]] specification and this PROMCODE specification, 
and SHOULD follow all the guidelines and recommendations in both these specifications. 

The following sections describe further restriction or guidance for some requirements in [[OSLCCore3]]. 

## Namespaces

In addition to the namespace URIs and namespace prefixes oslc, rdf,
dcterms and foaf defined in the [[OSLCCore3]], PROMCODE defines the
namespace URI of http://open-services.net/ns/promcode\# with a preferred
namespace prefix oslc\_promcode. 
Prefix promcode is used in this specification.

## Service Discovery

There are two approaches described in the OSLC Core Version 3.0 Discovery specification [[OSLC-Discovery-3.0]]. 
PROMCODE servers SHOULD support Dynamic Incremental discovery which is utilizing [[LDP]], 
and MAY support Static Up-Front discovery approach which is compatible with [[OSLCCore2]].

### Root Resource

PROMCODE servers which support Dynamic Incremental discovery MUST provide a 
[Project Container Resource](#projectcontainer) as a root resource. The Project Container resource MUST be an [LDP Basic Container](http://www.w3.org/TR/ldp/#ldpbc) for [Project](#project-1) resource.

PROMCODE servers which support Static Up-Front discovery MUST provide ServiceProviderCatalog as a root resource where an oslc:domain property the value http://open-services.net/ns/promcode\# .

The root resource can be retrieved at an implementation dependent URI.

### PROMCODE LDP Containers

PROMCODE servers which support Dynamic Incremental discovery MUST provide set of LDP containers.
The diagram below illustrates the PROMCODE LDP containers and relationships with PROMCODE resources.

<figure id="fig-containers">
<img src="img/containers.png" width="100%"/>
<figcaption>`PROMCODE LDP Containers`</figcaption>
</figure>

Black boxes are PROMCODE resources, orange boxes are PROMCODE LDP containers, and lightblue box is an inline resource.

All PROMCODE LDP containers MUST be an [LDP Basic Container](http://www.w3.org/TR/ldp/#ldpbc).

### Discovery

_This section is non-normative._

Steps with Dynamic Incremental Discovery proceed as follows. 
A PROMCODE client sends an http request to a PROMCODE server to access the Project Container, the top-level resource the server manages. 
After getting a list of Project resources from the Container, it can select the Project resource of interest. 
Then, the client can determine if each of Container resources to be linked from the Project resource as in Figure 6 (explained in Section 5.4) exists or not. 
If a Container exists, the resource created by the Container is supported by the server. 
If not, the resource is not supported. 
For discovery of Measurement Container, an Artifact resource needs to exist and then, the Container is obtained by following a link from the Artifact resource. 
Once the existence of each Container is assured, the client can send an http OPTIONS message to the Container to get a list of all the services supported for the resource created by the Container. 
In this way, a PROMCODE client communicates with a PROMCODE server to get the information on all the resource types the Server supports and all the services supported for each such resource types.

Discovery for Static Up-Front discovery is done as described in OSLC Core 2.0 [[OSLCCore2]].

## Resource Operations

This section describes some notable behaviors for the resource operations.

### Create Resources

PROMCODE clients can create a PROMCODE resource through a corresponding PROMCODE LDP container if the server supports the Dynamic Incremental discovery or through a corresponding creation factory if the server supports the Static Up-Front discovery.
For example, [Plan](#plan-1) resource can be created by sending an HTTP POST request to a PlanContainer resource or to an URL of creation factory for Plan resource advertized in Service resource. 

To create Measure resources, create an Artifact or Measurement in RDF which has Measures, then submit HTTP POST request.

In a PROMCODE server which supports Dynamic Incremental discovery:

* PlanContainer, ReportContainer, ScopeItemContainer, WorkItemContainer, ArtifactContainer, RiskContainer, IssueContainer, RiskCollectionContainer, and IssueCollectionContainer resources are created implicitly when a Project resource is created.
* A MeasurementContainer resource is created implicitly when an Artifact resource is created.

### Update Resources

PROMCODE servers MAY support HTTP PUT or HTTP PATCH method to update resources. The detailed behaviors are described in [[LDP]].

Because Measure is an inline resource, to update a Measure resource in an Artifact resource, update the Artifact resource by using HTTP PUT or PATCH method. 
To update a Measure resource in a Measurement resource, update the Measurement resource by using HTTP PUT or PATCH method.

### Delete Resources

PROMCODE servers MAY support HTTP DELETE method to delete resources. The detailed behaviors are described in [[LDP]].

Because Measure is an inline resource, deleting an Artifact resource or a Measurement resource results in deleting Measure resources implicitly. 

PlanContainer, ReportContainer, ScopeItemContainer, WorkItemContainer, ArtifactContainer, RiskContainer, IssueContainer, RiskCollectionContainer, and IssueCollectionContainer resources are deleted implicitly when the Project resource which has the resources is deleted.
A MeasurementContainer resource is deleted implicitly when the Artifact resource which has the MeasurementContainer resource is deleted.

## Query Capabilities

PROMCODE LDP containers MAY include the target URI in a Link header with "http://open-services.net/ns/core#queryCapability" as rel attribute 
in an HTTP response for a PROMCODE LDP container resource.

~~~~~{.example title="OSLC Query"}
Link: <http://example.com/promcode/query>; rel="http://open-services.net/ns/core#queryCapability"; type="oslcQuery" ,
~~~~~

~~~~~{.example title="SPARQL Query"}
Link: <http://example.com/promcode/sparql>; rel="http://open-services.net/ns/core#queryCapability"; type="http://www.w3.org/TR/sparql11-query/" 
~~~~~
