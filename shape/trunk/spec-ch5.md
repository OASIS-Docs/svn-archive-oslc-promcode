# PROMCODE Resource Definitions

Property value types that are not defined in the following sections,
are defined in [[OSLCCore3]].
Descriptions of resources in this chapter assume LDP.
For implementation based on OSLC 2.0, resources needed are the subset of all the resources except containers.

## HTTP Requests on PROMCODE Resources

PROMCODE resources are categorized into three kinds: containers when LDP is used,
inline resources and top-level resources.

Containers are LDP container resources. Containers MUST accept GET
requests which returns the resource with their contents URI as
`ldp:contains` range. Containers MAY accept POST requests to generate
new corresponding resource as their contents.

A `Measure` is an inline resource which can exist inside of an
`Artifact` or a `Measurement` resource. Thus it only accepts GET
request which returns the contents.  To provide support of updating
`Measure` resources, PROMCODE servers MAY support PUT or PATCH (or
both) on `Artifact` or `Measurement` resources.

Top-level resources are represented as references for the range of
properties. PROMCODE servers MAY support POST request on
corresponding containers to create, PUT/PATCH request on their URL to
update, DELETE on their URL to remove them. PROMCODE servers MUST
provide GET request support to provide the contents.

PROMCODE servers support following HTTP requests for PROMCODE
resources. PROMCODE servers MUST support GET requests and MAY support
PUT, POST, PATCH and DELETE requests.

<table class='simple' width='70%'>
 <caption>Table 4: HTTP requests for PROMCODE resources</caption>
 <tr>
  <th>Category</th>
  <th>Resource type of Http request URI</th>
  <th>Request type</th>
  <th>Operation</th>
 </tr>
 <tr>
  <td rowspan=4>Container</td>
  <td rowspan=4>`ProjectContainer`, `PlanContainer`, <BR>`ReportContainer`, `RiskCollectionContainer`, <BR>`IssueCollectionContainer`, `MeasurementContainer`,<BR>`ArtifactContainer`,`ScopeItemContainer`,<BR>`WorkItemContainer`,`RiskContainer`,<BR>`IssueConatiner`</td>
  <td>GET(MUST)</font></td>
  <td>Returns container resource including its ldp:contains
  contents' URI.</td>
 </tr>
 <tr>
  <td>POST</td>
  <td>Generates resources. However, generating container
  resources are not supported.</td>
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
  <td rowspan='4'>Inline Resource</td>
  <td rowspan='4'>`Measure`</td>
  <td>GET(MUST)</td>
  <td>GET request for `Measure` resources returns `Measure` resources as inline resources of an `Artifact` or a `Measurement`.</td>
 </tr>
 <tr>
  <td>POST</td>
  <td>Not supported.</td>
 </tr>
 <tr>
  <td>PUT/PATCH</td>
  <td>Not supported. PUT/PATCH request on `Artifact` or `Measurement` resource updates these
  resources including `Measure` inline resource.</td>
 </tr>
 <tr>
  <td>DELETE</td>
  <td>Not supported. DELETE request on `Artifact` or `Measurement` resource deletes these resources including `Measure` inline resource.</td>
 </tr>
 <tr>
  <td></td>
  <td></td>
  <td></td>
  <td></td>
 </tr>
 <tr>
  <td rowspan='4'>Top-level Resource</td>
  <td rowspan='4'>`Project`, `Artifact`, `ScopeItem`, `WorkItem`, `RiskCollection`, `IssueCollection`, `Risk`, `Issue`, `Measurement`, `Plan`, `Report`</td>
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

In addition to these resources explained, there are two additional resources used in this specification: ManagedItem and ManagedItemCollection.
These are used as "abstract class" of some top-level resources.
More specifically, ManagedItem is a resource that abstracts common properties of ScopeItem, WorkItem, Artifact, Issue and Risks.
ManagedItemCollection abstracts common properties of Plan, Report, RiskCollection and IssueCollection.
ManagedItem and ManagedItemCollection do not have containers.
These resources exist when server starts its operations.
These resources are used to define "subclass resources" by using property extension of resource shape of the "subclass resources".

GET operations of ManagedItemCollection should support a flag generateDocument to return document representation of the collection. 
This applies to GET operations of Plan, Report, RiskCollection and IssueCollection.
When the flag is set to True, GET returns a document that represents the collection regardless of its representation.
If the flag is set to false, it returns the representation of the property of the collection defined.

## Resource Shape

### Conventions

In this section, Resource Shape is represented in RDF+Turtle format. The following common URI prefixes are used throughout this section.

