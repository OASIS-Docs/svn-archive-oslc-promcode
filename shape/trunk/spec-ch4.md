# PROMCODE Service Specification

PROMCODE services are the services that can be used to exchange project management data
defined by the PROMCODE resource definitions to be given in Chapter 6.

 <p class="conformance" strength="MUST, SHOULD"> 
The PROMCODE specification is based on OSLC Core 3.0 [[!OSLCCore3]].
PROMCODE servers and clients MUST be compliant with both the
[[!OSLCCore3]] specification and the PROMCODE specification, 
and SHOULD follow all the guidelines and recommendations in both of these specifications.
</p>


The following sections describe further restrictions and guidance on the requirements of [[!OSLCCore3]]. 

## Namespaces

As defined in [RDF Namespaces](#rdf-namespaces), PROMCODE defines the
namespace URI of `http://open-services.net/ns/promcode#` with a preferred
namespace prefix `oslc_promcode`. Also, the common URL prefixes given there are used when they are needed.

## Service Discovery

There are two approaches described in the OSLC Core Version 3.0 Discovery specification [[!OSLCCore3-Discovery]]. 

 <p class="conformance" strength="MUST"> 
An implementation of the PROMCODE server MUST support one of two approaches for resource and service discovery as described in OSLC Core 3.0 [[!OSLCCore3]], namely the dynamic incremental discovery which utilizes LDP containers [[!LDP]], 
and the static up-front discovery which is compatible with [[!OSLCCore2]].
</p>

### Root Resource

 <p class="conformance" strength="MUST"> 
If the implementation uses the dynamic incremental discovery, it MUST provide a 
[ProjectContainer](#projectcontainer) resource as a root resource. The [ProjectContainer] resource MUST be an [LDP Container](http://www.w3.org/TR/ldp/#ldpc) for [Project](#project-1) resources. 
</p>

 <p class="conformance" strength="MUST, SHOULD"> 
If the implementation uses the static up-front discovery, it MUST provide service provider catalog as a root resource that has its `oslc:domain` property set as `http://open-services.net/ns/promcode#`.
The root resource, in this case, SHOULD be accessible at an implementation dependent URI.
</p>

### PROMCODE LDP Containers

 <p class="conformance" strength="MUST"> 
When the implementation uses the dynamic incremental discovery, it MUST provide a LDP container for each domain resource it supports. 
</p>

The diagram below illustrates the PROMCODE LDP containers and relationships with other PROMCODE resources.

<figure id="fig-containers">
<img src="img/containers.png" width="100%"/>
<figcaption>PROMCODE LDP Containers</figcaption>
</figure>

Black boxes are domain resources and orange boxes are LDP container resources.

Chapter 6 gives definitions of all these resources using resource shapes. In addition to these resource shapes, there are two additional resource shape definitions: [ManagedItem](#manageditem) and [ManagedItemCollection](#manageditemcollection). These are used only as resource shapes that abstract common properties of other resource shapes.  Therefore, Fig. 7 does not contain these "abstract" resources.

All PROMCODE LDP containers MUST be [LDP Basic Containers](http://www.w3.org/TR/ldp/#ldpbc).


### Discovery

_This section is non-normative._

Steps with dynamic incremental discovery proceed as follows. 
A PROMCODE client sends an HTTP request to a PROMCODE server to access the [ProjectContainer], the top-level resource the server manages. 
After getting a list of [Project] resources from the container, it can select the [Project] resource of interest. 
Then, the client can determine if there is a link from the [Project] resource to each of container resources as in <a href="#fig-containers"></a>. 
If a link to a container exists, resources created by the container are supported by the server. 
If not, the resources are not supported. 
Once the existence of each container is assured, the client can send an HTTP OPTIONS message to the container to get a list of all the services supported by the container. Similarly, once a domain resource is created, the client can send an HTTP OPTIONS message to the resource to get a list of all the services supported by the resource. In this way, a PROMCODE client communicates with a PROMCODE server to get the information on all the resource types the server supports and all the services supported for each of such resource types.

The static up-front discovery is done as described in OSLC Core 2.0 [[!OSLCCore2]].

## Resource Operations

This section describes frequently used resource operations.

### Create Resources

<p class="conformance" strength="MAY"> 
A PROMCODE client MAY create a PROMCODE domain resource by requesting a POST operation to a PROMCODE LDP container if the implementation uses the dynamic incremental discovery or by using a creation factory if it uses the static up-front discovery. 
</p>

For example, a [Plan](#plan-1) resource may be created by sending an HTTP POST request to the [PlanContainer](#plancontainer) resource or to an URL of creation factory for [Plan] resource advertised in Service resource. 

<p class="conformance" strength="MAY"> 
Alternatively, creation of a domain resource MAY be done outside of the PROMCODE framework, i.e., by using existing project management tool that creates a new resource and makes it visible to the PROMCODE framework.
</p>

For example, a project manager may create a new project management data such as a project plan using existing tool and the data created is stored into a server which acts as a PROMCODE server, supporting the data to be accessible as a PROMCODE [Plan](#plan-1) resource.

In a PROMCODE server which supports the dynamic incremental discovery,
the container resources for domain resources the server supports, i.e., a subset of [PlanContainer](#plancontainer), [ReportContainer](#reportcontainer), [ScopeItemContainer](#scopeitemcontainer), [WorkItemContainer](#workitemcontainer), [ArtifactContainer](#artifactcontainer), [MeasureContainer](#measurecontainer), [MeasurementContainer](#measurementcontainer), [RiskContainer](#riskcontainer), [IssueContainer](#issuecontainer), [RiskCollectionContainer](#riskcollectioncontainer), and [IssueCollectionContainer](#issuecollectioncontainer)  are created implicitly before the containers are used by the PROMCODE server and/or the PROMCODE client. 

### Get Resources

 <p class="conformance" strength="MUST"> 
A PROMCODE server MUST support the HTTP GET method to obtain the representation of a resource it supports. The detailed behavior of the GET method is described in [[!LDP]].
</p>


### Update Resources

 <p class="conformance" strength="MAY"> 
A PROMCODE server MAY support the HTTP PUT method or the HTTP PATCH method to update resources. The detailed behavior of the PUT and PATCH methods is described in [[!LDP]].
</p>


### Delete Resources

 <p class="conformance" strength="MAY"> 
A PROMCODE server MAY support the HTTP DELETE method to delete resources. The detailed behavior of the DELETE method is described in [[!LDP]].
</p>


The Container resources [PlanContainer], [ReportContainer], [MeasureContainer], [MeasurementContainer],   [ScopeItemContainer], [WorkItemContainer], [ArtifactContainer], [RiskContainer], [IssueContainer], [RiskCollectionContainer], and [IssueCollectionContainer] are deleted implicitly when the [Project] resource is deleted.

## Query Capabilities

 <p class="conformance" strength="SHOULD"> 
PROMCODE Servers SHOULD support query capabilities, as defined by [[!OSLCCore3]]. Servers SHOULD also provide oslc:ResourceShape on oslc:QueryCapability resources as defined by [[!OSLC-Shapes]]. 
</p>

