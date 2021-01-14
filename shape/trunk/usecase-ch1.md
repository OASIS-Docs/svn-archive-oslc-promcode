 <br><dt class="loc-heading">Related document:</dt>
The OASIS PROMCODE specification is defined by the following document: 
OSLC PROMCODE Specification Version 1 at <a href="https://tools.oasis-open.org/version-control/browse/wsvn/oslc-promcode/shape/trunk/spec.html">https://tools.oasis-open.org/version-control/browse/wsvn/oslc-promcode/shape/trunk/spec.html</a>.


<section id='abstract'>
This document describes use cases, scenarios and flow of detailed activities of scenarios of the OASIS PROMCODE specification to provide the reader with understanding of real situations of project management in contracted software delivery.  that the OASIS PROMCODE specification model 

</section>

<section id='sotd'></section>
<section id='toc'></section>

# Introduction

This document describes use cases, scenarios and flow of detailed activities of scenarios of the PROMCODE specification [[OSLCPROMCODE]] to provide the reader with understanding of real situation of project management in contracted software delivery with the OASIS PROMCODE specification model. It is intended to provide the reader with understanding of real situations of project management in contracted software delivery with the OASIS PROMCODE model. There are three chapters in this document.

In the next chapter [](#use-cases-and-scenarios), the scope of use cases and an assumed environment for use cases are described first, and then, three use cases are described. These are project planning, project execution and control and project closing. The use case of project execution and control are broken into eight use case scenarios. These use cases and the use case scenarios are described in detail.

The chapter[](#an-implementation-of-the-promcode-specification-with-ldpc) describes one implementation of the OASIS PROMCODE specification [[!OSLCPROMCODE]] that uses LDPC that accepts POST operations to create resources and supports dynamic service discovery. Known existing implementations so far follow the implementation described.

The last chapter [](#systems-and-data-flow-for-scenarios), detailed flow of activities in the use cases and use case scenarios are described in an implementation of the PROMCODE model. The chapter first describes assumption of the implementation. Then, it will describe each of use cases and scenarios with details of flow of activities including sequence diagrams.

# Use Cases and Scenarios

This chapter describes use cases and use case scenarios, or scenarios for short, for the PROMCODE Specification. The next chapter gives detailed systems and data flow of the scenarios described in this chapter.

The vocabulary used in this chapter is based on commonly used terms in many real project management activities in contracted delivery. 
It is also consistent with global standards such as [[PMBOK5]] and [[ISO21500]].

In this chapter and in Appendix A, the terms *acquirer* and *supplier* are used to refer to the project manager responsible for each organization to manage the project.

## Scope of Use Cases

There are three use cases as shown in [](#scope-of-use-cases): Project Planning, Project Execution and Control, and Project Closing. Each use case can contain multiple use case scenarios, each of which represents a single path of sequential activities to achieve its goal. Each of these use cases and use case scenarios is described in the subsequent sections. Details of each use case scenario depend on various elements such as relationships between an acquirer and a supplier, how much information is shared between them, and tools used and project management environment of an acquirer and a supplier. In particular, an environment in which PROMCODE servers and clients are configured has a major influence on the detailed sequence of activities of interaction between an acquirer and a supplier.  

<figure id="scope-of-use-cases">
<img src="img/scope-of-use-cases.png" width="50%"/>
<figcaption>Scope of Use Cases</figcaption>
</figure>

## Environment for Use Cases

There is a variety of environments that influence interaction between an acquirer and a supplier in reality. Among them, the following two environments seem typical.
One is an environment that has a common PROMOCODE server available that can be accessed by both an acquirer and a supplier. This environment is called shared server environment. Each of an acquirer and a supplier uses its own tool to manage their work, and information sharing between them is done by using the common PROMCODE server.  The second typical environment is non-shared environment. Non-shared server environment is an environment where there is no common server available between an acquirer and a supplier, and information sharing is done by sending and receiving information explicitly. 
The two common server environments explained are shown in [](#environment-of-use-cases).

<figure id="environment-of-use-cases">
<img src="img/environment-of-use-cases.png" width="50%"/>
<figcaption>Environment of Use Cases</figcaption>
</figure>


In this chapter as well as in Appendix A, we primarily use the shared server environment since   sequences of activities are simpler than those in non-shared environment. For non-shared server environment, similar sequences can be used to guide activities of an acquirer and a suppler. When helpful, differences on the sequences of activities in non-shared server environment will be described in the relevant portions in the sequences.

In the shared server environment, there is a common PROMOCODE server that can be accessed by both an acquirer and a supplier. In this chapter and in Appendix A, we also assume that the common server supports all the resources and resource operations described in the PROMCODE specification. 
<!-- This is called a PROMCODE full server, as defined in [](#conformance). -->

Also assumed is that the common PROMCODE server supports POST operations to create resources and PUT operations to update resources. Under this assumption, all actions in use cases and use case scenarios can be described using HTTP operations of the resources. In reality, however, the data used for project management may be created, modified and stored into a server using proprietary tools that do not support HTTP POST nor PUT operations, but the data may be made accessible as PROMCODE resources through GET operations. This is particularly common in the non-shared server environment. Note that as described in [](#http-requests-on-promcode-resources), PROMCODE servers have only the GET operations as 'MUST'-level operations.  






## Project Planning

This use case has a single use case scenario. Systems and data flow of this use case is described in [](#project-planning-1).

**Preconditions**

Project definition is already completed. A plan is defined to agree on activities by an acquirer and a supplier and to track the progress with the reports by the supplier. In some cases, a single plan may be used for activities from the project initiation to the closure. In other cases, multiple plans may be used for planning some aspects of progress such as scheduling or quality. Also, a project may be decomposed into a sequence of "phases" and a plan may be created for each phase. In all cases, a plan defines resources to be tracked and agreed on between the acquirer and the supplier. 

A plan includes scope items that define the work by the supplier, work items to describe the work by the supplier, artifacts to be produced by the supplier and target measure of the artifacts. A plan does not necessarily have to have all three types of managed items. It must have scope items since they provide binding between the acquirer and the supplier. A plan to track the scheduling may have only scope items and work items, and a plan to track the quality of artifacts may have scope items and artifacts.
An acquirer and a supplier also agree on metric and unit size of scope items.

**Scenario**

1. An acquirer creates a `Project` resource and a `Plan` resource. As described above, it is possible to create more than one `Plan` resource. For example, one may create a scheduling `Plan` and a quality `Plan` and then report the progress for each plan. For the use case and scenario discussion in this chapter, however, only a simple case where a single plan is used to cover both scheduling and quality aspects of the whole project is explained. In this case, a single `Report` resource is created to report the progress on scheduling and quality at each reporting timing. 

1. The acquirer then creates resources that need to be included in the single `Plan` resource such as `ScopeItem` resources, `WorkItem` resources, `Artifact` resources with `Measure` resources as their target values using acquirer's project management tool.

1. The acquirer publishes these resources to the PROMCODE server using the project management tool it uses.

1. The PROMCODE server accepts PROMCODE resources and generates the URL for each resource. 

1. The acquirer obtains URLs of these resources and notifies the supplier of the URLs when needed.

In non-shared server environment, steps 3-5 will be different. In a typical case, sharing is done using a `Plan` resource and a `Report` resource. Each of an acquirer and a supplier uses its own PROMCODE server that can be accessed by its partner. Then, the first step is for the acquirer to create a `Project` resource and a `Plan` resource and publish them on its PROMCODE server. Then, the suppler reads them from the acquirer’s server. A supplier then creates corresponding copies of `Project` resource and `Plan` resource in its own server. A `source` attribute is used to identify the original resource for each copy resource. All other attributes of a copy of `Project` resource should be the same as those of the original. 
<!--Its properties may vary since containers supported in the supplier's server may be different from those in the acquirer's server. 
-->
The content of the copy of a `Plan` resource should be the same as those of the original. A `Plan` resource has a collection of `ScopeItem` resources, `WorkItem` resources and `Artifact` resources. When the acquirer's server does not provide access to these resources, the supplier creates copies of these resources in its PROMCODE server. In that case, `source` attribute can be included in each copy to indicate its original source resource. `Measure` resource linked from an `Artifact` resource can be created without the `source` attribute.  If the supplier's server does not support explicit creation of these resources, the supplier creates a copy of `Plan` resource into the server that ensures that these resources are included in the supplier's server by collaborating with the supplier's project management tool. The `Plan` resource in the supplier's server can use the `source` attribute to indicate that it is a copy of the original `Plan` in the acquirer's server.


## Project Execution and Control

In the project execution and control use case, there are eight scenarios, i.e., Project Start, Status Reporting, Review and Actions for Scope Items, Review and Actions for Schedule Problems, Review and Actions for Quality Problems, Risk Management, Issue Management and Plan Change. As in the case of Project Planning section of 7.2, scenario descriptions in the subsequent subsections assume the use of common PROMCODE full server shared by the acquirer and the supplier. For non-shared environment, description will be given on the different portions when relevant.



### Project Start

Project start scenario is the first step of the project execution and control use case. 
Systems and data flow of the scenario are described in [](#project-start-1).

**Preconditions**

A supplier may use a project management tool different from that of the acquirer.  Each tool needs to convert project information to PROMCODE resources and should be able to enter PROMCODE resources to the PROMCODE server and to retrieve them from the server.

Before the project starts, an acquirer and a supplier need to agree on rules and guidance to run and manage the project. This includes reporting frequency and timing, and criteria used for raising and managing issues and risks.


**Scenario**

1. An acquirer fills in `actualStartDate` of the `Project` resource with the acquirer's project management tool and submits it to the PROMCODE server.

1. The PROMCODE server updates the PROMCODE resource.

1. A supplier retrieves the resource and imports the information to supplier's project management tool.

1. The supplier starts execution and control of the project using its own project management tool that understands the information.

In non-shared environment, sharing is done by first the acquirer publishing the information in its server and the supplier reading the information. Then, the supplier enters the information to its own server using the supplier's project management tool.

### Status Reporting

Status reporting scenario describes reporting activities that take place periodically at pre-agreed timing during the project execution. Reporting is done by using a `Report` resource that describes the project status against the `Plan` resource linked by the `correspondsTo` property. Based on the agreement between the acquirer and the supplier, a `Report` resource may describe the information of all the `ManagedItem` resources collected in the `Plan` resource, or may describe a subset of such `ManagedItem` resources. For the sake of simplicity, a `Report` resource that collects all the `ManagedItem` resources collected in the `Plan` resource is described in [](#systems-and-data-flow-for-scenarios).
Details of systems and data flow of the status reporting scenario are described in [](#status-reporting-1).

**Preconditions**

The acquirer and the supplier agree on reporting information and its timing. Each time the supplier reports the information, a new `Report` resource is created in the PROMCODE server. The acquirer retrieves it to review the information. As in the previous sections, the acquirer and the supplier may use their own propriety project tools for their own management activities. 


**Scenario**

 
1. The supplier creates a `Report` resource at agreed timing based on the agreed plan. A `Report` resource collects a subset of the resources collected by the `Plan` resource with updated properties of some of the resources in the subset. Specifically, for  `ScopeItem` resources, `actualSize` property  might be calculated, for `WorkItem` resources, `actualStartDate` and `actualEndDate` properties might be updated, and  for `Artifact` resources, the `Report` resource may include a set of `Measurement` resources that measure the `Artifact` resources.  The supplier enters the `Report` resource into the PROMCODE server.

1. The acquirer's project management tool retrieves the `Report` resource and the resources included in the `Report` resource from the PROMCODE server.

In non-shared environment, this is done by the supplier creating a new `Report` resource into its own server, and the acquirer reading it. After the acquirer reads `Report` resource, a copy of the `Report` resource is created with `source` attribute, and values and properties of resources that are linked from the `Report` resource and are already in the acquirer's server are updated. The `source` attribute of such resources are used to map a copy resource to its original resource. Also, a copy of `Measurement` resource is created without `source`  attribute in the acquirer's server for each `Measurement` resource in the `Report`.  


### Review and Actions for Scope Items

Review and actions for scope items is concerned with activities during the project execution when the value of scope item size becomes calculated. Systems and data flow of the scenario are described in [](#review-and-actions-for-scope-items-1)

**Preconditions**

Status reporting is done from the supplier to the acquirer at pre-agreed timing.

**Scenario**

1. The acquirer reviews the value of `actualSize` of each `ScopeItem` resource that is available from the `Report` resource, and compares it with the value of `plannedSize` of the `ScopeItem` resource.

1. Based on the comparison of all such `ScopeItem` resources, the acquirer takes one of the following actions.

    1. No formal action, and the project stays with the current plan.

    1. Escalate the situation to stakeholders for possible plan change. A plan change triggered from the change of a `ScopeItem` resource is likely to result in the change of a contract between the acquirer and the supplier with possible major impact on them. Therefore, the situation needs to be considered with extreme caution.

1. If a plan change is necessary, it will trigger the scenario of the plan change. See details in the [](#plan-change) scenario.



### Review and Actions for Schedule Problems

Review and actions for schedule problem scenario is concerned with activities during the project execution that review and take actions on potential schedule problems.
Systems and data flow of the scenario are described in [](#review-and-actions-for-schedule-problems-1).

**Preconditions**

Status reporting is done from the supplier to the acquirer at pre-agreed timing.

**Scenario**

1. The acquirer reviews the difference between the previous `Report` resource and the current `Report` resource, and raises a concern if the following is observed.

    - Condition 1: Progress is not sufficient. 

    - Condition 2: Risk of not meeting a schedule emerges with the current pace of progress. The acquirer may use past project data for risk identification.

1. The acquirer interacts with the supplier on further update.

    - Reasons for delay

    - Outlook of meeting a schedule

1. Based on the interaction, the acquirer takes one of the following actions.

    1. No formal action, but continue to monitor the situation.

    1. Take an action to mitigate the problem raised by the supplier without plan change. This may include new risk to be identified that results in creation of a `Risk` resource.

    1. Escalate the situation to stakeholders for possible plan change.

1. If a plan change is necessary, it will trigger the scenario of the plan change. See details in the [](#plan-change) scenario.

### Review and Actions for Quality Problems

This scenario is concerned with activities during the project execution that review and take actions on potential quality problems. 
Systems and data flow of the scenario are described in [](#review-and-actions-for-quality-problems-1).

**Preconditions**

Status reporting is done from suppliers to the acquirer at pre-agreed timing.

**Scenario**

1. The acquirer compares the previous `Report` resource and current `Report` resource and reviews the difference.

1. The acquirer raises a concern if the current level of quality is not sufficient and there is a risk of not meeting quality goals.

1. The acquirer interacts with the supplier on further update.

    1. Reasons of the current problem

    1. Outlook of meeting a goal

    1. Assess the impact to the overall project.

1. Based on the interaction, the acquirer takes one of the following actions.

    1. Stay with the current plan and monitor the situation.

    1. Take an action to mitigate the problem raised by the supplier without plan change. This may include new risk to be identified that results in creation of a `Risk` resource.


    1. Escalate the situation to stakeholders for possible plan change.

1. If plan change is necessary, it will trigger the scenario of the plan change.  See details in the [](#plan-change) scenario.


### Risk Management

Risk is an event that may or may not happen in the future with adverse effect to the project. Risk may typically be concerned with project cost, project schedule, project scope, quality, and so forth. Systems and data flow of the scenario are described in [](#risk-management-1).

**Preconditions**

Risks are examined by reviewing the information in previous and current `Report` resources including resources linked from the `Report` resources such as `ScopeItem` resources, `WorkItem` resources, `Artifact` resources and `Measurement` resources with their values of properties.
The acquirer identifies a collection of risks to be managed in the project and maintains the collection with `RiskCollection` resource. 

**Scenario**

1. The acquirer evaluates each risk, such as cost overrun, schedule delay and shortage of skills for the project.

1. The acquirer asks a supplier to create a `Risk` resource by examining the information contained in the previous and current `Report` resources in the PROMCODE server.

1. The supplier creates a `Risk` resource for each identified risk and registers it in the `RiskCollection` resource in the PROMCODE server. The `Risk` resource has links to other resources that caused the risk to be raised.

1. The supplier notifies the registration of `Risk` resources to the acquirer.

1. The acquirer obtains the information on each `Risk` resource in the `RiskCollection` resource from the PROMCODE server. 

1. The acquirer reviews a risk represented by each `Risk` resource in the `RiskCollection` resource and creates a risk mitigation plan. A risk mitigation plan can include monitoring the situation, actions to remove or reduce the risk, or closure of the risk for now. `Risk` resources reviewed include all `Risk` resources including non-closed `Risk` resources registered at previous risk review activities.

In non-shared environment, identifying, reporting and managing risks may be done by exchanging  `Risk` and `Issue` resources. 

### Issue Management

In contrast to risk, issue is an event that already took place that requires attention and resolution to minimize negative impact to the project. Issue management scenario can take place after status reporting scenario, or it can take place on as needed basis during project execution.
Systems and data flow of the scenario are described in [](#issue-management-1).

**Preconditions**

The acquirer determines a collection of issues to be managed for the project and maintains the collection with `IssueCollection` resource.

**Scenario**

1. The acquirer evaluates each issue and determines the issues to be managed in the project. The acquirer interacts with the supplier for the evaluation if necessary.

1. The acquirer asks a supplier to create an `Issue` resource for each issue to be managed by examining the information contained in the previous and current `Report` resources in the PROMCODE server.

1. The supplier creates `Issue` resources and registers them in the `IssueCollection` resource on the PROMCODE server. Each `Issue` resource has links to other resources that caused the issue to be raised. 

1. The supplier notifies the acquirer of the registration of the `Issue` resources.

1. The acquirer obtains the information on each registered `Issue` resource in the `IssueCollection` resource from the PROMCODE server.

1. The acquirer reviews the situation represented by each `Issue` resource in the `IssueCollection` resource and create an issue management plan to address it. An issue management plan can include mitigation actions, monitoring the situation, and closure. `Issue` resources to be reviewed include all non-closed `Issue` resources including `Issue` resources registered at previous issue review activities.

1. An `Issue` resource is closed if the acquirer decides that neither resolution action nor monitoring is needed for it.

Activities in non-shared environment are similar to those in Risk Management.

### Plan Change

Plan change scenario occurs when change on some parts of a current plan becomes necessary. Typical cases may be a change on scope items, a change on work items, a change on artifacts, and a change on the collections of resources to be reported. Reasons for the change could be a change of requirements, possible schedule delay, and possible quality issues. Some of these changes might impact the project with the change such as `plannedEndDate` of the `Project` resource.
Systems and data flow of the scenario are described in [](#plan-change-1).

**Preconditions**

All stakeholders of the project agree on the change of a current project plan. 

**Scenario**

1. The acquirer decides to change a current plan. The acquirer notifies the supplier of the plan change and proposes a revised plan.

1. A supplier reviews a revised plan. The acquirer interacts with the supplier for the change, and updates it if necessary.

1. The acquirer and the supplier agree.

1. The acquirer creates a new `Plan` resource to represent a revised plan and enters it to the PROMCODE server.

1. A supplier retrieves the new `Plan` resource from the PROMCODE server.


## Project Closing

The use case for project closing has a single scenario closes the project. Detailed sequence of operations is described in [](#project-closing-1).

**Preconditions**

All the target of `Artifact` resources has been achieved. All the `Risk` resources and `Issue` resources are closed.

**Scenario**

1. A supplier registers `actualEndDate` of the `Project` resource and `actualSize` of all the `ScopeItem` resources to the PROMCODE server.

1. The supplier notifies the registration of the data to the acquirer.

1. The acquirer obtains the published actual data from PROMCODE server.

1. The acquirer preserves the whole project information for future work such as project analysis.

In non-shared environment, the scenario is modified by the supplier publishing information into its own server and the acquirer retrieving it from the server.
