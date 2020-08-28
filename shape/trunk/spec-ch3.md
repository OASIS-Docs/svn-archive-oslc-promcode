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

### ScopeItem

A scope item represents a scope of work from the
acquirer's view of a software development contract. It represents a
unit of value to be accomplished by the software supplier in the
contract. For example, it may represent a function
required, a use case in which the software will be used, a requirement
which the acquirer expects, or a screen which will provide some
concrete functions to the user of the software.
A scope item is not an activity and therefore, cannot be started nor
ended. 

A ScopeItem entity has the size property that is used to determine the size of a
contract between an acquirer and a supplier. This property is not
used to track the progress of work. In this sense, a ScopeItem entity is
different from an Artifact entity or a WorkItem entity.

An acquirer can use a set of ScopeItem entities as managed units to manage a
whole scope of development. Both an acquirer and a supplier also use a
set of ScopeItem entities to track the size of development. Attributes plannedSize and actualSize of a ScopeItem are used for the purpose.  There should be agreement
between an acquirer and a supplier on what kind of ScopeItem entities should be
used and on how large each ScopeItem entity is. Change of a ScopeItem entity or
its estimated size needs a change of the agreement.  A ScopeItem entity can be
decomposed into finer grained ScopeItem entities to be used in detailed
management. In that case, a coarse grained ScopeItem entity may be used to
aggregate a set of finer grained ScopeItem entities.

- Super Class
    - ManagedItem
- Attributes
    - plannedSize: Decimal [0 .. 1]
        - An estimated size agreed by both an acquirer and a supplier. The metric and the unit of size should be preliminarily agreed on between an acquirer and a supplier. They can be specified as metricOfScopeItemSize and unitOfScopeItemSize of a Project entity if necessary.
    - actualSize: Decimal [0 .. 1]
        - An actual size agreed by both an acquirer and a supplier.
- Links
    - isPartOf: ScopeItem [0 .. 1]
        - An ancestor of this ScopeItem entity.

### WorkItem

A work item describes an activity to be performed in a software
development contract. It adds details to the description of the work
that is described by a scope item. These details typically include
cost, schedule, and resource requirements. The set of all work items
in a project forms a work breakdown structure.

A WorkItem entity represents the supplier's internal activity. For example, it may represent a development phase such as analysis, design, implementation, or test. It may also represent a finer grained activity such as document writing, reviewing, or coding.
A WorkItem entity is a managed unit of activity required to implement a ScopeItem entity or to produce an Artifact entity.

Progress of a WorkItem entity is managed by comparing planned and actual dates on which it is started and ended.

A WorkItem entity can be decomposed into finer grained WorkItem entities to be used in detailed management. A coarse grained WorkItem entity is used to aggregate a set of fine grained WorkItem entities.

- Super Class
    - ManagedItem
- Attributes
    - plannedStartDate: DateTime [0 .. 1]
        - A planned date to start this WorkItem entity.
    - actualStartDate: DateTime [0 .. 1]
        - An actual date to start this WorkItem entity.
    - plannedEndDate: DateTime [0 .. 1]
        - A planned date to end this WorkItem entity.
    - actualEndDate: DateTime [0 .. 1]
        - An actual date to end this WorkItem entity.
- Links
    - representedBy: Person [0 .. 1]
        - A person responsible for the progress of this WorkItem entity who may or may not actually do this WorkItem entity.
    - isPartOf: WorkItem [0 .. 1]
        - An ancestor of this WorkItem entity.
    - requiredBy: ScopeItem [0 .. 1]
        - A ScopeItem entity which this WorkItem entity is required to implement.
    - requiredBy: Artifact [*]
        - Artifact entities which this WorkItem entity is required to produce. For example, producing specification documents requires interviewing users, writing the initial version, reviewing, reflecting the review comments, approving, and so on.

### Artifact

An artifact is a work product that is produced in a project such as design documents, source code, test report, and so on. An artifact may be physical or digital. An artifact is produced for a work item or a scope item.

An Artifact entity can be measured using Measure entities, and their measured values may vary at each point of time on a project. The quality of an Artifact entity is managed by comparing targeted and actual Measure entities.

