# PROMCODE Domain Model Specification{.informative}
## Domain Model

<a href="#fig-domain-model"></a> illustrates PROMCODE Domain Model
denoted by a UML class diagram.
<figure id="fig-domain-model">
<img src="img/DomainModel.png" width="100%"/>
<figcaption>PROMCODE Domain Model</figcaption>
</figure>

In this figure, if no multiplicity is shown on an association end, it
implies a multiplicity of zero to unlimited (0 .. *). The multiplicity
of an attribute is also omitted for simplification. While its default
is a multiplicity of zero to one (0 .. 1), there are exceptional cases
where the multiplicity is exactly 1 in which it will be explicitly
described as such in the subsequent part of this section.

Each of the following subsections describes each class in the domain
model. A name of class starts with a capital letter such as ScopeItem,
WorkItem, Artifact, and so on. We will use a class name as a countable
noun to denote an instance entity of the class such as a ScopeItem,
WorkItems, this Artifact, and so on.

### ScopeItem

A ScopeItem is an entity that represents a scope of work from the
acquirer's view of a software development contract. It represents a
unit of value to be accomplished by the software suppliers in the
contract will develop. For example, it may represent a function
required, a use case in which the software will be used, a requirement
which the acquirer expects, or a screen which will provide some
concrete function to the user of the software.

A ScopeItem is not an activity and therefore it cannot be started nor
ended. A ScopeItem has size property that is used to determine a
contract size between an acquirer and a supplier. This property is not
used to track the progress of work. In this sense, a ScopeItem is very
different from an Artifact or a WorkItem.

An acquirer can use a set of ScopeItems as managed units to manage a
whole scope of development. Both an acquirer and a supplier also use a
set of ScopeItems to estimate the scale of development and so the size
of each ScopeItem should be estimated. There should be agreement
between an acquirer and a supplier on what kind of ScopeItem should be
used and on how large each ScopeItem is. Change of some ScopeItem or
its estimated size needs another agreement.  A ScopeItem can be
decomposed into finer grained ScopeItems to be used in detailed
management. In that case, a coarse grained ScopeItem may be used to
aggregate a set of finer grained ScopeItems.

- Super Class
    - ManagedItem
- Attributes
    - plannedSize: Decimal [0 .. 1]
        - An estimated size agreed by both an acquirer and a supplier. The metric and unit of size should be preliminarily agreed on between an acquirer and a supplier. They can be specified as metricOfScopeItemSize and unitOfScopeItemSize of a Project if necessary.
    - actualSize: Decimal [0 .. 1]
        - An actual size agreed by both an acquirer and a supplier.
- Links
    - isPartOf: ScopeItem [0 .. 1]
        - An ancestor of this ScopeItem.

### WorkItem

A work item describes an activity to be performed in a software
development contract. It adds details to the description of the work
that is described by a scope item. These details typically include
cost, schedule, and resource requirements. The set of all work items
in a project forms a work breakdown structure.

A WorkItem is an entity to represent the supplier's internal activity. For example, it may represent a development phase such as analysis, design, implementation, or test. It may also represent a finer grained activity such as document writing, reviewing, or coding.
A WorkItem is a managed unit of activity required to implement a ScopeItem or to produce an Artifact.

Progress of a WorkItem is managed by comparing planned and actual dates on which it is started and ended.

A WorkItem can be decomposed into finer grained WorkItems to be used in detailed management. A coarse grained WorkItem is used to aggregate a set of finer grained WorkItems.

- Super Class
    - ManagedItem
- Attributes
    - plannedStartDate: DateTime [0 .. 1]
        - A planned date to start this WorkItem.
    - actualStartDate: DateTime [0 .. 1]
        - An actual date to start this WorkItem.
    - plannedEndDate: DateTime [0 .. 1]
        - A planned date to end this WorkItem.
    - actualEndDate: DateTime [0 .. 1]
        - An actual date to end this WorkItem.
