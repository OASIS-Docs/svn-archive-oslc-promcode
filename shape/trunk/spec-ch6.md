# Use Cases and Scenarios{.informative}

This chapter describes use cases and scenarios for the OSLC PROMCODE Interface Specification Version 1.0.

## Use Cases

In this specification, the vocabulary used is based on commonly used terms in many real project management activities in contracted delivery. 
It is also consistent with global standards such as PMBOK and ISO 21500:2012.

In this chapter and the subsequent  chapter, we use the term *acquirer* and *supplier* to refer to the project manager responsible for each organization to manage the project.

### Scope of Use Cases

Details of use cases depend on many things such as relationships between an acquirer and a supplier, how much information is shared between then, and tools and their environments of an acquirer and a supplier. In this chapter, we will describe typical sequence of activities often seen. The environment we assume here is that there is a PROMOCODE server available that can be accessed by both an acquirer and a supplier. We call this environment shared server environment. Also, each of an acquirer and a supplier uses its own tool to manage their work, and information sharing between them is done by using common PROMCODE server.  For simplicity, we assume that the common PROMOCODE server supports all the resources and resource operations described in the PROMCODE specification.  This is called PROMCODE full server, as defined in [Chapter 9](#conformanceoasis_conformance). 

Another typical case is an environment where there is no common server available between an acquirer and a supplier, and information sharing is done by sending and receiving messages and documents explicitly. We call this environment non-shared environment. A PROMCODE report server as defined in Chapter 9 can be used in such cases. Depending on the information shared between an acquirer and a supplier, other server such as PROMOCE issue server, also defined in Chapter 9, can be used in a similar fashion.

We assume shared server environment in our description of the use case as mentioned above. For non-shared environment, similar sequence can be used to guide activities of an acquirer and a suppler, and differences on activities will be described in relevant portions of the sequence.

<figure id="scope-of-use-cases">
<img src="img/scope-of-use-cases.png" width="50%"/>
<figcaption>Scope of Use Cases</figcaption>
</figure>

The PROMCODE specification is applicable for project planning, execution and control process. 

In this section, eight scenarios are described, i.e., project planning, starting, status reporting, schedule problems, quality problems, plan change, issue management and risk management. 
Each scenario explains how to apply PROMCODE format data to exchange information between an acquirer and a supplier.

### Project Planning

**Preconditions**

Project initiation is already completed.
Project plan and target goal are agreed by all the stakeholders. 
The plan includes project duration, scopes, supporting work items, artifacts and target quality of the artifacts.
An acquirer and a supplier also agree on metric and unit size of scopes.

**Scenario**

1. An acquirer creates an initial plan.

1. According to the initial plan, the acquirer generates necessary resources such as Project, Plan, ScopeItem, WorkItem, Artifact and Measure resources with planned value using acquirer's project management tool.

1. The acquirer's project management tool publishes these resources to the PROMCODE server.

1. The PROMCODE server accepts PROMCODE resources and generates a URL for each resource. 

1. The acquirer obtains the URL and notifies a supplier of the URL.

In non-shared environment, steps 3-5 will be different. In typical case, sharing is done using Plan and Report. Each of an acquirer and a supplier uses its own report server that can be accessed by its partner. Then, the first step is for the acquirer to create a Plan and publish it on its PROMOCODE report server. Then, the suppler reads it from the acquirer’s plan server and creates the same Plan resource in its own report server. Creating a Plan resource might require creation of other resources such as ScopeItem, WorkItem, Artifact, and Measure that are included in Plan. If the supplier's report server does not support explicit access of these resources, the server ensures that these resources can be included in Plan and Report resources by collaborating with supplier's project management tool.

In the project execution phase, there are four use cases, i.e., project start, status reporting, status aggregation and project closing. As in the case of Project Planning section of 7.1.2, scenario descriptions in the subsequent sections assume the use of common PROMCODE full server shared by the acquirer and the supplier. For non-shared environment, description will be given on the different sequence of actions when relevant.

### Project Execution and Control

After starting the project, the tasks assigned to each project members are executed and monitored by their project manager. 
The project information is summarized according to predefined project measures. 
Usually, the acquirer's project manager collects all suppliers’ report and reviews it periodically.
If a problem is found, the acquirer's project manager plans to fix it. 
Sometimes, a new project goal is introduced during project execution, and the initial project plan including project scope, work items and artifacts has to be modified. 
At the end of the project, all target measurers are achieved and the project is closed.


### Project Start

Project start scenario is considered as preparation for subsequent scenarios. 
Systems and data flow of the scenario are described in [Project start](#project-start-1).

**Preconditions**

An acquire collects project information from a supplier and summarizes them in the acquirer's project management tool.
A supplier may use a different project management tool to collect project information from team members. 
Each such tool needs to convert project information to PROMCODE resources and should be able to enter PROMCODE resources to the PROMCODE server and to retrieve them from the server.

Before the project starts, an acquirer and a supplier need to establish common understanding and rules to run and manage the project. This includes reporting frequency and timing, and criteria used for raising and managing issues and risks.


**Scenario**

1. An acquirer fills in actual starting date of the Project resource in the acquirer's project management tool and submits it to the PROMCODE server.

1. The PROMCODE server updates the PROMCODE resource.

1. A supplier retrieves the resource and imports the information to the supplier's project management tool.

1. The supplier starts running the project using its own project management tool that understands the information.

In non-shared environment, sharing is done by first the acquirer publishing information in its PROMODE report server and the supplier reading the information. Then, the supplier enters the information to its own report server that works with the supplier's project management tool.

### Status Reporting

Status reporting scenario is a periodical process during project execution. 
Systems and data flow of the scenario are described in [Status reporting](#status-reporting-1).

**Preconditions**

The acquirer and the supplier agree on reporting information and its timing. Each time the supplier reports information, a new Report resource is created in the PROMCODE server. The acquire retrieves it to review the information. As in the previous sections, the acquirer and the supplier may use their own propriety project tools for their own management activities. 


**Scenario**

1. An acquirer creates an initial Report resource which specifies information to be collected by report in the form of collection of ScopeItem resources, Work item resources and Artifact resources. using the acquirer's project management tool and enters it to the PROMCODE server.

1. The PROMCODE server registers the Report resource and publishes the URL. 

1. The acquirer obtains the URL and notifies the supplier of the URL.
 
1. The supplier retrieves Report resource and any related resources, and updates its progress in the supplier's project management tool.

1. The supplier's project management tool enters the updated resources to the PROMCODE server as its report of the reporting period.

1. The acquirer's project management tool retrieves the Report resource and related resources from PROMCODE server.

In non-shared environment, this is done as follows. First the acquirer publishing initial Report resource into its own report server. Then, the supplier reads it and stores it into its report server. Then, the supplier creates a Report resource of the reporting period using the initial Report as template and by entering information such as actual date and measures. The acquirer then retrieves the Report from the supplier’s report server.

### Review and Actions for Schedule Problems

Review and actions for schedule problems scenario is a typical event-driven activity during project execution.
Systems and data flow of the scenario are described in [Review and actions for schedule problems](#review-and-actions-for-schedule-problems-1).

**Preconditions**

Status reporting is periodically done from the supplier to the acquirer at pre-agreed timing.

**Scenario**

1. Reviews the difference between previous report and current one, and raises a concern if the following is observed.

    - Condition 1: Progress is not sufficient. 

    - Condition 2: Risk of not meeting a schedule emerges with the current pace of progress.(May use past data on productivity to project risk.)

1. The acquirer interacts with the supplier on further update.

    - Reasons for delay

    - Outlook of meeting a schedule

1. Based on the interaction, the acquirer takes one of the following actions.

    1. No formal action, but continue to monitor the situation.

    1. Take action to address the issue raised by the supplier without plan change. This may include new risk to be identified that results in creation of Risk resource.

    1. Escalate to stakeholders for possible plan change.

1. If plan change is necessary, it will trigger the activity of plan change. See details in the [Plan Change](#plan-change) scenario.

### Review and Actions for Quality Problems

Review and actions for quality problems scenario is another typical event-driven activity during project execution.
Systems and data flow of the scenario are described in [Review and actions for quality problems](#review-and-actions-for-quality-problems-1).

**Preconditions**

Status reporting is periodically executed from suppliers to the acquirer at pre-agreed timing.

**Scenario**

1. The acquirer compares the previous report and current report and reviews the difference.

1. Reviews the difference and raises a concern if the progress is not sufficient and there is a risk of not meeting quality goals.

1. The acquirer interacts with the supplier on further update.

    1. Reasons of the current problem

    1. Outlook of meeting a goal

    1. Assess the impact to the overall project.

1. Based on the interaction, the acquirer takes one of the following actions.

    1. Stay with the current plan and monitor the situation.

    1. Escalate to stakeholders for possible plan change.

1. If plan change is necessary, it will trigger the activity of plan change.  See details in the [Plan Change](#plan-change) scenario.

### Plan Change

Plan change scenario may occur if a plan does not appear achievable.
Systems and data flow of the scenario are described in [Plan change](#plan-change-1).

**Preconditions**

All stakeholders of the project agree to change the project plan. 
Typical reasons include schedule delay, quality concern, and change of requirements.

**Scenario**

1. The acquirer decides to change a current plan. The acquirer notifies the supplier of the plan change.

1. A supplier reviews a new plan. The acquirer interacts with the supplier for the change, and updates it if necessary.

1. The acquirer and the suppliers agree.

1. The acquirer creates a new Plan resource and enters it to the PROMCODE server.

1. A supplier retrieves a new plan information by reading the resource from the PROMCODE server.

### Risk Management

Risk is an event that may or may not happen in the future with adverse effect to the project typical regarding its cost, schedule, scope, quality, and customer satisfaction. Systems and data flow of the scenario are described in [Risk management](#risk-management-1).

**Preconditions**

Risks are examined by reviewing current situation of ScopeItem, WorkItem and Artifacts with their values of properties.
The acquirer identifies a collection of risks to be managed for the project. 

**Scenario**

1. The acquirer evaluates each potential risk, such as cost overrun, schedule delay and shortage of skills for the project.

1. The acquirer asks a supplier to create a risk by examining information including its qualitative and quantitative aspects for the project.

1. The supplier creates a Risk resource for each identified risk and registers it to the PROMCODE server.

1. The supplier notifies the registration of risks to the acquirer.

1. The acquirer obtains information on each risk registered from the PROMCODE server. 

1. The acquirer reviews each risk and determines what actions are needed. Actions can be to monitor it, to take mitigation actions, or to close it for now. Risks reviewed includes all Risk resources including non-closed Risk resources registered at previous risk review activities.

In non-shared environment, identifying, reporting and managing risks are done by using PROMCODE issue server, a server that supports Risk and Issue. The server may be different from report server, or the same server may support both Plan/Report and Risk/Issue resources. Its use is similar to that of report server, i.e., either one of an acquirer or a supplier creating Risk or Issue resource, and publishing it in its own issue server and the other retrieving it.

### Issue Management

In contrast to risk, issue is an event that already took place that require attention and resolution to avoid a problem for the project. Issue management scenario can take place periodically similarly to reporting scenario, or it can take place more on as needed basis during project execution.
Systems and data flow of the scenario are described in [Issue management](#issue-management-1).

**Preconditions**

Issues are raised by examining regarding current situation of ScopeItem, WorkItem and Artifacts.
The acquirer determines a collection of issues to be managed for the project.

**Scenario**

1. The supplier creates Issue resources and registers them to the PROMCODE server.

1. The supplier notifies the acquirer of the registration of the issues.

1. The acquirer obtains information on each published issue from the PROMCODE server.

1. The acquirer reviews each issue and decides actions. Actions are to resolve the situation described by the issue. Issues reviewed includes all non-closed Issue resources including Issue resources registered at previous issue review activities.

1. The acquirer closes an issue if no actions and no monitoring are needed for it.

Activities in non-shared environment are similar to those in Risk management.

### Project Closing

Project closing scenario closes the project.

**Preconditions**

All the target of artifact has been achieved. All the risks and issues are resolved.

**Scenario**

1. A supplier registers actual end date and actual size of the Project resource to the PROMCODE server.

1. The supplier notifies the registration of the data to the acquirer.

1. The acquirer obtains the published actual data from PROMCODE server.

1. The acquirer preserves the whole project data for future work such as project analysis.

In non-shared environment, steps are done by the supplier publishing information and the acquirer retrieving it using report server.