An Artifact entity can be decomposed into finer grained Artifact entities to be used in detailed management. A coarse grained Artifact entity may be used to aggregate a set of finer grained Artifact entities.

- Super Class
    - ManagedItem
- Links
    - isPartOf: Artifact [0 ..1]
        - An ancestor of this Artifact entity.
    - producedFor: WorkItem [*]
        - WorkItem entities which require to produce this Artifact entity.
    - producedFor: ScopeItem [*]
        - ScopeItem entities which require to produce this Artifact entity.
    - targets: Measure [*]
        - Measure entities planned for this Artifact entity. Before project execution, the acquirer and the supplier determine which measure should be used. Once determined, the measures are used as targets of the Artifact entity until project completion. An Artifact entity can have zero or more Measure entities as targets.

### Risk

A risk is a potential problem that must be controlled before it occurs in order to meet the objectives of a project. 
Failure to control the risk may result in a situation that can negatively impact the project, such as a schedule delay and quality problems. 
If a risk actually causes the situation to occur, it typically becomes an issue.

- Super Class
    - ManagedItem
- Attributes
    - identifiedDate: DateTime [0 .. 1]
        - An identified date of this Risk entity.
- Links
    - identifiedBy: ManagedItem [*]
        - ManagedItem entities which identify this Risk entity. A Risk entity may be identified by one or more ManagedItem entities.
    - stateOfRisk: State [0 .. 1]
        - A state of this Risk entity.

### Issue

An issue is a situation that must be resolved to avoid negative impact to the project. Failure to resolve the issue may result in negative consequences to the project, such as a schedule delay and not meeting quality goals.

- Super Class
    - ManagedItem
- Attributes
    - raisedDate: DateTime [0 .. 1]
        - A raised date of this Issue entity.
- Links
    - raisedBy: ManagedItem [*]
        - ManagedItem entities which raise this Issue entity. An Issue entity may be raised by one or more ManagedItem entities.
    - stateOfIssue: State [0 .. 1]
        - A state of this Issue entity.

### ManagedItem

A managed item is one of a scope item, a work item, an artifact, a risk, or an issue.

ManagedItem is a super class which abstracts five classes, that is, ScopeItem, WorkItem, Artifact, Risk, and Issue.

- Attributes
    - identifier: String [1]
        - A unique identifier of this ManagedItem entity.
    - sequenceNumber: Decimal [0 .. 1]
        - A unique number which represents an order of entities in each subclass of this ManagedItem entity.
    - title: String [0 .. 1]
        - A name of this ManagedItem entity.
    - description: String [1]
        - A text which describes of this ManagedItem entity.
    - source: String[0 .. 1]
        - A ManagedItem entity may be created as derived entity of another ManagedItem entity as a source entity. In that case, this property links from the derived entity to the source entity. The value is a string such as a URI that uniquely identifies the source entity.

### Plan

A plan is a collection, or a snapshot, of managed entities which is agreed on between an acquirer and a supplier at the project initiation and on the timing when a plan is changed. 

A Plan entity is a ManagedItemCollection entity which is a collection of planned ScopeItem, WorkItem, and Artifact entities together with targeting Measure entities. 

- Super Class
    - ManagedItemCollection


### Report

A report is a collection, or a snapshot, of managed items which is created by a supplier for project monitoring. 

A Report entity is a ManagedItemCollection entity which is a collection of ScopeItem, WorkItem, and Artifact entities together with associated Measurement entities and Measure entities. It represents the situation of the project on a specific date. 

- Super Class
    - ManagedItemCollection
- Links
    - correspondsTo: Plan [0 .. 1]
        - A Plan entity of this Report entity. A Report entity is created to the corresponding Plan entity. If the Plan entity is changed, the Report entity is created to link to the new Plan entity.
	- includes: Measurement [*]
        - Measurement entities that are included in the Report entity. 

### RiskCollection

A risk collection is a collection, or a snapshot, of risks. 

Only Risk entities can be collected in a RiskCollection entity. It may collect all
Risk entities of the project on a specific date, all Risk entities of some categories
such as those in certain state or those with priority above some value, and all
Risk entities related to the specific ScopeItem entity.

- Super Class
    - ManagedItemCollection