- Links
    - representedBy: Person [0 .. 1]
        - A person responsible for the progress of this WorkItem who may or may not actually do this WorkItem.
    - isPartOf: WorkItem [0 .. 1]
        - An ancestor of this WorkItem.
    - requiredBy: ScopeItem [0 .. 1]
        - A ScopeItem such that this WorkItem is required to implement it.
    - requiredBy: Artifact [*]
        - Artifacts such that this WorkItem is required to produce them. For example, producing specification documents requires interviewing users, writing the initial version, reviewing, reflecting the review comments, approving, and so on.

### Artifact

An artifact is a work product that is produced in a project such as design documents, source code, test report, and so on. An artifact may be physical or digital.

An Artifact is produced for a WorkItem or a ScopeItem.

An Artifact can be measured using Measure, and their measured values may vary at each point of time on a Project. The quality of an Artifact is managed by comparing targeted and actual Measures.

An Artifact can be decomposed into finer grained Artifacts to be used in detailed management. A coarse grained Artifact may be used to aggregate a set of finer grained Artifacts.

- Super Class
    - ManagedItem
- Links
    - isPartOf: Artifact [0 ..1]
        - An ancestor of this Artifact.
    - producedFor: WorkItem [*]
        - WorkItems which require to produce this Artifact.
    - producedFor: ScopeItem [*]
        - ScopeItems which require to produce this Artifact.
    - targets: Measure [*]
        - Measures planned for this Artifact. Before project execution, the acquirer and the supplier determine which type of measure should be used. Once selected, the measures are traced until project completion. One Artifact can target zero or more Measures.

### Risk

A risk is a potential problem that must be controlled before it occurs in order to meet the objectives of a project. 
Failure to control the situation may result in negative consequences for the project, such as a schedule delay. 

After a Risk actually occurs, it typically becomes an Issue.

- Super Class
    - ManagedItem
- Attributes
    - identifiedDate: DateTime [0 .. 1]
        - An identified date of this Risk.
- Links
    - identifiedBy: ManagedItem [*]
        - ManagedItems which identify this Risk. A Risk may be identified by one or more ManagedItems.
    - stateOfRisk: State [0 .. 1]
        - A state of this Risk.

### Issue

An issue is a situation that must be resolved in order to meet the objectives of the project. Failure to resolve the situation may result in negative consequences for the project, such as a schedule delay.

- Super Class
    - ManagedItem
- Attributes
    - raisedDate: DateTime [0 .. 1]
        - A raised date of this Issue.
- Links
    - raisedBy: ManagedItem [*]
        - ManagedItems which raise this Issue. An issue may be raised by one or more ManagedItems.
    - stateOfIssue: State [0 .. 1]
        - A state of this Issue.

### ManagedItem

ManageItem is a super class which abstracts five classes, that is, ScopeItem, WorkItem, Artifact, Risk, and Issue.

- Attributes
    - identifier: String [1]
        - An identifier of this ManagedItem.
    - sequenceNumber: Decimal [0 .. 1]
        - A unique number which represents an order of instances in each subclass of this ManagedItem.
    - title: String [0 .. 1]
        - A name of this ManagedItem.
    - description: String [0 ..  1]
        - A text which describes of this ManagedItem.

### Plan

A plan is a collection, or a snapshot, of managed entities which is agreed on between an acquirer and a supplier at project initiation and at the timing when a plan is changed. 

A Plan is a ManagedItemCollection which is a collection of planned ScopeItems, WorkItems, and Artifacts together with targeting Measures. 

- Super Class
    - ManagedItemCollection


### Report

A report is a collection, or a snapshot, of managed entities which is created by a supplier for project monitoring. 

A Report is a ManagedItemCollection which is a collection of ScopeItems, WorkItems, and Artifacts together with associated Measurements and Measures. It represents the situation of the Project on a specific date. 

- Super Class
    - ManagedItemCollection
- Links
    - correspondsTo: Plan [0 .. 1]
        - A Plan of this Report. A Report is created to the corresponding Plan. If the Plan is changed, the Report is created to the new Plan.

### RiskCollection

A risk collection is a collection, or a snapshot, of risks. 

