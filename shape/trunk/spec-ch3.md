# PROMCODE Domain Model Specification
## Domain Model
<a href="#fig-domain-model"></a> illustrates PROMIS Domain Model.
<figure id="fig-domain-model">
<img src="img/DomainModel.png" width="80%"/>
<figcaption>PROMCODE Domain Model</figcaption>
</figure>

In this figure, if no multiplicity is shown on an association end, it
implies a multiplicity of zero to unlimited (0 .. *). The multiplicity
of an attribute is also omitted for simplification. While its default
is a multiplicity of zero to one (0 .. 1), there are exceptional cases
where the multiplicity is exactly 1 in which it will be explicitly
described as such in the following part of this section.  Each of the
following subsections describes each class in the domain model.


### ScopeItem

A scope item defines the work to be included in or excluded from a
Project. It defines the boundaries of the Project.

A ScopeItem is an entity that represents a scope of work from the
acquirer’s view of a software development contract. It represents a
unit of value to be accomplished by the software suppliers in the
contract will develop. For example, it may represent a function
required, a use case in which the software will be used, a requirement
which the acquirer expects, or a screen which will provide some
concrete function to the user of the software.

Because a ScopeItem is not an activity, it cannot be started nor
ended. Because it is not a produced artifact, it does not represent
any measurable entity.

The acquirer can use a set of ScopeItems as managed units to manage a
whole scope of development. Both the acquirer and suppliers also use a
set of ScopeItems to estimate the scale of development and so the size
of each ScopeItem should be estimated. There should be agreement
between the acquirer and suppliers on what kind of ScopeItem should be
used and on how large each ScopeItem is. A change of some ScopeItem or
its estimated size needs another agreement.
A ScopeItem can be decomposed into finer grained ScopeItems to be used in detailed management. In that case, a coarse grained ScopeItem may be used to aggregate a set of finer grained ScopeItems.

1. Super Class
    - ManagedItem
1. Attributes
    1. plannedSize: Decimal [0 .. 1]
		- An estimated size agreed by both acquirer and supplier. The metric and unit of size should be preliminarily agreed between the acquirer and suppliers. They can be specified as metricOfScopeItemSize and unitOfScopeItemSize of a Project if necessary.
	1. actualSize: Decimal [0 .. 1]
		- An actual size agreed by both acquirer and supplier.
1. Links
	1. isPartOf: ScopeItem [0 .. 1]
		- An ancestor of this ScopeItem.



### WorkItem

A work item describes an activity to be performed in a software development contract. It adds detail to the description of work that is described by a ScopeItem. These details typically include cost, schedule, and resource requirements. The set of all WorkItems in a Project form a work breakdown structure.

A WorkItem is an entity to represent the supplier’s internal activity. For example, it may represent a development phase such as analysis, design, implementation, or test. It may also represent a finer grained activity such as document writing, reviewing, or coding.
A WorkItem is a managed unit of activity required to implement a ScopeItem or to produce an Artifact.

Progress of a WorkItem is managed by comparing planned and actual dates on which it is started and ended.

A WorkItem can be decomposed into finer grained WorkItems to be used in detailed management. A coarse grained WorkItem is used to aggregate a set of finer grained WorkItems.

1. Super Class
	- ManagedItem
1. Attributes
	1. plannedStartDate: DateTime [0 .. 1]
		- A planned date to start this WorkItem.
	1. actualStartDate: DateTime [0 .. 1]
		- An actual date to start this WorkItem.
	1. plannedEndDate: DateTime [0 .. 1]
		- A planned date to end this WorkItem.
	1. actualEndDate: DateTime [0 .. 1]
		- An actual date to end this WorkItem.
1. Links
	1. representedBy: Person [0 .. 1]
		- A person responsible for the progress of this WorkItem who may or may not actually do this WorkItem.
	1. isPartOf: WorkItem [0 .. 1]
		- An ancestor of this WorkItem.
	1. requiredBy: ScopeItem [0 .. 1]
		- A ScopeItem such that this WorkItem is required to implement it.
	1. requiredBy: Artifact [*]
		- Artifacts such that this WorkItem is required to produce them. For example, producing specification documents requires interviewing users, writing the initial version, reviewing, reflecting the review comments, approving, and so on.



### Artifact

An artifact is a work product that is produced in a Project such as design documents, source code, test report, and so on. An Artifact may be physical or digital.

An Artifact is produced for a WorkItem or a ScopeItem.

An Artifact can be measured using some measure, and their measured values may vary at each point of time on a Project. The quality of an Artifact is managed by comparing planned and actual measures.

An Artifact can be decomposed into finer grained Artifacts to be used in detailed management. A coarse grained Artifact may be used to aggregate a set of finer grained Artifacts.

1. Super Class
	- ManagedItem
1. Links
	1. isPartOf: Artifact [0 ..1]
		- An ancestor of this Artifact.
	1. producedFor: WorkItem [*]
		- WorkItems which require to produce this Artifact.
	1. producedFor: ScopeItem [*]
		- ScopeItems which require to produce this Artifact.



