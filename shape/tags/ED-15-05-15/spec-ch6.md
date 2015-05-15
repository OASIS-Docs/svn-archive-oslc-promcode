# Use Cases and Scenarios

This chapter describes use cases and scenarios for the OSLC PROMCODE
Interface Specification Version 1.0. First section explains when and
where to apply the specification. This chapter is non-normative.

## Usage Context of PROMCODE Interface

The specification define data interface between acquire and supplier.
The project team can be formed by chaining the acquirer and supplier
through the PROMCODE interface. Assume that the plan is completed and
project scope is defined, which implies that scope definition including
planning is out of scope of PROMCODE.

<figure id="project-team-by-acquirers-and-suppliers">
![](img/project-team-by-acquirers-and-suppliers.png)
<figcaption>Project team by acquirers and suppliers</figcaption>
</figure>

## Deployment Patterns and High-level Scenario

There are three deployment patterns. The deployment pattern ‘A’ is
appropriate for PROMCODE. The deployment pattern ‘B’ and ‘C’ is
deliberative ones. The difference between them is network location.

<figure id="deployment-pattern-a">
![](img/deployment-pattern-a.png)
<figcaption>Deployment Pattern A</figcaption>
</figure>

The deployment pattern ‘A’ describes tools used by supplier which send
PROMCODE format data to OSLC provider. Then, tools used by acquirer get
the PROMCODE format data. The provider runs web services which has REST
architecture. The supplier tool ‘S1’, provider and acquire tool ‘A’ is
located in independent network. The data is transferred on HTTP
protocol.

In many cases, the supplier and acquirer use different project
management tools including Excel of different schema.

<figure id="deployment-pattern-b-and-c">
![](img/deployment-pattern-b-and-c.png)
<figcaption>Deployment Pattern B and C</figcaption>
</figure>

The deployment pattern ‘B’ takes another architecture which the provider
and consumer is located in the same network. The supplier pushes a
report in PROMCODE resources to a PROMCODE Provider deployed in a web
server located in acquirer’s network segment.

The deployment pattern ‘C’ takes an architecture which the provider is
located in the supplier’s network segment. The acquirer collects the
reports from the PROMCODE provider as a PROMCODE consumer, and presents
the project status on its dashboard.

## Use Cases

In this specification, vocabulary practically common in project
management in contracted delivery is used. The vocabulary is consistent
with global standards PMBOK or ISO 21500:2012.

### Scope of Use Cases

Project initiation and planning phase in PMBOK is out of scope in this
use case. The project execution phase and project closing phase are
target scope.

<figure id="scope-of-use-cases">
![](img/scope-of-use-cases.png)
<figcaption>Scope of Use Cases</figcaption>
</figure>

In the project execution phase, there are 4 use cases such as project
start, status reporting, status aggregation and project closing.

### Project Execution and Control

The PROMCODE specification is applicable for project execution and
control process. Before starting a project, project plan and target goal
is defined and agreed by stakeholders. After starting the project, the
tasks assigned to each project members are executed and monitored by
their project managers. The project information is summarized according
to predefined project measures. Usually, the acquirer’s project manager
collects all suppliers’ report and reviews it periodically. If a problem
is found, the acquirer’s project manager plans to fix it. Sometimes, new
project goal is introduced during project execution, and initial project
plan including project scope, work items and artifacts has to be
modified. At the end of the project, all target measurers are achieved
and the project is closed.

In this section, there are 7 scenarios such as project start, status
reporting, schedule problem, quality problems, plan change, issue
management and risk management. Each scenario explains how to apply
PROMCODE format data to exchange between an acquirer and a supplier.

#### Project start

Project start scenario is considered as preparation for consecutive
scenarios.

**Preconditions**

An acquire collects project information from suppliers and summarize
them in their management form. On the other hand, a supplier uses
different type of forms to collect project information from team
members. To convert project information from their forms to PROMCODE
data format, converting rules named as ‘Mapping rules’ is necessary. The
rules specify which data in management form is corresponding to PROMOCDE
resources. Some tools generates PROMCODE resources from the ‘Mapping
rules’ and the management forms. A PROMCODE consumer retrieves PROMCODE
resources from the PROMCODE provider with query function.

Just before starting a project, an acquirer and a supplier must agree
about project overview and plan. The overview includes project duration,
unit size of scopes. The plan includes project scopes, target quality of
artifact, and supporting working items.

**Scenario**

Step1: An acquirer registers “Project ID”, “Project plan” and “Mapping
Rules” to the PROMCODE Consumer.

Step2: The acquirer generates a data in the PROMCODE model with the
PROMCODE Consumer and stores it to a DB.

Step3: A supplier registers the “Project ID”, “Project Plan”, and
“Mapping Rules” to the PROMCODE Provider.

#### Status reporting

Status reporting scenario is periodical process during project
execution.

**Preconditions**

The suppliers agreed to push the “Report” to the PROMCODE Provider on
the Web until the specified date and time. The schema of the report is
agreed between the acquirer and suppliers.

**Scenario**

Step1: A supplier registers its “Report” data to the PM tool S1. The
“Report” resouces includes set of their assigned “ScopeItem” resources.
The “WorkItem” resources, “Artifact” resources with “Measurement” and
“Measures” resources are also included in the report.