Only Risks can be collected in a RiskCollection. It may collect all
Risks of the Project on a specific date, all Risks of some category
such as in certain state or with priority above some value, and all
Risks related to specific ScopeItem.

- Super Class
    - ManagedItemCollection

### IssueCollection

An issue collection is a collection, or a snapshot, of issues. 

Only Issues can be collected in an IssueCollection. It may collect all
Issues of the Project on a specific date, all Issues of some category
such as in certain state or with priority above some value, and all
Issues related to specific ScopeItem.

- Super Class
    - ManagedItemCollection

### ManagedItemCollection

ManagedItemCollection is a super class which abstracts four kinds of collections of managed entities, that is, Plan, Report, RiskCollection, and IssueCollection. A ManagedItemCollection must belong to a Project. 

- Attributes
    - identifier: String [1]
        - An identifier of this ManagedItemCollection.
    - title: String [0 .. 1]
        - A name of this ManagedItemCollection.
    - date: DateTime [0 ..  1]
        - A date on which this ManagedItemCollection collects ManagedItems. More specific definition of date is left to a project.
- Links
    - collects: ManagedItem [*]
        - ManagedItems included in this ManagedItemCollection. A ManagedItemCollection collects any type of ManagedItems such as ScopeItems, WorkItems, Artifacts, Risks, and Issues.
    - belongsTo: Project [1]
        - A Project which this ManagedItemCollection belongs to. A Project has several snapshots until completion. Sometimes a supplier or an acquirer operates several Projects in parallel. The supplier or the acquirer needs to identify which snapshot belongs to which Project.

### Measure

A measure is an observation of some measurable quality aspect of an artifact.

A Measure has a metric such as "number of lines of codes (LOC)", "number of found bugs", and so on.

It also has a unit which defines the unit of the numbered value, for example, "1" means one line or one kilo lines. A Measure must be either targeted by one Artifact or observed by one Measurement.

- Attributes
    - title: String [0 .. 1]
        - A name of this Measure.
    - value: Decimal [1]
        - A value of this Measure.
- Links
    - metric: Metric [0 .. 1]
        - A metric of this Measure.
    - unitOfMeasure: UnitOfMeasure [0 .. 1]
        - A unit of this Measure.

### Measurement

A measurement links between an artifact and actual measures of it. It also represents the date on which the measures are taken.

- Attributes
    - date: DateTime [1]
        - A date on which an Artifact is measured.
- Links
    - observes: Measure [*]
        - Measures measured by this Measurement. One Measurement can measure zero or more Measures.
    - measures: Artifact [1]
        - An Artifact measured by this Measurement.

### Project

A software development project is a collaborative activity to be executed in a fixed time period and to produce software systems and/or products.

A Project represents the information of the whole project such as the name of the project, the descriptions of the project, and progress of the whole project. 
A Project also specifies the Metric and the unit of size of ScopeItems because they should be unique in a project.

- Attributes
    - identifier: String [1]
        - An identifier of this Project.
    - title: String [0 .. 1]
        - A name of this Project.
    - description: String [0 .. 1]
        - A text which describes of this Project.
    - plannedStartDate: DateTime [0 .. 1]
        - A planned date to start this Project.
    - actualStartDate: DateTime [0 .. 1]
        - An actual date to start this Project.
    - plannedEndDate: DateTime [0 .. 1]
        - A planned date to end this Project.
    - actualEndDate: DateTime [0 .. 1]
        - An actual date to end this Project.
- Links
    - metricOfScopeItemSize: Metric [0 .. 1]
        - A metric of size of ScopeItems in this Project.
    - unitOfScopeItemSize: UnitOfMeasure [0 .. 1]
        - A unit of size of ScopeItems in this Project.

## Samples of Two Project Models

### Applying to Progress Management

Table 1 shows a typical progress management table. The table describes the status of implementing Functions defined in the first column. Each Function is divided into a collection of Sub Functions.  Each Sub Function has phases of Analysis, Design, and Coding activities. Note that the real management tables are more complex than shown in in real cases. Function-Sub Function forms a tree structure with several levels. There are more activities required to implement Sub Functions.

