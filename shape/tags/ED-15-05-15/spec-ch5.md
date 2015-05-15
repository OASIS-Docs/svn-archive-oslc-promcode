# PROMCODE Resource Definitions

## Resource Shape

### Conventions
In this section, Resource Shape is represented in RDF+Turtle format. The following common URI prefixes are used throughout this section.

~~~~~{.example}
    @prefix rdf: <http://www.w3.org/1999/02/22-rdf-syntax-ns#> .
    @prefix dcterms: <http://purl.org/dc/terms/> .
    @prefix xsd: <http://www.w3.org/2001/XMLSchema#> .
    @prefix oslc: <http://open-services.net/ns/core#> .
    @prefix ext: <http://ww.w3.org/TODO:extendsShapeNameSpace> .
    @prefix oslc_promcode: <http://open-services.net/ns/promcode#> .
    @prefix shapebase <http://open-services.net/ns/promcode/shapes/1.0/> .
    @prefix ems: <http://open-services.net/ns/ems#> .
~~~~~


### Artifact
An artifact is a work product that is produced in a project. An artifact may be physical or digital.

<div title='Shape of Artifact' 
 data-include='./artifactshape.ttl' 
 data-oninclude='shapeToSpec' 
 data-include-sync='true' 
 data-include-replace='true' 
 data-include-format='html'></div> 



### IssueCollection

An issue collection is container of shared issues. Shared issues of resolved status continue to be included in the collection. Only issue resources can be held by an IssueCollection as a snapshot.

<div title='Shape of IssueCollection' 
 data-include='./issuecollectionshape.ttl' 
 data-oninclude='shapeToSpec' 
 data-include-sync='true' 
 data-include-replace='true' 
 data-include-format='html'></div> 


### Issue

An issue is a situation that must be resolved in order to meet the objectives of a project. Shared issues between an acquirer and a supplier must be managed. Internal issues which can be resolved only by supplier may not be shared. Failure to resolve the situation may result in negative consequences for the project, such as a schedule delay.

<div title='Shape of Issue' 
 data-include='./issueshape.ttl' 
 data-oninclude='shapeToSpec' 
 data-include-sync='true' 
 data-include-replace='true' 
 data-include-format='html'></div> 

### ManagedItemCollection

A managed item collection is container of managed items. Any combination of subclass such as a scope item, work item or artifact can be held by a ManagedItemCollection as a snapshot. ManagedItemCollection has four concrete subclasses such as Plan, Report, IssueCollection and RiskCollection.

<div title='Shape of ManagedItemCollection' 
 data-include='./manageditemcollectionshape.ttl' 
 data-oninclude='shapeToSpec' 
 data-include-sync='true' 
 data-include-replace='true' 
 data-include-format='html'></div> 

### ManagedItem

A managed item is a scope item, work item, artifact, issue, risk or some other entity that is part of a project. Managed item resources use rdf:type to specify concrete subclasses.

<div title='Shape of ManagedItem' 
 data-include='./manageditemshape.ttl' 
 data-oninclude='shapeToSpec' 
 data-include-sync='true' 
 data-include-replace='true' 
 data-include-format='html'></div> 

### Measure

A measure is an observation of some measurable aspect of an artifact. Note that measure resources refer to Metric resources to specify what is being measured.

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
A plan is agreed between an acquirer and a supplier at project initiation. Plan consists of any combination of ScopeItem, WorkItem, Artifact, Target and Measure.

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
A report is submitted by a supplier for project monitoring. The Report consists of any combination of ScopeItem, WorkItem, Artifact, Measurement and Measure. The Report is associated to corresponding Plan.

<div title='Shape of Report' 
 data-include='./reportshape.ttl' 
 data-oninclude='shapeToSpec' 
 data-include-sync='true' 
 data-include-replace='true' 
 data-include-format='html'></div> 

### RiskCollection
A risk collection is container of shared risks. Shared risks of resolved status continue to be included in the collection. Only risk resources can be held by a RiskCollection as a snapshot.

<div title='Shape of RiskCollection' 
 data-include='./riskcollectionshape.ttl' 
 data-oninclude='shapeToSpec' 
 data-include-sync='true' 
 data-include-replace='true' 
 data-include-format='html'></div> 

### Risk
A risk is a potential problem that must be controlled in order to meet the objectives of a project. Shared risks between an acquirer and a supplier must be managed. Internal risks which can be resolved only by supplier may not be shared. Failure to control the situation may result in negative consequences for the project, such as a schedule delay.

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

### Target

A target is attainment criterion at which an artifact should be achieved by a supplier until the project completes.

<div title='Shape of Target' 
 data-include='./targetshape.ttl' 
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



## Vocabulary

<div title='RDF Vocabulary for Template'
 data-include='./vocab.ttl'
 data-oninclude='vocabToSpec'
 data-include-sync='true'
 data-include-replace='true'
 data-include-format='html'></div>
