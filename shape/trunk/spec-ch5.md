# PROMCODE Resource Definitions

Property value types that are not defined in the following sections,
are defined in [[!OSLCCore3]].
<!--
Descriptions of resources in this chapter assume the use of LDP containers [[!LDP]]. 
For implementation based on OSLC 2.0, the resources needed are the subset of all the resources except containers.
-->

## HTTP Requests on PROMCODE Resources

Class as defined in [[!rdf-schema]] is used as a grouping of resources in PROMCODE.  Every PROMCODE resource is a member of any class and has a type property whose value is the class it belongs to.  A PROMCODE server MUST support GET requests to retrieve the content of PROMOCDE resources.  A PROMCODE server MAY support PUT/PATCH request to a domain resource with its URL to update the resource, and MAY support DELETE request to delete the resource. 

<!--
Containers are LDP container resources. Each container resource MUST accept a GET
request to return the representation of the resource. The representation contains all URLs of domain resources it manages and links with `ldp:contains` property. 
-->

The following table shows the summary of HTTP requests to PROMCODE resources.

<!--
<table class='simple' width='70%'>
 <caption>Table 3: HTTP requests for PROMCODE resources</caption>
 <tr>
  <th>Category</th>
  <th>Resource type of Http request URI</th>
  <th>Request type</th>
  <th>Operation</th>
 </tr>
 <tr>
  <td rowspan=4>Container</td>
  <td rowspan=4>`ProjectContainer`, `PlanContainer`, <BR>`ReportContainer`, `RiskCollectionContainer`, <BR>`IssueCollectionContainer`, `MeasureContainer`, `MeasurementContainer`, <BR>`ArtifactContainer`, `ScopeItemContainer`, <BR>`WorkItemContainer`, `RiskContainer`, <BR>`IssueContainer`</td>
  <td>GET(MUST)</font></td>
  <td>Returns the container resource including its ldp:contains
  contents' URI.</td>
 </tr>
 <tr>
  <td>POST</td>
  <td>Generates resources. Generating container
  resources is not supported.</td>
 </tr>
 <tr>
  <td>PUT/PATCH</td>
  <td>Not supported.</td>
 </tr>
 <tr>
  <td>DELETE</td>
  <td>Not supported.</td>
 </tr>
 <tr>
  <td></td>
  <td></td>
  <td></td>
  <td></td>
 </tr>
 <tr>
  <td rowspan='5'>Domain Resource</td>
   <tr>
  <td rowspan='4'>`Project`, `Artifact`, `ScopeItem`, `WorkItem`, `RiskCollection`, `IssueCollection`, `Risk`, `Issue`, `Measure`,  `Measurement`, `Plan`, `Report` <br> </td>
  <td>GET(MUST)</td>
  <td>Returns the resource.</td>
 </tr>
 <tr>
  <td>POST</td>
  <td>Not Supported.</td>
 </tr>
 <tr>
  <td>PUT/PATCH</td>
  <td>Updates the resource with the request body.</td>
 </tr>
 <tr>
  <td>DELETE</td>
  <td>Deletes the resource.</td>
 </tr>
</table>
-->

<table class='simple' width='80%'>
 <caption>Table 3: HTTP requests for PROMCODE resources</caption>
 <tr>
  <th>Category</th>
  <th>Resource type of Http request URI</th>
  <th>Request type</th>
  <th>Operation</th>
 </tr>

 <tr>
  <td rowspan='5'>PROMCODE Resources</td>
   <tr>
  <td rowspan='4'>`Project`, `Artifact`, `ScopeItem`, `WorkItem`, `RiskCollection`, `IssueCollection`, `Risk`, `Issue`, `Measure`,  `Measurement`, `Plan`, `Report` <br> </td>
  <td>GET</td>
  <td>Returns the resource. MUST be supported</td>
 </tr>
 <tr>
  <td>POST</td>
  <td>Creates the resource. POST operation SHOULD be supported by the server through Creation Factories.</td>
 </tr>
 <tr>
  <td>PUT/PATCH</td>
  <td>Updates the resource with the request body. MAY be supported</td>
 </tr>
 <tr>
  <td>DELETE</td>
  <td>Deletes the resource. MAY be supported</td>
 </tr>
</table>


