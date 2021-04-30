<br><dt class="loc-heading">Additional documents:</dt>

This specification is one component of a Work Product that also includes:

* OSLC PROMCODE Version 1.0. Part 1: Specification <a href="https://tools.oasis-open.org/version-control/browse/wsvn/oslc-promcode/shape/trunk/spec.html"> https://tools.oasis-open.org/version-control/browse/wsvn/oslc-promcode/shape/trunk/spec.html </a>
* OSLC PROMCODE Version 1.0. Part 2: Vocabulary <a href="https://tools.oasis-open.org/version-control/browse/wsvn/oslc-promcode/shape/trunk/vocab.html"> https://tools.oasis-open.org/version-control/browse/wsvn/oslc-promcode/shape/trunk/vocab.html </a>
* OSLC PROMCODE Version 1.0. Part 3: Constraints (this document) <a href="https://tools.oasis-open.org/version-control/browse/wsvn/oslc-promcode/shape/trunk/shape.html"> https://tools.oasis-open.org/version-control/browse/wsvn/oslc-promcode/shape/trunk/shape.html </a>
* OSLC PROMCODE Version 1.0. Part 4: Machine Readable Vocabulary Terms <a href="https://tools.oasis-open.org/version-control/browse/wsvn/oslc-promcode/shape/trunk/promcode-vocab.ttl"> https://tools.oasis-open.org/version-control/browse/wsvn/oslc-promcode/shape/trunk/promcode-vocab.ttl </a>
* OSLC PROMCODE Version 1.0. Part 5: Machine Readable Constraints <a href="https://tools.oasis-open.org/version-control/browse/wsvn/oslc-promcode/shape/trunk/promcode-shapes.ttl"> https://tools.oasis-open.org/version-control/browse/wsvn/oslc-promcode/shape/trunk/promcode-shapes.ttl </a>
 


<p> There is an informative document that shows how PROMCODE model can be used in a typical contract software delivery. The document describes typical project management activities using use cases and use case scenarios of the OASIS PROMCODE model. It also describes detailed flow of activities. The document is titled  "OSLC PROMCODE: Use case, Scenarios and System Flows of a Sample Implementation", and can be accessed at <a href=http://tools.oasis-open.org/version-control/browse/wsvn/oslc-promcode/shape/trunk/usecase.html>http://tools.oasis-open.org/version-control/browse/wsvn/oslc-promcode/shape/trunk/usecase.html</a>.
</p>

<section id='abstract'>
This document describes the definitions of the OSLC PROMCODE Shape Resources utilizing the OSLC Core Shape Resources. Implementations may use these shapes resources as a basis for their work, providing their own property additions and additional constraints on OSLC defined properties.
</section>



<section id='sotd'></section>

<section id='toc'></section>

## Introduction{.informative}

This specification describes the resource shapes for OSLC PROMCODE resources. PROMMCODE introduces  the collection of fourteen classes and each resource shape defined in this document corresponds to a class in the collection. Two classes in the collection are used as "abstract" classes. These are `ManagedItem` and `ManagedItemCollection`.  The resource shape for `ManagedItem` is a resource that defines common properties of `ScopeItem`, `WorkItem`, `Artifact`, `Issue` and `Risk`, and the resource shape for `ManagedItemCollection` abstracts common properties of `Plan`, `Report`, `RiskCollection` and `IssueCollection`.

As described in [[!OSLC-Shapes]], the representation of a property defined in a resource shape affects the result of a GET request. PROMCODE uses 'inline' representation for two properties, i.e., the representation of the property `targets` of an `Artifact` resource and the representation of the property `observes` of a `Measurement` resource. Both of these properties link the subject resources to `Measure` resources.  Even though `Measure` resources are resources, they describe values in a similar way to decimals. Defining the representations of these properties to 'inline' establishes the similarity. It avoids additional network traffic to access the values that would occur if 'reference' representation is used.

<!--
When a first resource is linked to a second resource by a property of the first resource, and the representation of the property is 'inline', a GET request to the first resource returns the representation of the first resource that imbeds the representation of the second resource.  There are two such cases in PROMCODE, i.e., the representations of the property `targets` of an `Artifact` resource and the representation of the property `observes` of a `Measurement` resource. For all other properties, their representations are either not defined i.e, N/A, or defined as 'reference' or 'Either'. If the representation is 'reference', a GET request to the first resource returns the representation that contains URI of the second resource. If it is 'Either', an implementation determines its representation.
-->

<!--
he intent is to define resources needed to support project management information exchange under software supply chain. 
	The resource formats are intended to define a high-level resource that can be specialized by enterprise architecture, analysis or design artifacts. The approach to supporting these
	scenarios is to delegate operations, as driven by service provider
	contributed user interfaces, as much as possible and not require a service
	provider to expose its complete data model and application logic.
-->

### Terminology{.informative}
		
<p>Terminology is based on OSLC Core Overview [[!OSLCCore3]] , 
W3C Linked Data Platform [[!LDP]], 
W3C's Architecture of the World Wide Web [[!WEBARCH]],
Hyper-text Transfer Protocol [[!HTTP11]]. 
Terminology for this specification is defined in part 1 of the multi-part specification.</p>


### Conventions
In this section, Resource Shape is represented in RDF+Turtle format. The following common URI prefixes are used throughout this section.

    @prefix dcterms: <http://purl.org/dc/terms/> .
    @prefix oslc: <http://open-services.net/ns/core#> .
    @prefix oslc_promcode: <http://open-services.net/ns/promcode#> .
    @prefix rdf: <http://www.w3.org/1999/02/22-rdf-syntax-ns#> .
    @prefix rdfs: <http://www.w3.org/2000/01/rdf-schema#> .
    @prefix xml: <http://www.w3.org/XML/1998/namespace> .
    @prefix xsd: <http://www.w3.org/2001/XMLSchema#> .