~~~~~{.example}
    @prefix rdf: <http://www.w3.org/1999/02/22-rdf-syntax-ns#> .
    @prefix dcterms: <http://purl.org/dc/terms/> .
    @prefix xsd: <http://www.w3.org/2001/XMLSchema#> .
    @prefix oslc: <http://open-services.net/ns/core#> .
    @prefix ext: <http://ww.w3.org/TODO:extendsShapeNameSpace> .
    @prefix ems: <http://open-services.net/ns/ems#> .
	@prefix ldp: <http://www.w3.org/ns/ldp#> .
	@prefix oslc_promcode: <http://open-services.net/ns/promcode#> .
~~~~~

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

### Project
A `Project` represents the information of the whole project such as the name of the project, the descriptions of the project, and progress of the whole project.

<div title='Shape of Project' 
 data-include='./projectshape.ttl' 
 data-oninclude='shapeToSpec' 
 data-include-sync='true' 
 data-include-replace='true' 
 data-include-format='html'></div> 

### ManagedItem

`ManagedItem` is a super class which abstracts five kinds of managed entities, that is, `ScopeItem`, `WorkItem`, `Artifact`, `Risk`, and `Issue`.

<div title='Shape of ManagedItem' 
 data-include='./manageditemshape.ttl' 
 data-oninclude='shapeToSpec' 
 data-include-sync='true' 
 data-include-replace='true' 
 data-include-format='html'></div> 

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
 

### ScopeItem

A `ScopeItem` defines the work to be included in the `Project`.
It defines the boundaries of the `Project`.

<div title='Shape of ScopeItem' 
 data-include='./scopeitemshape.ttl' 
 data-oninclude='shapeToSpec' 
 data-include-sync='true' 
 data-include-replace='true' 
 data-include-format='html'></div> 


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

### WorkItem

A `WorkItem` describes an activity to be performed in a software
development contract. It adds details to the description of the work that
is described by a `ScopeItem`. These details typically include cost,
schedule, and resource requirements. The set of all `WorkItem`s in a
project forms a work breakdown structure.

A `WorkItem` is a managed unit of activity required to implement a
`ScopeItem` or to produce an `Artifact`.

A `WorkItem` can be decomposed into finer grained `WorkItem`s to be
used in detailed management. A coarse grained `WorkItem` is used to
aggregate a set of finer grained `WorkItem`s.

<div title='Shape of WorkItem' 
 data-include='./workitemshape.ttl' 
 data-oninclude='shapeToSpec' 
 data-include-sync='true' 
 data-include-replace='true' 
 data-include-format='html'></div> 

### ArtifactContainer

A `ArtifactContainer` resource is a container for 
`Artifact` resources. An `Artifact` resource can be created
by sending an `HTTP POST` request to a `ArtifactContainer`
resource.

<div title='Shape of ArtifactContainer' 
 data-include='./ArtifactContainershape.ttl' 
 data-oninclude='shapeToSpec' 
 data-include-sync='true' 
 data-include-replace='true' 
 data-include-format='html'></div> 

### Artifact

An `Artifact` is a work product that is produced in a project such as design documents,
source code, test report, and so on. An `Artifact` may be physical or digital.

<div title='Shape of Artifact' 
 data-include='./artifactshape.ttl' 
 data-oninclude='shapeToSpec' 
 data-include-sync='true' 
 data-include-replace='true' 
 data-include-format='html'></div> 

### Measure

A `Measure` is an observation of some measurable quality aspect of an `Artifact`.

<div title='Shape of Measure' 
 data-include='./measureshape.ttl' 
 data-oninclude='shapeToSpec' 
 data-include-sync='true' 
 data-include-replace='true' 
 data-include-format='html'></div> 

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

### Risk
`Risk` is a potential problem that must be controlled before it occurs in order to meet the objectives of the `Project`.
Failure to control the situation may result in negative consequences for the `Project`, such as a schedule delay.

After a `Risk` actually occurs, it typically becomes an `Issue`.

<div title='Shape of Risk' 
 data-include='./riskshape.ttl' 
 data-oninclude='shapeToSpec' 
 data-include-sync='true' 
 data-include-replace='true' 
 data-include-format='html'></div> 

### IssueContainer

A `IssueContainer` resource is a container for 
`Issue` resources. An `Issue` resource can be created
by sending an `HTTP POST` request to a `IssueContainer`
resource.

<div title='Shape of IssueContainer' 
 data-include='./IssueContainershape.ttl' 
 data-oninclude='shapeToSpec' 
 data-include-sync='true' 
 data-include-replace='true' 
 data-include-format='html'></div> 

### Issue

An `Issue` is a situation that must be resolved in order to meet the objectives of a project. Failure to resolve the situation may result in negative consequences for the project, such as a schedule delay.

