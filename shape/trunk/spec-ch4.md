# PROMCODE Service Specification

## Base Requirements

This sections describes the mandatory and optional requirements for an OSLC PROMCODE server.

 <p class="conformance" strength="MUST, SHOULD"> 
The PROMCODE specification is based on OSLC Core 3.0 [[!OSLCCore3]].
PROMCODE servers and clients MUST be compliant with both the
[[!OSLCCore3]] specification and the PROMCODE specification, 
and SHOULD follow all the guidelines and recommendations in both of these specifications.
</p>

 <p class="conformance" strength="MUST, SHOULD"> 
A PROMCODE server MUST implement the domain vocabulary defined in [](#vocabulary-details) of this specification with the exception of two abstract classes `ManagedItem` and `ManagedItemCollection`.
</p>

<!--
-	<p class="conformance" strength="MUST">
A PROMOCODE server is a *standard resource server*, or *standard server* for short, if it  implements Project, ScopeItem, WorkItem, Artifact, Plan, Report, Measure and Measurement resources and properties used in these resources. If the server supports containers, it MUST implement containers for these resources as well as properties that have these containers as their domains or ranges. If the implementation of the server is based on OSLC Core 2 [[!OSLCCore2]], it can exclude containers and properties that have containers as their domains or ranges.

</p>
-	<p class="conformance" strength="MUST">
A PROMOCODE server is a *full server*, if it implements all the resources as well as their properties given in [](#vocabulary-details). If the implementation is based on OSLC Core 2 [[!OSLCCore2]], it can exclude containers and properties that have containers as their domains or ranges. If the server supports containers, it MUST implement all the containers and properties given in [](#vocabulary-details).
</p>
--> 

The following table summarizes the requirements from OSLC Core Specification as well as some additional requirements specific to the PROMCODE specification. Note that this specification further restricts some of the requirements for OSLC Core Specification. See subsequent sections in this specification or the OSLC Core Specification to get further details on each of these requirements.

<table border="1" cellspacing="0" cellpadding="5">
<thead>
<tr>
  <th>Requirement</th>
  <th>Meaning</th>
</tr>
</thead>
<tbody>
<tr>
  <td>Unknown properties and content</td>
  <td class="conformance" strength="MAY"> 
OSLC services <em class="rfc2119" title="MAY">MAY</em> ignore unknown content and OSLC clients <em class="rfc2119" title="MUST">MUST</em> preserve unknown content.
  </td>
</tr>
<tr>
  <td>Resource Operations</td>
  <td class="conformance" strength="MAY">
OSLC service <em class="rfc2119" title="MUST">MUST</em> support resource operations via standard HTTP operations.
  </td>
</tr>
<tr>
  <td>Resource Paging</td>
  <td class="conformance" strength="MAY">
OSLC services <em class="rfc2119" title="MAY">MAY</em> provide paging for resources but only when specifically requested by client.
  </td>
</tr>
<tr>
  <td>Partial Resource Representations</td>
  <td class="conformance" strength="SHOULD">
OSLC services <em class="rfc2119" title="SHOULD">SHOULD</em> support request for a subset of a resource’s properties via the oslc.properties URL parameter retrieval via HTTP GET. 
  </td>
</tr>
<tr>
  <td>Partial Update</td>
  <td class="conformance" strength="MAY">
OSLC services <em class="rfc2119" title="MAY">MAY</em> support partial update of resources using patch semantics and <em class="rfc2119" title="MAY">MAY</em> support via HTTP PUT.
  </td>
</tr>
<tr>
  <td>Discovery</td>
  <td class="conformance" strength="MUST">
OSLC servers <em class="rfc2119" title="MUST">SHOULD</em> support OSLC Core 3.0 Discovery, <em class="rfc2119" title="MAY">MAY</em> provide a ServiceProviderCatalog and <em class="rfc2119" title="SHOULD">SHOULD</em> provide a ServiceProvider resource for Core v2 compatibility.
  </td>
</tr>
<tr>
  <td>Creation Factories</td>
  <td class="conformance" strength="MAY">
OSLC servers <em class="rfc2119" title="MAY">MAY</em> provide LDPC creation factories to enable resource creation of PROMCODE resources via HTTP POST.
  </td>
</tr>
<tr>
  <td>Query Capabilities</td>
  <td class="conformance" strength="SHOULD">
OSLC servers <em class="rfc2119" title="SHOULD">SHOULD</em> provide query capabilities to enable clients to query for resources.
  </td>
</tr>
<tr>
  <td>Query Syntax</td>
  <td class="conformance" strength="SHOULD">
OSLC query capabilities <em class="rfc2119" title="SHOULD">SHOULD</em> support the OSLC Core Query Syntax and <em class="rfc2119" title="MAY">MAY</em> use other query syntax. 
  </td>
</tr>
<tr>
  <td>Delegated UI Dialogs</td>
  <td class="conformance" strength="MAY">
OSLC Services <em class="rfc2119" title="MAY">MAY</em> offer delegated UI dialogs (creation and selections) specified via OSLC Core 3.0 Delegated Dialogs and <em class="rfc2119" title="SHOULD">SHOULD</em> include discovery through a ServiceProvider resource for OSLC v2 compatibility.
  </td>
</tr>
<tr>
  <td>UI Preview</td>
  <td class="conformance" strength="MAY">
OSLC Services <em class="rfc2119" title="MAY">MAY</em> offer UI previews for resources that may be referenced by other resources specified via OSLC Core 3.0 Preview and <em class="rfc2119" title="SHOULD">SHOULD</em> include discovery through a server resource for OSLC v2 compatibility.
  </td>
</tr>
<tr>
  <td>HTTP Basic Authentication</td>
  <td class="conformance" strength="MAY">
OSLC Services <em class="rfc2119" title="MAY">MAY</em> support Basic Auth and should do so only over HTTPS.
  </td>
</tr>
<tr>
  <td>OAuth Authentication</td>
  <td class="conformance" strength="MAY">
OSLC Services <em class="rfc2119" title="MAY">MAY</em> support OAuth and can indicate the required OAuth URLs via the ServiceProviderCatalog or ServiceProvider resources.
  </td>
</tr>
<tr>
  <td>Error Responses</td>
  <td class="conformance" strength="MAY">
OSLC Services <em class="rfc2119" title="MAY">MAY</em> provide error responses using OSLC Core 3.0 defined error formats.
  </td>
</tr>
<tr>
  <td>Turtle Representations</td>
  <td class="conformance" strength="MUST">
OSLC services <em class="rfc2119" title="MUST">MUST</em> provide a Turtle representation for HTTP GET requests and <em class="rfc2119" title="SHOULD">SHOULD</em> support Turtle representations on POST and PUT requests.
  </td>
</tr>
<tr>
  <td>RDF/XML Representations</td>
  <td class="conformance" strength="SHOULD">
OSLC services <em class="rfc2119" title="SHOULD">SHOULD</em> provide an RDF/XML representation for HTTP GET requests and <em class="rfc2119" title="SHOULD">SHOULD</em> support RDF/XML representations on POST and PUT requests.
  </td>
</tr>
<tr>
  <td>XML Representations</td>
  <td class="conformance" strength="SHOULD">
OSLC services <em class="rfc2119" title="SHOULD">SHOULD</em> provide a XML representation for HTTP GET, POST and PUT requests that conform to the Core 2.0 Guidelines for XML.
  </td>
</tr>
<tr>
  <td>JSON Representations</td>
  <td class="conformance" strength="MUST">
OSLC services <em class="rfc2119" title="MUST">MUST</em> provide JSON-LD representations for HTTP GET, POST and PUT requests that conform to the Core Guidelines for JSON-LD.
  </td>
</tr>
<tr>
  <td>HTML Representations</td>
  <td class="conformance" strength="MAY">
OSLC services <em class="rfc2119" title="MAY">MAY</em> provide HTML representations for HTTP GET requests.
  </td>
</tr>
</tbody>
</table>



The following sections describe further restrictions and guidance on the requirements of [[!OSLCCore3]]. 

## Namespaces

As defined in [RDF Namespaces](#rdf-namespaces), PROMCODE defines the
namespace URI of `http://open-services.net/ns/promcode#` with a preferred
namespace prefix `oslc_promcode`. Also, the common URL prefixes given there are used when they are needed.

## Resource Formats

In addition to the requirements for resource representations in [OSLCCore3], this section outlines further refinements and restrictions.

For HTTP GET requests on all PROMCODE and OSLC Core defined resource types,

-	<p class="conformance"> A PROMCODE server MUST provide Turtle and JSON-LD, and SHOULD provide RDF/XML and XML representations. The XML and JSON representations SHOULD follow the guidelines outlined in the OSLC Core Representations Guidance to maintain compatibility with [OSLCCore2].</p>
-	<p class="conformance"> A PROMCODE client requesting RDF/XML SHOULD be prepared for any valid RDF/XML document. A PROMCODE client requesting XML SHOULD be prepared for representations that follow the guidelines outlined in the OSLC Core Representations Guidance.</p> 
-	<p class="conformance"> A PROMCODE server SHOULD support an [X]HTML representation and a user interface (UI) preview as defined by UI Preview Guidance.</p>
	

For HTTP PUT/POST requests for the PROMCODE resources that support the requests:
	
-	<p class="conformance">A PROMCODE server MUST accept Turtle and JSON-LD representations and SHOULD accept RDF/XML and XML representations. A PROMCODE server accepting RDF/XML SHOULD be prepared for any valid RDF/XML document. For XML A PROMCODE server SHOULD be prepared for representations that follow the guidelines outlined in the OSLC Core Representations Guidance.</p>
		
For HTTP GET response formats for Query requests,

-	<p class="conformance">A PROMCODE server MUST provide Turtle and JSON-LD, SHOULD provide RDF/XML and XML, and MAY provide Atom Syndication Format XML representations.</p>

 <div class="conformance" 
  <p>When A PROMCODE client request:</p>

	
-	<code>text/turtle</code> A PROMCODE server <em class="rfc2119" title="MUST">MUST</em> respond with Turtle representation.
-	<code>application/ld+json</code> A PROMCODE server <em class="rfc2119" title="MUST">MUST</em> respond with JSON-LD representation.
-	<code>application/rdf+xml</code> A PROMCODE server <em class="rfc2119" title="SHOULD">SHOULD</em> respond with RDF/XML representation without restrictions.
-	<code>application/xml</code> A PROMCODE server <em class="rfc2119" title="SHOULD">SHOULD</em> respond with OSLC-defined abbreviated XML representation as defined in the <a href="http://open-services.net/bin/view/Main/OSLCCoreSpecAppendixRepresentations">OSLC Core Representations Guidance</a>.
-	<code>application/atom+xml</code> A PROMCODE server <em class="rfc2119" title="SHOULD">SHOULD</em> respond with Atom Syndication FOrmat XML representation as defined in the <a href="http://open-services.net/bin/view/Main/OSLCCoreSpecAppendixRepresentations">OSLC Core Representations Guidance</a>. The Atom Syndication Format XML representation <em class="rfc2119" title="SHOULD">SHOULD</em> use RDF/XML representation without restrictions for the atom:content entries representing the resource representations.

</div>

### Content Negotiation

  OSLC Core 3.0 [[!OSLCCore3]] specifies RDF representations (and specifically Turtle and JSON-LD) as a convention that all
            OSLC server implementations minimally provide and accept. OSLC PROMCODE server implementations are strongly
            encouraged to adopt this convention. Future versions of this specification are expected to require RDF
            representations for all operations and relax requirements for specialized XML representations.
         
**XML Representation** - identified by the <code>application/xml</code> content type. 
Format representation rules are outlined in Core <a href="http://open-services.net/bin/view/Main/OSLCCoreSpecAppendixRepresentations">OSLC Core Resource Formats section</a>.
       
**RDF/XML Representation** - identified by the <code>application/rdf+xml</code> content type. No additional guidance is given.

**JSON-LD Representation** - identified by the <code>application/ld+json</code> content type. Format representation rules are specified in <a href="http://www.w3.org/TR/json-ld/">JSON-LD 1.0</a>.

**Atom Syndication Format XML Representation** - identified by the
            <code>application/atom+xml</code> content type. Format representation rules are outlined in Core
            <a href="http://open-services.net/bin/view/Main/OSLCCoreSpecAppendixRepresentations">OSLC Core Resource Formats section</a>.
          
	

## Authentication

[[!OSLCCore3]] specifies the recommended OSLC authentication mechanisms. The PROMCODE specification introduces no additional constraints on error responses.

## Error Responses

[[!OSLCCore3]] specifies the OSLC Core error responses. The PROMCODE specification introduces no additional constraints on error responses.

## Pagination

[[!OSLCCore3]] specifies the support of pagination of query results. The PROMCODE specification introduces no additional constraints on error responses.

## Requesting and Updating Properties

### Requesting a Subset of Properties

<p class="conformance"> A client MAY request a subset of a resource's properties as well as properties from a referenced resource. In order to support this behavior, a server MAY support the <code>oslc.properties</code> and <code>oslc.prefix</code> URL parameter on a HTTP GET request on individual resource request or a collection of resources by query. If the oslc.properties parameter is omitted on the request, then all resource properties MUST be provided in the response.</p>  

### Updating a Subset of Properties

<p class="conformance"> A client MAY request that a subset of a resource's properties be updated by using the PATCH method.</p> 

<p class="conformance"> For compatibility with [[!OSLCCore2]], A PROMCODE server MAY also support partial update by identifying those properties to be modified using the <code>oslc.properties</code> URL parameter on a HTTP PUT request.</p>  

<p class="conformance"> If the parameter <code>oslc.properties</code> contains a valid resource property on the request that is not provided in the content, the server MUST set the resource's property to a null or empty value. If the parameter <code>oslc.properties</code> contains an invalid resource property, then a 409 Conflict MUST be returned.</p>  

### Updating Multi-Valued Properties

<p class="conformance"> For multi-valued properties that contain a large number of values, it may be difficult and inefficient to add or remove property values. A PROMCODE server MAY provide support for a partial update of the multi-valued properties as defined by OSLC Core Partial Update.</p> 


<!--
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
-->

## Resource Operations

This section describes frequently used resource operations.

### Create Resources

<p class="conformance" strength="MAY"> 
A PROMCODE client MAY request the creation of a PROMCODE domain resource via HTTP/POST operation to a PROMCODE server that supports creation of a resource using Creation Factories as defined in [[!OSLCCore3]]. 
</p>

<!--
For example, a [Plan](#plan-1) resource may be created by sending an HTTP POST request to the [PlanContainer](#plancontainer) resource or to an URL of creation factory for [Plan] resource advertised in Service resource. 
-->

<p class="conformance" strength="MAY"> 
Alternatively, creation of a domain resource MAY be done outside of the PROMCODE framework, i.e., by using an existing project management tool that creates a new resource and makes the  resource visible to the PROMCODE framework.
</p>

<!--
For example, a project manager may create a new project management data such as a project plan using existing tool and the data created is stored into a server which acts as a PROMCODE server, supporting the data to be accessible as a PROMCODE [Plan](#plan-1) resource.

In a PROMCODE server which supports the dynamic incremental discovery,
the container resources for domain resources the server supports, i.e., a subset of [PlanContainer](#plancontainer), [ReportContainer](#reportcontainer), [ScopeItemContainer](#scopeitemcontainer), [WorkItemContainer](#workitemcontainer), [ArtifactContainer](#artifactcontainer), [MeasureContainer](#measurecontainer), [MeasurementContainer](#measurementcontainer), [RiskContainer](#riskcontainer), [IssueContainer](#issuecontainer), [RiskCollectionContainer](#riskcollectioncontainer), and [IssueCollectionContainer](#issuecollectioncontainer)  are created implicitly before the containers are used by the PROMCODE server and/or the PROMCODE client. 
-->

### Get Resources

 <p class="conformance" strength="MUST"> 
A PROMCODE server MUST support the HTTP GET method to obtain the representation of a resource. The detailed behavior of the GET method is described in [[!LDP]].
</p>


### Update Resources

 <p class="conformance" strength="MAY"> 
A PROMCODE server MAY support the HTTP PUT method or the HTTP PATCH method to update resources. The detailed behavior of the PUT and PATCH methods is described in [[!LDP]].
</p>


### Delete Resources

 <p class="conformance" strength="MAY"> 
A PROMCODE server MAY support the HTTP DELETE method to delete resources. The detailed behavior of the DELETE method is described in [[!LDP]].
</p>

<!--
The Container resources [PlanContainer], [ReportContainer], [MeasureContainer], [MeasurementContainer],   [ScopeItemContainer], [WorkItemContainer], [ArtifactContainer], [RiskContainer], [IssueContainer], [RiskCollectionContainer], and [IssueCollectionContainer] are deleted implicitly when the [Project] resource is deleted.
-->

## PROMCODE Server Capabilities

### Server Resources

 <p class="conformance" strength="MUST"> 
A PROMCODE server MUST support OSLC Discovery capabilities defined by [[!OSLCCore3]]. Specifically, they SHOULD support LDPC Creation Factories, MAY provide a ServiceProviderCatalog and a ServiceProvider resource for Core v2 compatibility.  
</p>

 <p class="conformance" strength="MAY"> 
A PROMCODE server MAY provide a ServiceProvider Resource that can be retrieved at a implementation dependent URI. 
</p>

<p class="conformance" strength="MAY"> 
A PROMCODE server MAY provide a ServiceProviderCatalog Resource that can be retrieved at a implementation dependent URI.
</p>

 <p class="conformance" strength="MAY"> 
A PROMCODE server MAY provide a <code>oslc:serviceProvider</code> property for their defined resources that will be the URI to a ServiceProvider Resource. 
</p>

 <p class="conformance" strength="MAY"> 
If a PROMCODE server supports <code>oslc:Service</code> and/or <code>oslc:ServiceProviderCatalog</code> resources for the compatibility with [[!OSLCCore2]], the server MUST supply a value of <code>http://open-services.net/ns/promcode</code> for the property <code>oslc:domain</code> on either <code>oslc:Service</code> or <code>oslc:ServiceProviderCatalog</code> resources. 
</p>


### Creation Capabilities

 <p class="conformance" strength="SHOULD"> 
A PROMCODE server SHOULD support Creation Factories and list them in the Service Provider Resource as defined by OSLC Core. A PROMCODE server SHOULD support Resource Shapes for Creation Factories as defined in [[!OSLCCore3]]
</p>

### Query Capabilities

 <p class="conformance" strength="SHOULD"> 
A PROMCODE Server SHOULD support query capabilities, as defined by [[!OSLCCore3]]. Servers MAY also provide <code>oslc:ResourceShape</code> on <code>oslc:QueryCapability</code> resources as defined by [[!OSLC-Shapes]]. 
</p>