Table 1 only shows the essential structure of real management tables.

<center>
<table border="1" style="text-align:center">
<caption>Table 1 Example of Progress Management Table</caption>
<tr><th rowspan="2">Function</th><th rowspan="2" colspan="2">Sub Function</th><th colspan="2">Analysis</th><th colspan="2">Design</th><th colspan="2">Coding</th></tr>
<tr><th>Start</th><th>End</th><th>Start</th><th>End</th><th>Start</th><th>End</th></tr>
<tr><td rowspan="4">A</td><td rowspan="2">A1</td><td>Planned</td><td>6/4</td><td>6/11</td><td>6/12</td><td>6/19</td><td>6/20</td><td>6/27</td></tr>
<tr><td>Actual</td><td>6/4</td><td>6/10</td><td>6/11</td><td>6/19</td><td>6/20</td><td>6/26</td></tr>
<tr><td rowspan="2">A2</td><td>Planned</td><td>6/4</td><td>6/11</td><td>6/12</td><td>6/19</td><td>6/20</td><td>6/25</td></tr>
<tr><td>Actual</td><td>6/4</td><td>6/12</td><td>6/13</td><td>6/20</td><td>6/21</td><td>6/26</td></tr>
<tr><td rowspan="2">B</td><td rowspan="2">B1</td><td>Planned</td><td>6/4</td><td>6/11</td><td>6/12</td><td>6/19</td><td>6/20</td><td>6/27</td></tr>
<tr><td>Actual</td><td>6/4</td><td>6/12</td><td>6/13</td><td>6/20</td><td>6/21</td><td>6/28</td></tr>
</table>
</center>

<a href='#fig-example-project-model'></a> illustrates the corresponding project model. Function and Sub Function are subclasses of ScopeItem, and the Analysis, Design, and Coding activities are subclasses of WorkItem. A Function is decomposed into a collection of Sub Functions which have three kinds of required WorkItems for implementation. This structure indicates that all project management data in Table 1 can be represented as instances of the PROMCODE Domain Model classes of ScopeItem and WorkItem.

<figure id="fig-example-project-model">
<img src="img/example-project-model.png"/>
<figcaption>Example of Project Model for Progress Management</figcaption>
</figure>

### Applying Quality Management

Table 2 shows a typical quality management table. Main managed entity is Module which is grouped under Requirement. Each Module is measured using several KPIs including lines of code, number of test cases, and number of defects found.

<center>
<table border="1" style="text-align:center">
<caption>Table 2 Example of Quality Management Table</caption>
<tr><th rowspan="2">Requirement</th><th rowspan="2">Module</th><th colspan="2">Line of Code</th><th colspan="2">#Test Case</th><th colspan="2">#Defect</th></tr>
<tr><th>Target</th><th>Actual</th><th>Target</th><th>Actual</th><th>Target</th><th>Actual</th></tr>
<tr><td rowspan="2">R1</td><td>M1-1</td><td>2,000</td><td>2,130</td><td>60</td><td>62</td><td>5</td><td>5</td></tr>
<tr><td>M1-2</td><td>1,500</td><td>1,450</td><td>45</td><td>43</td><td>3</td><td>2</td></tr>
<tr><td rowspan="2">R2</td><td>M2-1</td><td>2,000</td><td>1,980</td><td>60</td><td>65</td><td>5</td><td>4</td></tr>
<tr><td>M2-2</td><td>1,000</td><td>950</td><td>30</td><td>35</td><td>2</td><td>2</td></tr>
</table>
</center>


<a href="#fig-example-project-model-quality"></a> illustrates the corresponding project model. Requirement is a subclass of ScopeItem and Module is a subclass of Artifact. A Requirement is used to group Modules that implement it.  The structure indicates that all project management data in Table 2 can be represented as instances of PROMCODE Domain Model classes of ScopeItem, Artifact, and Measure.

<figure id="fig-example-project-model-quality">
<img src="img/example-project-model-quality.png"/>
<figcaption>Example of Project Model for Quality Management</figcaption>
</figure>