<div title='Shape of Issue' 
 data-include='./issueshape.ttl' 
 data-oninclude='shapeToSpec' 
 data-include-sync='true' 
 data-include-replace='true' 
 data-include-format='html'></div> 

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

### ManagedItemCollection

`ManagedItemCollection` is a super class which abstracts four kinds of collections of managed entities, that is, `Plan`, `Report`, `RiskCollection`, and `IssueCollection`. A `ManagedItemCollection` must belong to a `Project`.

<div title='Shape of ManagedItemCollection' 
 data-include='./manageditemcollectionshape.ttl' 
 data-oninclude='shapeToSpec' 
 data-include-sync='true' 
 data-include-replace='true' 
 data-include-format='html'></div> 

### RiskCollection
A `RiskCollection` is a collection, or a snapshot, of `Risk`s.

Only `Risk`s can be collected in a `RiskCollection`. Examples are a collection of all `Risk`s of the `Project` on a specific date, a collection of `Risk`s of some category, such as status, priority, related `ScopeItem`, and so on.

<div title='Shape of RiskCollection' 
 data-include='./riskcollectionshape.ttl' 
 data-oninclude='shapeToSpec' 
 data-include-sync='true' 
 data-include-replace='true' 
 data-include-format='html'></div> 

### IssueCollectionContainer

An `IssueCollectionContainer` resource is a container for an
`IssueCollection` resource. An `IssueCollection` resource can be
created by sending an `HTTP POST` request to an
`IssueCollectionContainer` resource.

<div title='Shape of IssueCollectionContainer' 
 data-include='./issuecollectioncontainershape.ttl' 
 data-oninclude='shapeToSpec' 
 data-include-sync='true' 
 data-include-replace='true' 
 data-include-format='html'></div> 

### IssueCollection
An `IssueCollection` is a collection, or a snapshot, of issues.

Only `Issue`s can be collected in an `IssueCollection`. Examples are a collection of all `Issue`s of the `Project` on a specific date, a collection of `Issue`s of some category, such as status, priority, related `ScopeItem`, and so on.

<div title='Shape of IssueCollection' 
 data-include='./issuecollectionshape.ttl' 
 data-oninclude='shapeToSpec' 
 data-include-sync='true' 
 data-include-replace='true' 
 data-include-format='html'></div> 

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

### Plan

A `Plan` is a `ManagedItemCollection` which collects `ScopeItems`, `WorkItems`, and `Artifacts` together with the `Measures`.

<div title='Shape of Plan' 
 data-include='./planshape.ttl' 
 data-oninclude='shapeToSpec' 
 data-include-sync='true' 
 data-include-replace='true' 
 data-include-format='html'></div> 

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

### Report

A `Report` is a collection, or a snapshot, of managed entities which is submitted by a supplier for project monitoring.

A `Report` is a `ManagedItemCollection` which collects `ScopeItems`, `WorkItems`, and `Artifacts` together with associated `Measurements` and `Measures`. It represents the situation of the `Project` on a specific date.

<div title='Shape of Report' 
 data-include='./reportshape.ttl' 
 data-oninclude='shapeToSpec' 
 data-include-sync='true' 
 data-include-replace='true' 
 data-include-format='html'></div> 

### MeasurementContainer

A `MeasurementContainer` resource is a container for `Measurement`
resources. A `Measurement` resource can be created by sending an `HTTP
POST` request to a `MeasurementContainer` resource.

<div title='Shape of MeasurementContainer' 
 data-include='./measurementcontainershape.ttl' 
 data-oninclude='shapeToSpec' 
 data-include-sync='true' 
 data-include-replace='true' 
 data-include-format='html'></div> 

### Measurement
A `Measurement` links between an `Artifact` and its actual measures. It also represents the date on which the measures are taken.

<div title='Shape of Measurement' 
 data-include='./measurementshape.ttl' 
 data-oninclude='shapeToSpec' 
 data-include-sync='true' 
 data-include-replace='true' 
 data-include-format='html'></div> 

## Vocabulary

<div title='RDF Vocabulary for Template'
 data-include='./vocab.ttl'
 data-oninclude='vocabToSpec'
 data-include-sync='true'
 data-include-replace='true'
 data-include-format='html'></div>
 
<p class="note" title="Non-normative note on sequenceNumber">
The property sequenceNumber is motivated by the need to visually display a list of some ManagedItems (such as a list of ScopeItems, a list of some WorkItems a list of Issues, and so forth) by a management tool such as spreadsheet during the course of project management. When such a list is displayed, it is natural to require that a list follows some order for consistency and for a better user experience. The property is introduced for that. It is required that sequenceNumber is unique in all the resources of the same resource type of ManagedItem, i.e., ScopItem, WorkItem, Artifact, Issues and Risk. Actual values and how they are assigned are not specified by the standard.
</p>
