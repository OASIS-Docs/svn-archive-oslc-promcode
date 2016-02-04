# Use Cases and Scenarios{.informative}

This chapter describes use cases and scenarios for the OSLC PROMCODE Interface Specification Version 1.0.

## Use Cases

In this specification, the vocabulary used is based on commonly used terms in many real project management in contracted delivery. 
It is also consistent with global standards such as PMBOK and ISO 21500:2012.

In this chapter or following chapter, we use the following roles to illustrate the use cases or system flow sequences.

Acquirer
: A person in an acquirer organization.

Supplier
: A person in a supplier organization.

### Scope of Use Cases

The project planning phase, execution phase and project closing phase are target scope.

<figure id="scope-of-use-cases">
<img src="img/scope-of-use-cases.png" width="50%"/>
<figcaption>Scope of Use Cases</figcaption>
</figure>

The PROMCODE specification is applicable for project planning, execution and control process. 

In this section, there are eight scenarios are described, i.e., project planning, starting, status reporting, schedule problems, quality problems, plan change, issue management and risk management. 
Each scenario explains how to apply PROMCODE format data to exchange information between an acquirer and a supplier.

### Project Planning

**Preconditions**

Project initiation is already completed.
Project plan and target goal are agreed by all the stakeholders. 
The plan includes project duration, scopes, supporting work items, artifacts and target quality of the artifacts.
An acquirer and a supplier also agree on metric and unit size of scopes.

**Scenario**

1. An acquirer creates an initial plan.

1. According to the initial plan, the acquirer generates necessary resources such as 'Project', 'Plan', 'ScopeItem', 'WorkItem', 'Artifact' and 'Measure' resources  with planned value in the acquirer's project management tool.

1. The acquirer's project management tool pushes these resources to the PROMCODE server.

1. The PROMCODE server accepts PROMCODE resources and publishes a URL for each resource. 

1. The acquirer gets the URL and notifies a supplier of the URL.

In the project execution phase, there are four use cases, i.e., project start, status reporting, status aggregation and project closing.

### Project Execution and Control

After starting the project, the tasks assigned to each project members are executed and monitored by their project manager. 
The project information is summarized according to predefined project measures. 
Usually, the acquirer's project manager collects all suppliers’ report and reviews it periodically.
If a problem is found, the acquirer's project manager plans to fix it. 
Sometimes, a new project goal is introduced during project execution, and the initial project plan including project scope, work items and artifacts has to be modified. 
At the end of the project, all target measurers are achieved and the project is closed.


### Project Start