### Issue

An Issue is a situation that must be resolved in order to meet the objectives of a Project. Failure to resolve the situation may result in negative consequences for the Project, such as a schedule delay.

1. Super Class
	- ManagedItem
1. Attributes
	1. raisedDate: DateTime [0 .. 1]
		- A raised date of this Issue.
1. Links
	1. raisedBy: ManagedItem [*]
		- ManagedItems which raise this Issue. An issue may be raised by one or more ManagedItems.
	1. stateOfIssue: State [0 .. 1]
		- A state of this Issue.



### Risk

A Risk is a potential problem that must be controlled before it occurs in order to meet the objectives of a Project. Failure to control the situation may result in negative consequences for the Project, such as a schedule delay. After a Risk actually occurs, it typically becomes an Issue.

1. Super Class
	- ManagedItem
1. Attributes
	1. identifiedDate: DateTime [0 .. 1]
		- An identified date of this Risk.
1. Links
	1. identifiedBy: ManagedItem [*]
		- ManagedItems which identify this Risk. A Risk may be identified by one or more ManagedItems.
	1. stateOfRisk: State [0 .. 1]
		- A state of this Risk.



### ManagedItem

ManageItem is a super class which abstracts five kinds of managed entities, that is, ScopeItem, WorkItem, Artifact, Issue, and Risk.

1. Attributes
	1. Identifier: String [1]
		- An identifier of this ManagedItem.
	1. Title: String [0 .. 1]
		- A name of this ManagedItem.
	1. Description: String [0 ..  1]
		- A text which describes of this ManagedItem.



### ManagedItemCollection

A managed item collection is a collection of ManagedItems with a specific concern. Any type of ManagedItems, that is, ScopeItems, WorkItems, Artifacts, Issues, or Risks can be collected in a ManagedItemCollection as a snapshot on a specified date. ManagedItemCollection has four concrete subclasses such as Plan, Report, IssueCollection, and RiskCollection. A ManagedItemCollection necessary belongs to a Project. 

1. Attributes
	1. Identifier: String [1]
		- An identifier of this ManagedItemCollection.
	1. Title: String [0 .. 1]
		- A name of this ManagedItemCollection.
	1. date: DateTime [0 ..  1]
		- A date on which this ManagedItemCollection collects ManagedItems.
1. Links
	1. collects: ManagedItem [*]
		- ManagedItems included in this ManagedItemCollection. A ManagedItemCollection collects any type of ManagedItems such as ScopeItems, WorkItems, Artifacts, Issues, or Risks.
	1. belongsTo: Project [1]
		- A Project which this ManagedItemCollection belongs to. A Project has several snapshots until completion. Sometimes a supplier or an acquirer operates several Projects in parallel. The supplier or the acquirer identifies which snapshot should belong to a Project.



### Plan

A plan is a collection, or a snapshot, of ManagedItems which is agreed between the acquirer and suppliers at project initiation. A Plan is a ManagedItemCollection which is typically a collection of planned ScopeItems, WorkItems, and Artifacts together with associated Targets and Measures. However, a Plan may collect any type of ManagedItems.

1. Super Class
	- ManagedItemCollection




### Report

A report is a collection, or a snapshot, of ManagedItems which is submitted by a supplier for project monitoring. A Report is a ManagedItemCollection which is typically a collection of ScopeItems, WorkItems, and Artifacts together with associated Measurements and Measures. However, a Report may collect any type of ManagedItems. It represents the situation of the Project on a specific date. 

1. Super Class
	- ManagedItemCollection
1. Links
	1. correspondsTo: Plan [0 .. 1]
		- A Plan of this Report. A Report is submitted to the corresponding Plan. If the Pan is changed, the Report is submitted to the new Pan



### IssueCollection

An issue collection is a collecton, or a snapshot, of Issues. Only Issues can be collected in an IssueCollection. It may collects all Issues of the Project on a specific date, however, it also may collect Issues of some category, such as status, priority, related ScopeItem, and so on.

1. Super Class
	- ManagedItemCollection



### RiskCollection

A RiskCollection is a collection, or a snapshot, of Risks. Only Risks can be collected in a RiskCollection. It may collect all Risks of the Project on a specific date, however, it also may collect Risks of some category, such as status, priority, related ScopeItem, and so on.

1. Super Class
	- ManagedItemCollection



### Measure

A Measure is an observation of some measurable quality aspect of an Artifact.

A Measure has a metric such as “number of lines of codes (LOC)”, “number of found bugs”, and so on.

It also has a unit type which designate what is the unit of the numbered value, for example, whether “1” means one line or one kilo lines. A Measure must be determined by one Target or observed by one Measurement.

1. Attributes
	1. title: String [0 .. 1]
		- A name of this Measure.
	1. value: Decimal [1]
		- A value of this Measure..
1. Links
	1. metric: Metric [0 .. 1]
		- A metric of this Measure.
	1. unitOfMeasure: UnitOfMeasure [0 .. 1]
		- A unit type of this Measure.



### Measurement

A Measurement links between an Artifact and actual measures of it. It also represents the date on which the measures are measured.