In addition to these resources, there are two additional domain resource types used in the specification: `ManagedItem` and `ManagedItemCollection`.
These are used as "abstract class" of some domain resources.
More specifically, `ManagedItem` is a resource type that abstracts common properties of `ScopeItem`, `WorkItem`, `Artifact`, `Issue` and `Risk`. 
Also, `ManagedItemCollection` abstracts common properties of `Plan`, `Report`, `RiskCollection` and `IssueCollection`.
<!-- Neither `ManagedItem` nor `ManagedItemCollection` has a container. -->
The properties defined in the shape of "abstract class" resource types are included in all of the resource shapes of the "subclass" resources.

Representation of a property of a resource has influence on the result of a GET request. When a first resource is linked to a second resource by a property of the first resource and the representation of the property is 'inline', a GET request to the first resource returns the representation of the first resource that contains the representation of the second resource. A link, either from the property `targets` of an `Artifact` resource or from the `observes` property of a `Measurement` resource, to a `Measure` resource is an example. If the representation is 'reference', a GET request to the first resource returns its representation that contains URI of the second resource.

<!--
When there is a link from a resource of type *A* to a resource of type *B*, an implementation may have its server supporting HTTP access to a resource of type *A*, but not to a resource of type *B*. In that case, if the resource shape of *A* defines the representation of the link as 'Either', the implementation can support the link as 'inline'.  A link from a `Plan` resource to a `ManagedItem` resource of an *issue and risk server* is such an example. See [](#conformance). If the implementation decides to implement the link as 'reference', access to the resource of type *B* may result in an error. If the implementation supports query capability, it can avoid an error by running a query on the server to determine the resource types and HTTP requests supported before such a request is made.  
-->


## Resource Shape


In this section, a resource shape is represented in RDF+Turtle format [[!turtle-20140225]].  The common URI prefixes given in [RDF Namespaces](#rdf-namespaces) are used throughout this section. When there is no prefix, it is assumed that there is a prefix <code>oslc_promcode:</code>. Declaring prefixes is done as in the following example.

~~~~~{.example}
    @prefix rdf: <http://www.w3.org/1999/02/22-rdf-syntax-ns#> .
    @prefix dcterms: <http://purl.org/dc/terms/> .
    @prefix xsd: <http://www.w3.org/2001/XMLSchema#> .
    @prefix oslc: <http://open-services.net/ns/core#> .
	@prefix ldp: <http://www.w3.org/ns/ldp#> .
	@prefix oslc_promcode: <http://open-services.net/ns/promcode#> .
~~~~~

<!--

## Container Resources

There are twelve resource shapes for container resources in PROMCODE. They are listed here and are described in the subsequent subsections.

[ProjectContainer],  [ScopeItemContainer],  [WorkItemContainer], [ArtifactContainer],  [MeasureContainer],  [MeasurementContainer], 
[RiskContainer], [IssueContainer], [RiskCollectionContainer],   [IssueCollectionContainer], [PlanContainer], and  [ReportContainer]. 


### ProjectContainer

A `ProjectContainer` resource is a container for `Project`
resources. A `Project` resource can be created by sending an `HTTP POST` request 
to a `ProjectContainer` resource.

<div title='Shape of ProjectContainer' 
 data-include='./projectcontainershape.ttl' 
 data-oninclude='shapeToSpec' 
 data-include-sync='true' 
 data-include-replace='true' 
 data-include-format='html'></div> 


Back to [](#container-resources)



### ScopeItemContainer

A `ScopeItemContainer` resource is a container for 
`ScopeItem` resources. A `ScopeItem` resource can be created
by sending an `HTTP POST` request to a `ScopeItemContainer`
resource.

<div title='Shape of ScopeItemContainer' 
 data-include='./ScopeItemContainershape.ttl' 
 data-oninclude='shapeToSpec' 
 data-include-sync='true' 
 data-include-replace='true' 
 data-include-format='html'></div> 

Back to [](#container-resources)
 

### WorkItemContainer

A `WorkItemContainer` resource is a container for 
`WorkItem` resources. A `WorkItem` resource can be created
by sending an `HTTP POST` request to a `WorkItemContainer`
resource.

<div title='Shape of WorkItemContainer' 
 data-include='./WorkItemContainershape.ttl' 
 data-oninclude='shapeToSpec' 
 data-include-sync='true' 
 data-include-replace='true' 
 data-include-format='html'></div> 

Back to [](#container-resources)

### ArtifactContainer

An `ArtifactContainer` resource is a container for 
`Artifact` resources. An `Artifact` resource can be created
by sending an `HTTP POST` request to a `ArtifactContainer`
resource.

<div title='Shape of ArtifactContainer' 
 data-include='./ArtifactContainershape.ttl' 
 data-oninclude='shapeToSpec' 
 data-include-sync='true' 
 data-include-replace='true' 
 data-include-format='html'></div> 

Back to [](#container-resources)

### MeasureContainer

A `MeasureContainer` resource is a container for `Measure`
resources. A `Measure` resource can be created by sending an `HTTP POST` request to a `MeasureContainer` resource.

<div title='Shape of MeasureContainer' 
 data-include='./measurecontainershape.ttl' 
 data-oninclude='shapeToSpec' 
 data-include-sync='true' 
 data-include-replace='true' 
 data-include-format='html'></div> 

Back to [](#container-resources)


### MeasurementContainer

A `MeasurementContainer` resource is a container for `Measurement`
resources. A `Measurement` resource can be created by sending an `HTTP POST` request to a `MeasurementContainer` resource.

<div title='Shape of MeasurementContainer' 
 data-include='./measurementcontainershape.ttl' 
 data-oninclude='shapeToSpec' 
 data-include-sync='true' 
 data-include-replace='true' 
 data-include-format='html'></div> 

Back to [](#container-resources)


### RiskContainer

A `RiskContainer` resource is a container for 
`Risk` resources. A `Risk` resource can be created
by sending an `HTTP POST` request to a `RiskContainer`
resource.

<div title='Shape of RiskContainer' 
 data-include='./RiskContainershape.ttl' 
 data-oninclude='shapeToSpec' 
 data-include-sync='true' 
 data-include-replace='true' 
 data-include-format='html'></div> 

Back to [](#container-resources)


### IssueContainer

An `IssueContainer` resource is a container for 
`Issue` resources. An `Issue` resource can be created
by sending an `HTTP POST` request to an `IssueContainer`
resource.

<div title='Shape of IssueContainer' 
 data-include='./IssueContainershape.ttl' 
 data-oninclude='shapeToSpec' 
 data-include-sync='true' 
 data-include-replace='true' 
 data-include-format='html'></div> 

Back to [](#container-resources)

### RiskCollectionContainer

A `RiskCollectionContainer` resource is a container for
`RiskCollection` resources. A `RiskCollection` resource can be created
by sending an `HTTP POST` request to a `RiskCollectionContainer`
resource.

<div title='Shape of RiskCollectionContainer' 
 data-include='./riskcollectioncontainershape.ttl' 
 data-oninclude='shapeToSpec' 
 data-include-sync='true' 
 data-include-replace='true' 
 data-include-format='html'></div> 

Back to [](#container-resources)



### IssueCollectionContainer

An `IssueCollectionContainer` resource is a container for 
`IssueCollection` resources. An `IssueCollection` resource can be
created by sending an `HTTP POST` request to an
`IssueCollectionContainer` resource.

<div title='Shape of IssueCollectionContainer' 
 data-include='./issuecollectioncontainershape.ttl' 
 data-oninclude='shapeToSpec' 
 data-include-sync='true' 
 data-include-replace='true' 
 data-include-format='html'></div> 

Back to [](#container-resources)


### PlanContainer

A `PlanContainer` resource is a container for `Plan` resources. A
`Plan` resource can be created by sending an `HTTP POST` request to a
`PlanContainer` resource.

<div title='Shape of PlanContainer' 
 data-include='./plancontainershape.ttl' 
 data-oninclude='shapeToSpec' 
 data-include-sync='true' 
 data-include-replace='true' 
 data-include-format='html'></div> 

Back to [](#container-resources)


### ReportContainer

A `ReportContainer` resource is a container for `Report` resources. A
`Report` resource can be created by sending an `HTTP POST` request to
a `ReportContainer` resource.

<div title='Shape of ReportContainer' 
 data-include='./reportcontainershape.ttl' 
 data-oninclude='shapeToSpec' 
 data-include-sync='true' 
 data-include-replace='true' 
 data-include-format='html'></div> 

Back to [](#container-resources)

-->



## PROMCODE Resources

There are fourteen resource shapes for domain resources in PROMCODE. They are listed here and presented in the subsequent subsections.

[Project], [ManagedItem],  [ScopeItem], [WorkItem], [Artifact], [Measure], [Measurement]. 
[Risk],  [Issue], [ManagedItemCollection],  [RiskCollection], [IssueCollection], [Plan], and [Report].




### Project
A `Project` resource represents the information on a project, including the project description, a project identifier, planned and actual dates of its duration and other information.

<div title='Shape of Project' 
 data-include='./projectshape.ttl' 
 data-oninclude='shapeToSpec' 
 data-include-sync='true' 
 data-include-replace='true' 
 data-include-format='html'></div> 

Back to [](#promcode-resources)

### ManagedItem

`ManagedItem` represents resource shape that describes properties common to five types of resources, i.e., `ScopeItem`, `WorkItem`, `Artifact`, `Risk`, and `Issue`.

<div title='Shape of ManagedItem' 
 data-include='./manageditemshape.ttl' 
 data-oninclude='shapeToSpec' 
 data-include-sync='true' 
 data-include-replace='true' 
 data-include-format='html'></div> 

Back to [](#promcode-resources)

### ScopeItem

A `ScopeItem` resource defines the scope of the work to be performed for the `Project`.
A set of all the `ScopeItem` resources for the `Project` represents the content to be agreed between an acquirer and a supplier on the software delivery represented by the `Project`, and therefore becomes a basis of a contract between them.

<div title='Shape of ScopeItem' 
 data-include='./scopeitemshape.ttl' 
 data-oninclude='shapeToSpec' 
 data-include-sync='true' 
 data-include-replace='true' 
 data-include-format='html'></div> 

Back to [](#promcode-resources)



### WorkItem

A `WorkItem` resource describes an activity to be performed in a software
development contract. It contains details that are needed to perform the work defined by a `ScopeItem` resource and/or to deliver an `Artifact` resource. Such details typically include cost,
schedule, and resource requirements. 

A `WorkItem` resource can be decomposed into finer grained `WorkItem` resources to be
used in detailed management. A coarse grained `WorkItem` resource is used to
aggregate the information described by a set of finer grained `WorkItem` resources.

<div title='Shape of WorkItem' 
 data-include='./workitemshape.ttl' 
 data-oninclude='shapeToSpec' 
 data-include-sync='true' 
 data-include-replace='true' 
 data-include-format='html'></div> 

Back to [](#promcode-resources)


### Artifact

An `Artifact` resource describes a work product that is produced in a project such as design documents,
source code, test report, and so on. A work product described by an `Artifact` resource may be physical or digital.

<div title='Shape of Artifact' 
 data-include='./artifactshape.ttl' 
 data-oninclude='shapeToSpec' 
 data-include-sync='true' 
 data-include-replace='true' 
 data-include-format='html'></div> 

Back to [](#promcode-resources)


### Measure

A `Measure` resource describes an observable value used in two places, one for a property `targets` of an `Artifact` resource and another for a property `observes` of a `Measurement` resource. The first one serves as a quality target of the `Artifact` resource, and the second one serves as an actual value of quality when a measurement is made on the `Artifact` resource. 

<div title='Shape of Measure' 
 data-include='./measureshape.ttl' 
 data-oninclude='shapeToSpec' 
 data-include-sync='true' 
 data-include-replace='true' 
 data-include-format='html'></div> 

Note: There is a work by the OSLC working group on estimation and measurement [[EMS]]. PROMCODE uses the work in essence. However, due to the challenge of synchronizing two evolving efforts, PROMCODE decided to include necessary resources in its vocabulary of the PROMCODE namespace. 

<!--The work, however, has not reached the level of approved standard by OSLC, and is currently inactive. PROMCODE uses its work and therefore, the definitions of `Measure` with its properties are included in the PROMCODE resource definition as well as in the vocabulary of PROMCODE. -->

Back to [](#promcode-resources)


### Measurement
A `Measurement` resource links an `Artifact` resource to `Measure` resources that represent actual measures.  It has the date on which the measures are taken.

<div title='Shape of Measurement' 
 data-include='./measurementshape.ttl' 
 data-oninclude='shapeToSpec' 
 data-include-sync='true' 
 data-include-replace='true' 
 data-include-format='html'></div> 


Back to [](#promcode-resources)


### Risk
A `Risk` resource represents a potential problem that must be controlled before it occurs in order to meet the objectives of the project described by a `Project` resource.
Failure to control the problem may result in a situation that can negatively impact the project such as a schedule delay and quality problems.

If a risk described by a `Risk` resource causes the situation to occur, it typically becomes an issue causing the creation of an  `Issue` resource.

<div title='Shape of Risk' 
 data-include='./riskshape.ttl' 
 data-oninclude='shapeToSpec' 
 data-include-sync='true' 
 data-include-replace='true' 
 data-include-format='html'></div> 

Back to [](#promcode-resources)


### Issue

An `Issue` resource represents a situation that must be resolved to avoid negative impact to the project.  Failure to resolve the situation may result in negative consequences for the project, such as a schedule delay and not meeting quality goals.

<div title='Shape of Issue' 
 data-include='./issueshape.ttl' 
 data-oninclude='shapeToSpec' 
 data-include-sync='true' 
 data-include-replace='true' 
 data-include-format='html'></div> 

Back to [](#promcode-resources)

### ManagedItemCollection

`ManagedItemCollection` represents common properties of four types of collections of resources, i.e., `Plan`, `Report`, `RiskCollection`, and `IssueCollection`. A `ManagedItemCollection` must belong to a `Project`.

<div title='Shape of ManagedItemCollection' 
 data-include='./manageditemcollectionshape.ttl' 
 data-oninclude='shapeToSpec' 
 data-include-sync='true' 
 data-include-replace='true' 
 data-include-format='html'></div> 

Back to [](#promcode-resources)


### RiskCollection
A `RiskCollection` is a collection of `Risk` resources.
Examples of some useful collections are a collection of all `Risk` resources of the `Project` on a specific date, a collection of `Risk` resources of some category, such as status, priority, related to specific `ScopeItem` resource, and so on.

<div title='Shape of RiskCollection' 
 data-include='./riskcollectionshape.ttl' 
 data-oninclude='shapeToSpec' 
 data-include-sync='true' 
 data-include-replace='true' 
 data-include-format='html'></div> 

Back to [](#promcode-resources)


### IssueCollection
An `IssueCollection` resource is a collection of `Issue` resources.
Examples of some useful collections are a collection of all `Issue` resources of the project described by a `Project` resource on a specific date, a collection of `Issue` resources of some category, such as status, priority, related to specific `ScopeItem` resource, and so on.

<div title='Shape of IssueCollection' 
 data-include='./issuecollectionshape.ttl' 
 data-oninclude='shapeToSpec' 
 data-include-sync='true' 
 data-include-replace='true' 
 data-include-format='html'></div> 

Back to [](#promcode-resources)


### Plan

A `Plan` resource is a collection in a project that collects `ScopeItem` resources, `WorkItem` resources, and `Artifact` resources. Each `Artifact` resource in the collection has association with `Measure` resources.

<div title='Shape of Plan' 
 data-include='./planshape.ttl' 
 data-oninclude='shapeToSpec' 
 data-include-sync='true' 
 data-include-replace='true' 
 data-include-format='html'></div> 

Back to [](#promcode-resources)


### Report

A `Report` resource represents the information periodically reported by a supplier to an acquirer on the status of a project. The resource has a link `correspondsTo` to a `Plan` resource against which it reports. The `Report` resource collects `ScopeItem` resources, `WorkItem` resources, and `Artifact` resources as resources to report.  The set of these resources in the collection must be a subset of the resources of the collection in the  `Plan` resource linked from the `Report` resource.

A `ScopeItem` resource in the collection may have its `actualSize` property filled in if a value of the property becomes available when reporting is made.  An `Artifact` resource in the collection may have an association with a `Measurement` resource that links its property `observes` to a set of  `Measure` resources. In that case, each `Measure` resource represents the actual quality data of the `Artifact` resource when reporting is made.  A `WorkItem` resource may have its properties `actualStartDate` and `actualEndDate` filled in if they are available when reporting is made. Each `Measurement` resource that reports the status of an `Artifact` resource is explicitly linked with `includes` property of the `Report` resource. 


<div title='Shape of Report' 
 data-include='./reportshape.ttl' 
 data-oninclude='shapeToSpec' 
 data-include-sync='true' 
 data-include-replace='true' 
 data-include-format='html'></div> 

Back to [](#promcode-resources)


## Vocabulary

<div title='RDF Vocabulary for Template'
 data-include='./vocab.ttl'
 data-oninclude='vocabToSpec'
 data-include-sync='true'
 data-include-replace='true'
 data-include-format='html'></div>
 
<p class="note" title="Non-normative note on sequenceNumber">
The property sequenceNumber is motivated by the need to visually display a list of some ManagedItem resources (such as a list of ScopeItem resources, a list of some WorkItem resources,  a list of Issue resources, and so forth) by a management tool such as spreadsheet during the course of project management. When such a list is displayed, it is natural to require that a list follows some order for consistency and for a better user experience. The property is introduced for that. It is required that sequenceNumber is unique in all the resources of the same resource type of ManagedItem, i.e., ScopItem, WorkItem, Artifact, Issues and Risk. Actual values and how they are assigned are not specified by the PROMCODE specification.
</p>