Project start scenario is considered as preparation for subsequent scenarios. 
Systems and data flow are described in [Project start](#project-start-1)

**Preconditions**

An acquire collects project information from suppliers and summarize them in the acquirer's project management tool.
On the other hand, a supplier uses a different type of project management tool to collect project information from team members. 
Each tool can convert project information to PROMCODE data format.
These tools also submit or retrieve PROMCODE resources from PROMCODE server.

Just before starting a project, an acquirer and a supplier must agree on project rules. 
The rules include status variation for issue and risk.


**Scenario**

1. An acquirer fills actual starting date of the project in the acquirer's project management tool and submits it to the PROMCODE server.

1. The PROMCODE server updates PROMCODE resources.

1. A supplier sets URLs, which is notified by the acquirer, to the supplier's p roject management tool.

1. The project management tool 'S' retrieves the latest project information from PROMCODE server.

### Status Reporting

Status reporting scenario is a periodical process during project execution. 
Systems and data flow are described in [Status reporting](#status-reporting-1).

**Preconditions**

The acquirer and the supplier agree on reporting data and its deadline. 
The PROMCODE server intermediates reporting information from the supplier to the acquirer.
The supplier and acquirer use their own project management tool.

**Scenario**

1. An acquirer defines an initial 'Report' resource which specify collecting resources in the acquirer's project management tool and pushes it to the PROMCODE server.

1. The PROMCODE server registers the 'Report' resource and publishes the URL. 

1. The acquirer gets the URL and notifies the supplier of the URL.
 
1. The supplier gets the "Report" and related resources, and updates its progress in the supplier's project management tool.

1. The supplier's project management tool pushes the updated resources to the PROMCODE server as their periodical report.

1. The acquirer's p　project management tool retrieves the "Report" and related resources from PROMCODE server.

### Review and Actions for Schedule Problems

Review and actions for schedule problems scenario is one of the typical event-driven process during project execution.
Systems and data flow are described in [Review and actions for schedule problems](#review-and-actions-for-schedule-problems-1).

**Preconditions**

Status reporting is periodically executed from suppliers to the acquirer.

**Scenario**

1. Reviews the difference between previous report and current one, and raises a concern if the following is observed.

    - Condition 1: No progress from the previous report

    - Condition 2: Risk of not meeting a schedule emerges with the current pace of progress.(May use past data on productivity to project risk.)

1. The acquirer interacts with the supplier on further update.

    - Reasons for delay

    - Outlook of meeting a schedule

1. Based on the interaction, the acquirer takes one of the following actions.

    1. No formal action, but with notice on the situation to monitor.

    1. Take action to address issues raised by the supplier without plan change.

    1. Escalate to stakeholders for possible plan change.

1. If it is necessary, plan will be changed. See details in the [Plan Change](#plan-change) scenario.

### Review and Actions for Quality Problems

Review and actions for quality problems scenario is one of the typical event-driven process during project execution.
Systems and data flow are described in [Review and actions for quality problems](#review-and-actions-for-quality-problems-1)

**Preconditions**

Status reporting is periodically executed from suppliers to the acquirer.

**Scenario**

1. The acquirer compares the previous report and current report and highlights the difference.

1. Reviews the difference and raises a concern if the progress is not sufficient and there is a risk of not meeting quality goals.

1. The acquirer interacts with the supplier on further update.

    1. Reasons of the current problem

    1. Outlook of meeting a goal

    1. Assess the impact to the overall project.

1. Based on the interaction, the acquirer takes one of the following actions.

    1. Stay with the current plan and monitor the issue raised by the supplier.

    1. Escalate to stakeholders for possible plan change.

1. If it is necessary, actions will be taken place. See details in the [Plan Change](#plan-change) scenario.

### Plan Change

Plan change scenario may occur if a plan does not look achievable.
Systems and data flow are described in [Plan change](#plan-change-1)

**Preconditions**

All stakeholders of the project agree to change the project goal for some reason. 
Typical reason is schedule delay, quality concern, or change of requirements.

**Scenario**

1. The acquirer determines to change current plan. The acquirer notifies the supplier of changes of the plan.

1. Each supplier reviews the new plan. The acquirer gets comment for it, and updates it if necessary.

1. The acquirer and all the suppliers get agreed.

1. The acquirer sets the new plan to the PROMCODE Server.

1. Each supplier gets the new plan from the PROMCODE Server.

### Risk Management

Risk management scenario is a periodical process during project execution.
Systems and data flow are described in [Risk management](#risk-management-1)

**Preconditions**

Some risks are identified and monitored related to the scopes, work items or artifacts in the project. 
The acquirer creates a collection of risks to manage all the identified risks.

**Scenario**

1. The acquirer evaluates potential risks, such as cost overrun, schedule delay or shortage of skills via the project.

1. The acquirer asks a supplier to register qualitative and quantitative aspect of risks in the project.

1. The supplier registers risk to the PROMCODE server.

1. The supplier notifies the registration of the risks to the acquirer.

1. The acquirer pulls the published risks from the PROMCODE server.

1. The Acquirer reviews the risks and decides which risks should be monitored, dealt as issues or closed.

### Issue Management

Issue management scenario is periodical process during project execution.
Systems and data flow are described in [Issue management](#issue-management-1)

**Preconditions**

Some issues are raised by scope, work items or artifacts in the project.
The acquirer creates a collection of issues to manage all the raised issues.

**Scenario**

1. The supplier registers issues to the PROMCODE server.

1. The supplier notifies the acquirer of the registration of the issues.

1. The acquirer pulls the published issues from the PROMCODE server.

1. The acquirer reviews the issues and decides plan change to fix them.

1. The acquirer close issues if the issue is no need to take action.

### Project Closing

Project closing scenario is considered as accomplishment of the prior scenarios.

**Preconditions**

All the target of artifact has been achieved. All the risks and issues are resolved.

**Scenario**

1. A supplier registers actual end date and actual size of the scope of the project to the PROMCODE server.

1. The supplier notifies the registration of the data to the acquirer.

1. The acquirer pulls the published actual data from PROMCODE server.

1. The acquirer preserves the whole project data for future works such as project analysis.