### IssueCollection

An issue collection is a collection, or a snapshot, of issues. 

Only Issue entities can be collected in an IssueCollection entity. It may collect all
Issue entities of the project on a specific date, all Issue entities of some categories
such as those in certain state or those with priority above some value, and all
Issue entities related to the specific ScopeItem entity.

- Super Class
    - ManagedItemCollection

### ManagedItemCollection

A managed item collection is a collection of managed items. Four kinds of such a collection are used: a plan, a report, a risk collection, and an issue collection.

ManagedItemCollection is a super class which abstracts four kinds of collections of managed items, that is, Plan, Report, RiskCollection, and IssueCollection. A ManagedItemCollection entity must collect managed items belonging to only one project. 

- Attributes
    - identifier: String [1]
        - A unique identifier of this ManagedItemCollection entity.
    - title: String [0 .. 1]
        - A name of this ManagedItemCollection entity.
    - description: String [0 ..  1]
        - A text which describes this ManagedItemCollection entity.
    - date: DateTime [0 ..  1]
        - A date on which this ManagedItemCollection entity collects ManagedItem entities. More specific definition of date is left to a project.

    - source: String[0 .. 1]
        - A ManagedItemCollection entity may be created as derived entity of another ManagedItemCollection entity as a source entity. In that case, this property links from the derived entity to the source entity. The value is a string such as a URI that uniquely identifies the source entity.

- Links
    - collects: ManagedItem [*]
        - ManagedItem entities included in this ManagedItemCollection entity. A ManagedItemCollection entity collects any type of ManagedItem entities such as ScopeItem, WorkItem, Artifact, Risk, and Issue entities.
    - belongsTo: Project [1]
        - A Project entity which this ManagedItemCollection entity belongs to. A Project entity has multiple snapshots until completion. Sometimes a supplier or an acquirer may operate multiple Project entities in parallel. The supplier or the acquirer needs to identify which Project entity each snapshot belongs to.

### Measure

A measure is an observation of measurable attribute of an artifact.

A Measure entity has a metric such as "number of lines of codes (LOC)", "number of found bugs", and so on.

It also has a unit which defines the unit of the numbered value, for example, "1" means one line or one kilo lines. A Measure entity must be either targeted by one Artifact entity or observed by one Measurement entity.

- Attributes
    - identifier: String [1]
        - A unique identifier of this Measure entity.
    - title: String [0 .. 1]
        - A name of this Measure entity.
    - description: String [0 ..  1]
        - A text which describes this Measure entity.
    - valueOfMeasure: Decimal [1]
        - A value of this Measure entity.
- Links
    - metricOfMeasure: Metric [0 .. 1]
        - A metric of this Measure entity.
    - unitOfMeasure: Unit [0 .. 1]
        - A unit of this Measure entity.

### Measurement

A Measurement entity links between an Artifact entity and its actual Measure entities. It also represents the date on which the Measure entities are taken.

- Attributes
    - identifier: String [1]
        - A unique identifier of this Measurement entity.
    - title: String [0 .. 1]
        - A name of this Measurement entity.
    - description: String [0 ..  1]
        - A text which describes this Measurement entity.
    - date: DateTime [1]
        - A date on which an Artifact entity is measured.
- Links
    - observes: Measure [*]
        - Measure entities measured by this Measurement entity. One Measurement entity can measure zero or more Measure entities.
    - measures: Artifact [1]
        - An Artifact entity measured by this Measurement entity.

### Project

A software development project is a collaborative activity to be executed in a fixed time period to produce software systems and/or products.

A Project entity represents the information of the whole project such as the name of the project, the descriptions of the project, and progress of the whole project. 
A Project entity also specifies a Metric entity and the unit of size of ScopeItem entities because they should be unique in a project.

- Attributes
    - identifier: String [1]
        - A unique identifier of this Project entity.
    - title: String [0 .. 1]
        - A name of this Project entity.
    - description: String [0 .. 1]
        - A text which describes of this Project entity.
    - plannedStartDate: DateTime [0 .. 1]
        - A planned date to start this Project entity.
    - actualStartDate: DateTime [0 .. 1]
        - An actual date to start this Project entity.
    - plannedEndDate: DateTime [0 .. 1]
        - A planned date to end this Project entity.
    - actualEndDate: DateTime [0 .. 1]
        - An actual date to end this Project entity.
     - source: String[0 .. 1]
        - A Project entity may be created as derived entity of another Project entity as a source entity. In that case, this property links from the derived entity to the source entity. The value is a string such as a URI that uniquely identifies the source entity.