1. Attributes
	- Date: DateTime [1]
		- A date on which an Artifact is measured.
1. Links
	1. observes: Measure [*]
		- Measures measured by this Measurement. One Measurement can measure zero or more Measures.
	1. measures: Artifact [1]
		- An Artifact measured by this Measurement.



### Target

A Target links between an Artifact and planned measures which should be achieved by a supplier until the Project completes.

1. Links
	1. determines: Measure [*]
		- Measures planned by this Target. Before project execution, the acquirer and the supplier determine which type of measure should be used. Once selected, the measures are traced until project completion. One Target can plan zero or more Measures.
	1. definedFor: Artifact [1]
		- An Artifact for which this Target is defined. Before project execution, the acquirer and the supplier define a criterion for an Artifact. The criterion may relate quality assurance. The supplier makes effort to achieve the criteria until project completion. Some Artifact may define no criterion.



### Project

A Project is a container for information of the whole project such as the name of the project, the descriptions of the project, and progress of the whole project. A Project also specifies the metric and the unit type of size of ScopeItems because they should be unique in a project.

1. Attributes
	1. identifier: String [1]
		- An identifier of this Project.
	1. title: String [0 .. 1]
		- A name of this Project.
	1. description: String [0 .. 1]
		- A text which describes of this Project.
	1. plannedStartDate: DateTime [0 .. 1]
		- A planned date to start this Project.
	1. actualStartDate: DateTime [0 .. 1]
		- An actual date to start this Project.
	1. plannedEndDate: DateTime [0 .. 1]
		- A planned date to end this Project.
	1. actualEndDate: DateTime [0 .. 1]
		- An actual date to end this Project.
1. Links
	1. metricOfScopeItemSize: Metric [0 .. 1]
		- A metric of size of ScopeItems in this Project.
	1. unitOfScopeItemSize: UnitOfMeasure [0 .. 1]
		- A unit type of size of ScopeItems in this Project.




## Samples of Project Models

### Applying to Progress Management

Table 1 shows a typical progress management table. The table describes the status of implementing functions defined in the first column. Each function is divided into a collection of subfunctions.  Each Subfunction has phases of Analysis, Design, and Coding activities. Note that the real management tables are more complex than shown in in real cases. Function-Sub Function forms a tree structure with several levels. There are more activities required to implement SubFunctions.

Table 1 only shows the essential structure of real management tables.

<center>
<table border="1" style="text-align:center">
<caption>Example of Progress Management Table</caption>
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

<a href='#fig-example-project-model'></a> illustrates the corresponding project model. Function and Sub Function are subclasses of ScopeItem, and the Analysis, Design, and Coding activities are subclasses of WorkItem. A Function is decomposed into a collection of SubFunctions which have three kinds of required WorkItems for implementation. This structure indicates that all project management data in Table 1 can be represented as instances of the PROMCODE Domain Model classes of ScopeItem and WorkItem.

<figure id="fig-example-project-model">
<img src="img/example-project-model.png"/>
<figcaption>Example of Project Model for Progress Management</figcaption>
</figure>



### Applying Quality Management

Table 2 shows a typical quality management table. Main managed entity is Module which is grouped under Requirement. Each Module is measured using several KPIs including lines of code, number of test cases, and number of defects found.

<center>
<table border="1" style="text-align:center">
<caption>Example of Quality Management Table</caption>
<tr><th rowspan="2">Requirement</th><th rowspan="2">Module</th><th colspan="2">Line of Code</th><th colspan="2">#Test Case</th><th colspan="2">#Defect</th></tr>
<tr><th>Planned</th><th>Actual</th><th>Planned</th><th>Actual</th><th>Planned</th><th>Actual</th></tr>
<tr><td rowspan="2">R1</td><td>M1-1</td><td>2,0 ..0 ..0 ..</td><td>2,130 ..</td><td>60 ..</td><td>62.</td><td>5</td><td>5</td></tr>
<tr><td>M1-2</td><td>1,50 ..0 ..</td><td>1,450 ..</td><td>45 ..</td><td>43.</td><td>3</td><td>2</td></tr>
<tr><td rowspan="2">R2</td><td>M2-1</td><td>2,0 ..0 ..0 ..</td><td>1,980 ..</td><td>60 ..</td><td>65.</td><td>5</td><td>4</td></tr>
<tr><td>M2-2</td><td>1,0 ..0 ..0 ..</td><td>950 ..</td><td>30 ..</td><td>35.</td><td>2</td><td>2</td></tr>
</table>
</center>


<a href="#fig-example-project-model-quality"></a> illustrates the corresponding project model. Requirement is a subclass of ScopeItem and Module is a subclass of Artifact. A Requirement is used to group Modules that implement it.  The structure indicates that all project management data in Table 2 can be represented as instances of PROMCODE Domain Model classes of ScopeItem, Artifact, and Measure.

<figure id="fig-example-project-model-quality">
<img src="img/example-project-model-quality.png"/>
<figcaption>Example of Project Model for Quality Management</figcaption>
</figure>