## Resource Constrains

This section specifies the constraints for the PROMCODE resources. 
The resource properties are not limited to the ones defined in this specification, PROMCODE Servers may provide additional properties. 
It is recommended that any additional properties exist in their own unique namespace and not use the namespaces defined in these specifications.

### Artifact
An artifact is a work product that is produced in a project. An artifact may be physical or digital.

<div title='Shape of Artifact' 
 data-include='./artifactshape.ttl' 
 data-oninclude='shapeToSpec' 
 data-include-sync='true' 
 data-include-replace='true' 
 data-include-format='html'></div> 

### IssueCollection
An IssueCollection is a resource which is a subclass of ManagedItemCollection. An IssueCollection only collects Issues. All of Issues raised in a project should be collected by an IssueCollection.

<div title='Shape of IssueCollection' 
 data-include='./issuecollectionshape.ttl' 
 data-oninclude='shapeToSpec' 
 data-include-sync='true' 
 data-include-replace='true' 
 data-include-format='html'></div> 

### Issue
An issue is a situation that must be resolved in order to meet the objectives of a project. Failure to resolve the situation may result in negative consequences for the project, such as a schedule delay.

<div title='Shape of Issue' 
 data-include='./issueshape.ttl' 
 data-oninclude='shapeToSpec' 
 data-include-sync='true' 
 data-include-replace='true' 
 data-include-format='html'></div> 

### ManagedItemCollection

A managed item collection is container of managed items. Any combination of subclass such as a scope item, work item, artifact or issue can be hold in a ManagedItemCollection as a snapshot. ManagedItemCollection has concrete subclasses such as Plan, Report and IssueCollection.

<div title='Shape of ManagedItemCollection' 
 data-include='./manageditemcollectionshape.ttl' 
 data-oninclude='shapeToSpec' 
 data-include-sync='true' 
 data-include-replace='true' 
 data-include-format='html'></div> 

### ManagedItem

A managed item is a scope item, work item, artifact, issue, or some other entity that is part of a project. Managed item resources use dcterms:type to specify concrete subclasses. This practice is deprecated in OSLC Core 3.0.

<div title='Shape of ManagedItem' 
 data-include='./manageditemshape.ttl' 
 data-oninclude='shapeToSpec' 
 data-include-sync='true' 
 data-include-replace='true' 
 data-include-format='html'></div> 

### Measure
A measure is an observation of some measurable aspect of an artifact. 

<div title='Shape of Measure' 
 data-include='./measureshape.ttl' 
 data-oninclude='shapeToSpec' 
 data-include-sync='true' 
 data-include-replace='true' 
 data-include-format='html'></div> 

### Measurement
A measurement measures some aspect of an artifact at some point in time. 

<div title='Shape of Measurement' 
 data-include='./measurementshape.ttl' 
 data-oninclude='shapeToSpec' 
 data-include-sync='true' 
 data-include-replace='true' 
 data-include-format='html'></div> 

### Plan
A Plan is a resource which is a subclass of ManagedItemCollection to describe a plan, which is agreed between an acquirer and a supplier at project initiation. A plan consists of ScopeItems, WorkItems, Artifacts, Targets and Measures.

<div title='Shape of Plan' 
 data-include='./planshape.ttl' 
 data-oninclude='shapeToSpec' 
 data-include-sync='true' 
 data-include-replace='true' 
 data-include-format='html'></div> 

### Project
A project is software development work to achieve some business goal.

<div title='Shape of Project' 
 data-include='./projectshape.ttl' 
 data-oninclude='shapeToSpec' 
 data-include-sync='true' 
 data-include-replace='true' 
 data-include-format='html'></div> 

### Report
A Report is a resource which is a subclass of ManagedItemCollection to describe a report. A Report is associated to corresponding Plan.

<div title='Shape of Report' 
 data-include='./reportshape.ttl' 
 data-oninclude='shapeToSpec' 
 data-include-sync='true' 
 data-include-replace='true' 
 data-include-format='html'></div> 

### RiskCollection

<div title='Shape of RiskCollection' 
 data-include='./riskcollectionshape.ttl' 
 data-oninclude='shapeToSpec' 
 data-include-sync='true' 
 data-include-replace='true' 
 data-include-format='html'></div> 

### Risk

<div title='Shape of Risk' 
 data-include='./riskshape.ttl' 
 data-oninclude='shapeToSpec' 
 data-include-sync='true' 
 data-include-replace='true' 
 data-include-format='html'></div> 

### ScopeItem
A ScopeItem defines the work to be included in or excluded from a project. It defines the boundaries of the project.

<div title='Shape of ScopeItem' 
 data-include='./scopeitemshape.ttl' 
 data-oninclude='shapeToSpec' 
 data-include-sync='true' 
 data-include-replace='true' 
 data-include-format='html'></div> 



### WorkItem
A work item describes work to be performed in a project delivery contract. It adds detail to the description of work that is described by a scope item. These details typically include cost, schedule, and resource requirements. The set of all work items in a project form a work breakdown structure.

<div title='Shape of WorkItem' 
 data-include='./workitemshape.ttl' 
 data-oninclude='shapeToSpec' 
 data-include-sync='true' 
 data-include-replace='true' 
 data-include-format='html'></div> 

## Conformance
  <p>PROMCODE servers MUST follow the constraints defined here where required, and with the meanings defined here.</p>
  <p>PROMCODE servers MAY provide additional constraints for specific purposes.</p>