Step2: The supplier converts the “Report” from the PM tool S1 to the
PROMCODE resources.

Step3: The supplier pushes the “Report” in the PROMCODE schema to the
PROMCODE Provider on the Web.

Step4: The Acquirer, a PROMCODE Consumer, pulls the collection of
“Reports” from the PROMCODE Providers.

Step5: The Acquirer converts the collection of the “Reports” in the
PROMCODE resources to the PM tool A.

Step6: The Acquirer reviews the “Report” on the PM tool A.

#### Review and actions for schedule problems

Review and actions for schedule problems scenario is one of the typical
event driven process during project execution.

**Preconditions**

Status reporting is periodically executed from suppliers to the
acquirer.

**Scenario**

Step1: Reviews the difference between previous and last one, and raises
a concern if the following is observed.

Condition 1: No progress from the previous report

Condition 2: Risk of not meeting a schedule emerges with the current
pace of progress.

(May use past data on productivity to project risk.)

Step2: PM-A interacts with PM-S on further update.

Step2-1: Reasons for delay

Step2-2: Outlook of meeting a schedule.

Step3: Based on the interaction, PM-A takes one of the following
actions.

Step3-1: No formal action, but with notice on the situation to monitor.

Step3-2: Raise an issue on the situation and create actions.

Step3-3: Escalate to stakeholders for possible plan change.

Step4: If it is necessary, plan will be changed [See details in “Plan
Change” scenario]

#### Review and actions for quality problems

Review and actions for quality problems scenario is one of the typical
event driven process during project execution.

**Preconditions**

Status reporting is periodically executed from suppliers to the
acquirer.

**Scenario**

Step1: PM-A compares previous report and current report and highlights
the difference.

Step2: Reviews the difference and raises a concern if the progress is
not sufficient and there is a risk of not meeting quality goal.

Step3: PM-A interacts with PM-S on further update.

Step3-1: Reasons of the current problem

Step3-2: Outlook of meeting a goal

Step3-3: Assess the impact to the overall project.

Step4: Based on the interaction, PM-A takes one of the following
actions.

Step4-1: Raise an issue on the situation and create actions

Step4-2: Escalate to stakeholders for possible plan change.

Step5: If it is necessary, actions will be taken place [see details in
“Plan Change” scenario]

#### Plan change

Plan change scenario may occur if previous plan seems to be not
achievable.

**Preconditions**

All stakeholders of the project agree to change project goal for some
reason. Typical reason is schedule delay, quality concern, or change of
requirements.

**Scenario**

Step1: The Acquirer determines to change the ScopeItem

Step2: The Acquirer notifies the changes of ScopeItem and associated new
plan to appropriate Suppliers.

Step3: The Supplier reviews the new ScopeItem and associated new plan,
and notifies its agreement to the Acquirer.

Step4: The Acquirer and Supplier get agreed.

Step5: The Acquirer set the new plan to the “plan”.

Step6: The Acquirer and Supplier review the ScopeItem revised, and
associated WorkItem if necessary

#### Issue management

Issue management scenario is periodical process during project
execution.

**Preconditions**

Some issues are raised by scope, work items or artifacts in the project.
The acquirer creates an instance of “IssueCollection” to manage all the
raised issues.

**Scenario**

Step1: A Supplier registers an “Issue(s)” to the PROMCODE Provider.

Step2: The PROMCODE provider notifies the registration of the “Issue(s)”
to the Acquirer.

Step3: The Acquirer, a PROMCODE Consumer, pulls the published “Issue(s)”
from the PROMCODE Provider.

Step4: The Acquirer reviews the “Issues” and decides plan change to fix
them.

Step5: The Acquirer close issues if the issue is no need to take
actions.

#### Risk management

Risk management scenario is periodical process during project execution.

**Preconditions**

Some risks are identified and monitored related to scopes, work items or
artifacts in the project. The acquirer creates an instance of
“RiskCollection” to manage all the identified risks.

**Scenario**

Step1: An acquirer evaluates potential risks, such as cost overrun,
schedule delay, shortage of skills via the project.

Step2: The acquirer asks a supplier to register qualitative and
quantitative aspect of risks in the project.

Step3: The Supplier registers a “Risk(s)” to the PROMCODE Provider.

Step4: The PROMCODE provider notifies the registration of the “Risk(s)”
to the Acquirer.

Step5: The Acquirer, a PROMCODE Consumer, pulls the published “Risk(s)”
from the PROMCODE Provider.

Step6: The Acquirer reviews the “Risks” and decides which risks should
be monitored, dealt as issues or closed.

### Project Closing

Project closing scenario is considered as accomplishment of the
consecutive scenarios.

**Preconditions**

All the target of artifact has been achieved. All the risks and issues
are resolved.

**Scenario**

Step1: A supplier registers “actual end date” and “actual size of scope”
of the project to the PROMCODE Provider.

Step2: The PROMCODE provider notifies the registration of the data to an
Acquirer.

Step3: The acquirer, a PROMCODE Consumer, pulls the published actual
data from PROMCODE Provider.

Step4: The acquirer preserves the whole project data for future works
such as project analysis.
