# PROMCODE Service Specification

PROMCODE services are the services that can be used to exchange project management data
defined by the PROMCODE resource definitions to be given in Chapter 6.

PROMCODE specification is based on OSLC Core 3.0 [[!OSLCCore3]].
PROMCODE servers and clients MUST be compliant with both the
[[!OSLCCore3]] specification and the PROMCODE specification, 
and SHOULD follow all the guidelines and recommendations in both of these specifications. 

The following sections describe further restrictions and guidance on the requirements of [[!OSLCCore3]]. 

## Namespaces

As defined in [RDF Namespaces](#rdf-namespaces), PROMCODE defines the
namespace URI of `http://open-services.net/ns/promcode#` with a preferred
namespace prefix `oslc_promcode`. Also, the common URL prefixes given there are used when they are needed.

## Service Discovery

There are two approaches described in the OSLC Core Version 3.0 Discovery specification [[!OSLCCore3-Discovery]]. 
A PROMCODE server SHOULD support the dynamic incremental discovery which utilizes LDP containers [[!LDP]], 
and MAY support the static up-front discovery which is compatible with [[!OSLCCore2]].

### Root Resource

A PROMCODE server which supports dynamic incremental discovery MUST provide a 
[ProjectContainer](#projectcontainer) resource as a root resource. The [ProjectContainer] resource MUST be an [LDP basic container](http://www.w3.org/TR/ldp/#ldpbc) for [Project](#project-1) resources.

A PROMCODE server which supports static up-front discovery MUST provide service provider catalog as a root resource that has its `oslc:domain` property set as `http://open-services.net/ns/promcode#`.

The root resource can be retrieved at an implementation dependent URI.

### PROMCODE LDP Containers

A PROMCODE server which supports dynamic incremental discovery MUST provide a set of LDP containers.
The diagram below illustrates the PROMCODE LDP containers and relationships with PROMCODE resources.

<figure id="fig-containers">
<img src="img/containers.png" width="100%"/>
<figcaption>`PROMCODE LDP Containers`</figcaption>
</figure>

Black boxes are PROMCODE resources, orange boxes are PROMCODE LDP containers, and lightblue box is an inline resource.

Chapter 6 gives definitions of all these resources using resource shapes. In addition to these resource shapes, there are two additional resource shape definitions: [ManagedItem](#manageditem) and [ManagedItemCollection](#manageditemcollection). These are used only as resource shapes that abstract common properties of other resource shapes.  Therefore, Fig. 7 does not contain these "abstract" resources.

All PROMCODE LDP containers MUST be an [LDP Basic Container](http://www.w3.org/TR/ldp/#ldpbc).


### Discovery

_This section is non-normative._

Steps with dynamic incremental discovery proceed as follows. 
A PROMCODE client sends an http request to a PROMCODE server to access the [ProjectContainer], the top-level resource the server manages. 
After getting a list of [Project] resources from the container, it can select the [Project] resource of interest. 
Then, the client can determine if there is a link from the [Project] resource to each of container resources as in Figure 6 (explained in Section 5.4). 
If a link to a container exists, resources created by the container are supported by the server. 
If not, the resources are not supported. 
For discovery of [MeasurementContainer](#measurementcontainer), an [Artifact] resource needs to exist and then, the container is obtained by following a link from the [Artifact] resource. 
Once the existence of each container is assured, the client can send an HTTP OPTIONS message to the container to get a list of all the services supported for the resource created by the container. 
In this way, a PROMCODE client communicates with a PROMCODE server to get the information on all the resource types the server supports and all the services supported for each of such resource types.

The static up-front discovery is done as described in OSLC Core 2.0 [[!OSLCCore2]].

## Resource Operations

This section describes frequently used resource operations.

### Create Resources

A PROMCODE client can create a PROMCODE resource through a corresponding PROMCODE LDP container if the server supports the dynamic incremental discovery or through a corresponding creation factory if the server supports the static up-front discovery.
For example, a [Plan](#plan-1) resource can be created by sending an HTTP POST request to the [PlanContainer](#plancontainer) resource or to an URL of creation factory for [Plan] resource advertised in Service resource. 

Creation of a [Measure](#measure) resource is done as part of the creation of an [Artifact] resource or a [Measurement](#measurement) resource as an inline resource. Therefore there is no need to use a container for [Measure] resources.

In a PROMCODE server which supports the dynamic incremental discovery,

* the container resources [PlanContainer](#plancontainer), [ReportContainer](#reportcontainer), [ScopeItemContainer](#scopeitemcontainer), [WorkItemContainer](#workitemcontainer), [ArtifactContainer](#artifactcontainer), [RiskContainer](#riskcontainer), [IssueContainer](#issuecontainer), [RiskCollectionContainer](#riskcollectioncontainer), and [IssueCollectionContainer](#issuecollectioncontainer) are created implicitly when a [Project] resource is created, and
* the [MeasurementContainer](#measurementcontainer) resource is created implicitly when an [Artifact] resource is created.

### Update Resources

A PROMCODE server MAY support HTTP PUT or HTTP PATCH method to update resources. The detailed behavior is described in [[!LDP]].

Because a [Measure](#measure) resource is an inline resource, updating the resource in an [Artifact] resource is done by using HTTP PUT or PATCH method of the [Artifact] resource. Updating a [Measure] resource in a [Measurement] resource is done by using HTTP PUT or PATCH method of the [Measurement] resource. 

### Delete Resources

A PROMCODE server MAY support HTTP DELETE method to delete resources. The detailed behavior is described in [[!LDP]].

Because a [Measure](#measure) resource is an inline resource, deleting an [Artifact] resource or a [Measurement] resource results in deleting the [Measure] resource implicitly. 

The Container resources [PlanContainer], [ReportContainer], [ScopeItemContainer], [WorkItemContainer], [ArtifactContainer], [RiskContainer], [IssueContainer], [RiskCollectionContainer], and [IssueCollectionContainer] are deleted implicitly when the [Project] resource which links to the container resources is deleted.
The [MeasurementContainer] resource is deleted implicitly when the [Artifact] resource which has the [MeasurementContainer] resource is deleted.

## Query Capabilities

A PROMCODE LDP container MAY include the target URI in a Link header with "http://open-services.net/ns/core#queryCapability" as rel attribute 
in an HTTP response for a PROMCODE LDP container resource.

~~~~~{.example title="OSLC Query"}
Link: <http://example.com/promcode/query>; rel="http://open-services.net/ns/core#queryCapability"; type="oslcQuery" ,
~~~~~

~~~~~{.example title="SPARQL Query"}
Link: <http://example.com/promcode/sparql>; rel="http://open-services.net/ns/core#queryCapability"; type="http://www.w3.org/TR/sparql11-query/" 
~~~~~
