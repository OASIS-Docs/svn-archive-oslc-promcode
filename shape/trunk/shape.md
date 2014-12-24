% PROMCODE Resource Shape

An appendix of the OASIS OSLC Lifecycle Integration for Project Management of Contracted Delivery (OSLC PROMCODE)

<section id='abstract'>
This defines the definitions of the OSLC PROMCODE defined resources utilizing the OSLC Core Shape Resource definition. Implementations may use these shapes to as a basis for their work, providing their own property additions and additional constraints on OSLC defined properties.
</section>

<section id='sotd'></section>
<section id='toc'></section>

* [Artifact](./shape.html#artifact)
* [IssueCollection](./shape.html#issuecollection)
* [Issue](./shape.html#issue)
* [ManagedItemCollection](./shape.html#manageditemcollection)
* [ManagedItem](./shape.html#manageditem)
* [Measure](./shape.html#measure)
* [Measurement](./shape.html#measurement)
* [Plan](./shape.html#plan)
* [Project](./shape.html#project)
* [Report](./shape.html#report)
* [ScopeItem](./shape.html#scopeitem)
* [Target](./shape.html#target)
* [WorkItem](./shape.html#workitem)

## Conventions
In this section, Resource Shape is represented in RDF+Turtle format. The following common URI prefixes are used throughout this section.

    $ ManagedItem.ttl
    @prefix rdf: <http://www.w3.org/1999/02/22-rdf-syntax-ns#> .
    @prefix dcterms: <http://purl.org/dc/terms/> .
    @prefix xsd: <http://www.w3.org/2001/XMLSchema#> .
    @prefix oslc: <http://open-services.net/ns/core#> .
    @prefix ext: <http://ww.w3.org/TODO:extendsShapeNameSpace> .
    @prefix promcode: <http://open-services.net/ns/promcode#> .
    @prefix shapebase <http://open-services.net/ns/promcode/shapes/1.0/> .

## Artifact
An artifact is a work product that is produced in a project. An artifact may be physical or digital.

<div title='Shape of Artifact' 
 data-include='./artifactshape.ttl' 
 data-oninclude='shapeToSpec' 
 data-include-sync='true' 
 data-include-replace='true' 
 data-include-format='html'></div> 

## IssueCollection
An IssueCollection is a resource which is a subclass of ManagedItemCollection. An IssueCollection only collects a set of Issues.

<div title='Shape of IssueCollection' 
 data-include='./issuecollectionshape.ttl' 
 data-oninclude='shapeToSpec' 
 data-include-sync='true' 
 data-include-replace='true' 
 data-include-format='html'></div> 

## Issue
An issue is a situation that must be resolved in order to meet the objectives of a project. Failure to resolve the situation may result in negative consequences for the project, such as a schedule delay.

<div title='Shape of Issue' 
 data-include='./issueshape.ttl' 
 data-oninclude='shapeToSpec' 
 data-include-sync='true' 
 data-include-replace='true' 
 data-include-format='html'></div> 

## ManagedItemCollection

A managed item collection is container of managed items. Any combination of subclass such as a scope item, work item, artifact or issue can be hold in a ManagedItemCollection as a snapshot. ManagedItemCollection has two concrete subclasses such as Plan and Report.

<div title='Shape of ManagedItemCollection' 
 data-include='./manageditemcollectionshape.ttl' 
 data-oninclude='shapeToSpec' 
 data-include-sync='true' 
 data-include-replace='true' 
 data-include-format='html'></div> 

## ManagedItem

A managed item is a scope item, work item, artifact, issue, or some other entity that is part of a project. Managed item resources use dcterms:type to specify concrete subclasses. This practice is deprecated in OSLC Core 3.0.

<div title='Shape of ManagedItem' 
 data-include='./manageditemshape.ttl' 
 data-oninclude='shapeToSpec' 
 data-include-sync='true' 
 data-include-replace='true' 
 data-include-format='html'></div> 

## Measure
A measure is an observation of some measurable aspect of an artifact. The rate of progress in developing an artifact is assessed by comparing the actual value to the planned value. Note that measure resources use dcterms:type to specify what is being measured. This practice is deprecated in OSLC Core 3.0. This class is related to similar classes in the OSLC EMS vocabulary which should be used instead.

<div title='Shape of Measure' 
 data-include='./measureshape.ttl' 
 data-oninclude='shapeToSpec' 
 data-include-sync='true' 
 data-include-replace='true' 
 data-include-format='html'></div> 

## Measurement
A measurement measures some aspect of an artifact at some point in time. This class is related to similar classes in the OSLC EMS vocabulary which should be used instead.

<div title='Shape of Measurement' 
 data-include='./measurementshape.ttl' 
 data-oninclude='shapeToSpec' 
 data-include-sync='true' 
 data-include-replace='true' 
 data-include-format='html'></div> 

## Plan
A Plan is a resource which is a subclass of ManagedItemCollection to describe a plan.

<div title='Shape of Plan' 
 data-include='./planshape.ttl' 
 data-oninclude='shapeToSpec' 
 data-include-sync='true' 
 data-include-replace='true' 
 data-include-format='html'></div> 

## Project
A project is software development work to achieve some business goal.

<div title='Shape of Project' 
 data-include='./projectshape.ttl' 
 data-oninclude='shapeToSpec' 
 data-include-sync='true' 
 data-include-replace='true' 
 data-include-format='html'></div> 

## Report
A Report is a resource which is a subclass of ManagedItemCollection to describe a report.

<div title='Shape of Report' 
 data-include='./reportshape.ttl' 
 data-oninclude='shapeToSpec' 
 data-include-sync='true' 
 data-include-replace='true' 
 data-include-format='html'></div> 

## ScopeItem

<div title='Shape of ScopeItem' 
 data-include='./scopeitemshape.ttl' 
 data-oninclude='shapeToSpec' 
 data-include-sync='true' 
 data-include-replace='true' 
 data-include-format='html'></div> 

## Target

A target is value which an artifact should be achieved by a supplier until the project completes.

<div title='Shape of Target' 
 data-include='./targetshape.ttl' 
 data-oninclude='shapeToSpec' 
 data-include-sync='true' 
 data-include-replace='true' 
 data-include-format='html'></div> 

## WorkItem
A work item describes work to be performed in a project delivery contract. It adds detail to the description of work that is described by a scope item. These details typically include cost, schedule, and resource requirements. The set of all work items in a project form a work breakdown structure.

<div title='Shape of WorkItem' 
 data-include='./workitemshape.ttl' 
 data-oninclude='shapeToSpec' 
 data-include-sync='true' 
 data-include-replace='true' 
 data-include-format='html'></div> 

LocalWords:  PROMCODE OSLC Lifecycle IssueCollection issuecollection
LocalWords:  ManagedItemCollection manageditemcollection ManagedItem
LocalWords:  manageditem ScopeItem scopeitem WorkItem workitem RDF
LocalWords:  URI ttl rdf dcterms xsd oslc promcode oninclude html
LocalWords:  subclasses