- Links
    - metricOfScopeItemSize: Metric [0 .. 1]
        - A metric of size of ScopeItem entities in this Project entity.
    - unitOfScopeItemSize: Unit[0 .. 1]
        - A unit of size of ScopeItem entities in this Project entity.

### String

A String entity represents a character string.

### DateTime

A DateTime entity represents a date and time.

### Decimal

A Decimal entity represents a decimal number.


## Samples of Two Project-Specific Models

### Applying to Progress Management

Table 1 shows a typical progress management table. The table describes the status of implementing functions defined in the first column. Each function is divided into a collection of sub-functions.  Each sub-function has phases of analysis, design, and coding activities. Note that the real management tables are more complex than shown in the case. Functions and sub-functions form a tree structure with several levels. There are more activities required to implement sub-functions.

Table 1 only shows the essential structure of real management tables.

<center>
<table id="table-example-of-progress-management" border="1" style="text-align:center">
<tr><th rowspan="2">Function</th><th rowspan="2" colspan="2">Sub Function</th><th colspan="2">Analysis</th><th colspan="2">Design</th><th colspan="2">Coding</th></tr>
<tr><th>Start</th><th>End</th><th>Start</th><th>End</th><th>Start</th><th>End</th></tr>
<tr><td rowspan="4">A</td><td rowspan="2">A1</td><td>Planned</td><td>6/4</td><td>6/11</td><td>6/12</td><td>6/19</td><td>6/20</td><td>6/27</td></tr>
<tr><td>Actual</td><td>6/4</td><td>6/10</td><td>6/11</td><td>6/19</td><td>6/20</td><td>6/26</td></tr>
<tr><td rowspan="2">A2</td><td>Planned</td><td>6/4</td><td>6/11</td><td>6/12</td><td>6/19</td><td>6/20</td><td>6/25</td></tr>
<tr><td>Actual</td><td>6/4</td><td>6/12</td><td>6/13</td><td>6/20</td><td>6/21</td><td>6/26</td></tr>
<tr><td rowspan="2">B</td><td rowspan="2">B1</td><td>Planned</td><td>6/4</td><td>6/11</td><td>6/12</td><td>6/19</td><td>6/20</td><td>6/27</td></tr>
<tr><td>Actual</td><td>6/4</td><td>6/12</td><td>6/13</td><td>6/20</td><td>6/21</td><td>6/28</td></tr>
<caption>Table 1 Example of Progress Management Table</caption>
</table>
</center>

<a href="#fig-example-project-model"></a> illustrates the corresponding project-specific model. Function and Sub Function are subclasses of ScopeItem, and the Analysis, Design, and Coding activities are subclasses of WorkItem. A Function is decomposed into a collection of Sub Functions which have three kinds of required WorkItems for implementation. This structure indicates that all project management data in Table 1 can be represented as instances of the PROMCODE Domain Model classes of ScopeItem and WorkItem.

<figure id="fig-example-project-model">
<img src="img/example-project-model.png"/>
<figcaption>Example of Project-Specific Model for Progress Management</figcaption>
</figure>

### Applying Quality Management

Table 2 shows a typical quality management table. Main managed items are modules which are grouped under requirements. Each module is measured using several KPIs including lines of code, number of test cases, and number of defects found.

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


<a href="#fig-example-project-model-quality"></a> illustrates the corresponding project-specific model. Requirement is a subclass of ScopeItem and Module is a subclass of Artifact. A Requirement entity requires to produce some Modules entities.  The structure indicates that all project management data in Table 2 can be represented as instances of PROMCODE Domain Model classes of ScopeItem, Artifact, and Measure.

<figure id="fig-example-project-model-quality">
<img src="img/example-project-model-quality.png"/>
<figcaption>Example of Project-Specific Model for Quality Management</figcaption>
</figure>

