# Systems and Data Flow for Scenarios

This chapter describes example data flows among tools and users for each
use case described in Appendix A.

## Roles and Tools

In this chapter, we use the following roles and tools to illustrate the
system flow sequences.

Acquirer
: A person in an acquirer organization.

Supplier
: A person in a supplier organization.

PROMCODE Server
: A tool which supports OSLC PROMCODE Interface Specification Version 1.0. It provides web user interface to access project management data in addition to REST services defined in OSLC PROMCODE Interface Specification Version 1.0.

PROMCODE Server Web UI
: Web user interface of PROMCODE Server. It provides user interfaces for the following operations:

-   Create Project and Plan
-   List projects
-   List plans for a project
-   List reports for a project
-   Pulish Report
-   Create Risk Collection
-   File Risk
-   Close Risk
-   Create Issue Collection
-   File Risk
-   Close Risk
-   Update Plan

Excel Adapter
: A tool which accept Excel files as input from user through its web user interface.

Excel Adapter Server Web UI
: 

Excel Client
: An excel file with Visual Basic macros which has capability to retrieve and submit PROMCODE RDF using PROMCODE services.


## Assumption (Pre-condition)

-   Initial ScopeItem, WorkItem, Artifact, Target were already defined
    as a result of offline meetings among acquirer and suppliers prior.
-   Adopt EMS for Metric and Unit

-   ScopeItemSize

~~~~~{.example}
    <ems:metric rdf:resource="http://open-services.net/ns/ems/metric#Effort" />
    <ems:unitOfMeasure rdf:resource="http://open-services.net/ns/ems/unit#PersonMonth" />
~~~~~

-   Target (Source Code artifact)

~~~~~{.example}
<ems:metric rdf:resource="http://open-services.net/ns/ems/metric#Sloc" />
<ems:unitOfMeasure rdf:resource="http://open-services.net/ns/ems/unit#Loc" />
~~~~~

-   Target (Test Case artifact)

~~~~~{.example}
<ems:metric rdf:resource="http://open-services.net/ns/ems/metric#Defects" />
<ems:unitOfMeasure rdf:resource="http://open-services.net/ns/ems/unit#Defect" />
~~~~~

-   Define own status values for Issue and Rick resources
    -   <http://example.com/project/status#open>
    -   <http://example.com/project/status#inprogress>
    -   <http://example.com/project/status#closed>

## Scenarios

### Project start

This scenario illustrates how OSLC PROMCODE 1.0 may be used in the
process of starting a project.

Project start is the first phase in the lifecycle of a project.

#### Scenario

The first step of starting project is to create a project resource and a
plan resource in PROMCODE server through PROMCODE Server Web UI.

1.  Acquirer inputs the following information in the PROMCDE Server Web
    UI and clicks the button "Create Project with Plan".

    -   project name : "projX"

    -   plan name : "planX"

    -   metric and unit of size of ScopeItem: "Person Month"

2.  PROMCODE Server Web UI submits HTTP GET request to the PROMCODE Sever and retrieves the Project Container resource,
    which is the top-level resource of the PROMCODE resource model.

3.  PROMCODE Server Web UI creates a new Project resource, projX, from the information which is set at step1.

4.  PROMCODE Server Web UI submits HTTP POST request that includes the projX resource to the Project Container.

5.  PROMCODE Server creates the projX resource and returns the URL to the PROMCODE Server Web UI.

6.  PROMCODE Server Web UI submits HTTP GET request to the PROMCODE Server and retrieves the projX resource, and
    extracts the ManagedItem Container.

7.  PROMCODE Server Web UI creates a new Plan resource, planX, from the information which is set at step1.

8.  PROMCODE Server Web UI submits HTTP POST request that the planX resource
    to the ManagedItem Container.

9.  PROMCODE Server creates the planX resource,
    and returns the URL to Acquirer through its Web UI.

Listing of Project resource

~~~~~{.example}
<?xml version="1.0"?>
<oslc_promcode:Project xmlns:rdf="http://www.w3.org/1999/02/22-rdf-syntax-ns#"
   xmlns:dcterms="http://purl.org/dc/terms/" xmlns:oslc_promcode="http://open-services.net/ns/promcode#"
   rdf:about="http://example.com/pm/projects/100">
   <dcterms:identifier>100</dcterms:identifier>
   <dcterms:title>projX</dcterms:title>
   <oslc_promcode:metrixOfScopeItemSize resource=”http://open-services.net/ns/ems/metric#Effort” />
   <oslc_promcode:unitOfScopeItemSize resource=”http://open-services.net/ns/ems/unit#PersonMonth” />
</oslc_promcode:Project>
~~~~~

Listing of Plan resource

~~~~~{.example}
<?xml version="1.0"?>
<oslc_promcode:Plan xmlns:rdf="http://www.w3.org/1999/02/22-rdf-syntax-ns#"
   xmlns:dcterms="http://purl.org/dc/terms/" xmlns:oslc_promcode="http://open-services.net/ns/promcode#"
   rdf:about="http://example.com/pm/plans/200">
   <dcterms:identifier>200</dcterms:identifier>
   <dcterms:title>planX</dcterms:title>
   <oslc_promcode:belongsTo>http://example.com/pm/projects/100</oslc_promcode:belongsTo>
</oslc_promcode:Plan>
~~~~~

The next step is to fill scope items for the plan.

10.  Acquirer creates <a href="#fig-data-xls">an Excel file</a> which contains all scope
    items for projX.

<figure id="fig-data-xls">
<img src="img/data-xls.png" width="80%"/>
<figcaption>`data.xls`</figcaption>
</figure>

11.  Acquirer creates <a href="#fig-mapping-xls">another Excel file</a> which defines
    mapping from Excel cells in data.xls file to PROMCODE resources and
    properties.

<figure id="fig-mapping-xls">
<img src="img/mapping-xls.png" width="80%"/>
<figcaption>`mapping.xls`</figcaption>
</figure>

12.  Acquirer sends the planX URL and two Excel files to Excel Adapter
through its Web UI. 

13.  Excel Adapter submits HTTP GET request to the PROMCODE Server and retrieves the planX resource and 
    the associated projX resource. Excel Adapter then extracts the MangedItem Container.

14.  Excel Adapter parses the `data.xml` using mapping information defined in
`mapping.xls`, creates PROMCODE ScopeItem, WorkItem, Artifact, Target,
Measure resources.

15.  Excel Adapter submits HTTP POST request that includes ScopeItem, WorkItem and Artifact resources,
    to the ManagedItem Container.

16.  PROMCODE Server creates new ScopeItem, WorkItem and Artifact resources, and returns the URLs to
    Excel Adapter.

17.  Excel Adapter submits HTTP GET request to the PROMCODE Server, and retrieves the Artifact resources,
    with which the Target and Measure resources are associated.

18.  Excel Adapter extracts Target Container and Measure Container for each Artifact resource, and submits
    HTTP POST request that includes Target and Measure resources to the Target Container and Measure Container
    respectively.

Listing of ScopeItem resource

~~~~~{.example}
<?xml version="1.0"?>
<oslc_promcode:ScopeItem xmlns:rdf="http://www.w3.org/1999/02/22-rdf-syntax-ns#"
   xmlns:dcterms="http://purl.org/dc/terms/" xmlns:oslc_promcode="http://open-services.net/ns/promcode#"
   rdf:about="http://example.com/pm/scopeitems/1010">
   <dcterms:identifier>1010</dcterms:identifier >
   <dcterms:title>Make Reservation UI</dcterms:title>
   <oslc_promcode:plannedSize>20</oslc_promcode:plannedSize>
</oslc_promcode:ScopeItem>
~~~~~

Listing of Artifact resource

~~~~~{.example}
<?xml version="1.0"?>
<oslc_promcode:Artifact xmlns:rdf="http://www.w3.org/1999/02/22-rdf-syntax-ns#"
   xmlns:dcterms="http://purl.org/dc/terms/" xmlns:oslc_promcode="http://open-services.net/ns/promcode#"
   rdf:about="http://example.com/pm/artifacts/2010">
   <dcterms:identifier>2010</dcterms:identifier >
   <dcterms:title>Make Reservation UI Source Code</dcterms:title>
<oslc_promcode:producedFor>http://example.com/pm/scopeitem/1010</oslc_promcode:producedFor>
</oslc_promcode:Artifact>
~~~~~

Listing of WorkItem resource

~~~~~{.example}
<?xml version="1.0"?>
<oslc_promcode:WorkItem xmlns:rdf="http://www.w3.org/1999/02/22-rdf-syntax-ns#"
   xmlns:dcterms="http://purl.org/dc/terms/" xmlns:oslc_promcode="http://open-services.net/ns/promcode#"
   rdf:about="http://example.com/pm/workitems/3010">
   <dcterms:identifier>3010</dcterms:identifier >
   <dcterms:title>Implement Make Reservation UI</dcterms:title>
   <oslc_promcode:planedStartDate>2015-01-05</oslc_promcode: planedStartDate >
   <oslc_promcode:planedEndDate>2015-03-31</oslc_promcode: planedEndDate >
<oslc_promcode:requiredBy>http://example.com/pm/artifact/2010</oslc_promcode:requiredBy>
</oslc_promcode:WorkItem >
~~~~~

Listing of Measure resource for code size

~~~~~{.example}
<?xml version="1.0"?>
<oslc_promcode:Meaure xmlns:rdf="http://www.w3.org/1999/02/22-rdf-syntax-ns#"
   xmlns:dcterms="http://purl.org/dc/terms/" xmlns:oslc_promcode="http://open-services.net/ns/promcode#"
   rdf:about="http://example.com/pm/measures/6100">
   <dcterms:title>Code size (kloc)</dcterms:title>
   <oslc_promcode:value>10</oslc_promcode:value>
   <oslc_promcode:metricOfMeasure resource=”http://open-services.net/ns/ems/metric#Sloc” />
   <oslc_promcode:unitOfMeasure resource=”http://open-services.net/ns/ems/unit#Loc” />
</oslc_promcode:Measure>
~~~~~
Listing of Measure resource for number of defects

~~~~~{.example}
<?xml version="1.0"?>
<oslc_promcode:Meaure xmlns:rdf="http://www.w3.org/1999/02/22-rdf-syntax-ns#"
   xmlns:dcterms="http://purl.org/dc/terms/" xmlns:oslc_promcode="http://open-services.net/ns/promcode#"
   rdf:about="http://example.com/pm/measures/6200">
   <dcterms:title>Number of defects</dcterms:title>
   <oslc_promcode:value>10</oslc_promcode:value>
   <oslc_promcode:metricOfMeasure resource=”http://open-services.net/ns/ems/metric#Defects” />
   <oslc_promcode:unitOfMeasure resource=”http://open-services.net/ns/ems/unit#Defect” />
</oslc_promcode:Measure>
~~~~~

Listing of Target resource

~~~~~{.example}
<?xml version="1.0"?>
<oslc_promcode:Target xmlns:rdf="http://www.w3.org/1999/02/22-rdf-syntax-ns#"
   xmlns:dcterms="http://purl.org/dc/terms/" xmlns:oslc_promcode="http://open-services.net/ns/promcode#"
   rdf:about="http://example.com/pm/targets/4000">
   <oslc_promcode:definedFor>http://example.com/pm/artifacts/2010</oslc_promcode:definedFor>
   <oslc_promcode:determins>http://example.com/pm/measures/6100</oslc_promcode:determins>
   <oslc_promcode:determins>http://example.com/pm/measures/6200</oslc_promcode:determins>
</oslc_promcode:Target>
~~~~~

Listing of updated Plan resource

~~~~~{.example}
<?xml version="1.0"?>
<oslc_promcode:Plan xmlns:rdf="http://www.w3.org/1999/02/22-rdf-syntax-ns#"
   xmlns:dcterms="http://purl.org/dc/terms/" xmlns:oslc_promcode="http://open-services.net/ns/promcode#"
   rdf:about="http://example.com/pm/plans/200">
   <dcterms:identifier>200</dcterms:identifier>
   <dcterms:title>planX</dcterms:title>
   <oslc_promcode:belongsTo>http://example.com/pm/projects/100</oslc_promcode:belongsTo >
   <oslc_promcode:collects>http://example.com/pm/scopeitems/1010</oslc_promcode:collects >
</ oslc_promcode:Plan>
~~~~~

19.  Excel Adapter’s Web UI displays list of SopeItem resources.

Acquirer sends an e-mail to Supplier to notify URL of planX and ask
supplier to review it.

When Supplier receives the notification from Acquirer, Supplier reviews
the planX using Excel Client.

20.  Supplier sets planX URL to Excel Client.

21.  Excel Client submits HTTP GET request to the PROMCODE server and retrieves Scope Item resources for planX from PROMCODE server and display the Scope Item resources on Excel sheet.

22.  Supplier reviews the scope items on the Excel.

#### Summary Sequence Diagram

The following sequence diagram summarizes Project Start scenario:

<figure id="project-start-with-promcode-with-excel">
![](img/project-start-with-promcode-with-excel.png)
<figcaption>Project start with PROMCODE with Excel</figcaption>
</figure>


### Status reporting

This scenario illustrates how OSLC PROMCODE 1.0 may be used in the
process of status reporting.

Status reporting is a middle phase during project execution.

#### Scenario

First, Supplier gets the plan planX and ScopeItem, WorkItem and Artifact resources that are associated with planX.

1. Supplier inputs the planX URL to Excel Client.

2. Excel Client submits HTTP GET request to the PROMCODE Server and retrieves the planX resource and associated projX resouce.

3. Excel Client parses the planX resource and lists associated resources, such as ScopeItem, WorkItem and Artifact resources.

4. Excel Client then submits GET request to the PROMCODE Server and retrieves the ScopeItem, WorkItem, Artifact, Target and Measure resources.

5. Excel Client parses the resources and converts them to human readable format to display the resources.

6. Supplier reviews the resources.

Next, Supplier updates and createsthe ScopeItem, WorkItem, Artifact, Measure and Mesasurement resources, based on the current status of the project.

7. Supplier updates the resources on Excel Client

Next, Supplier publishes the report reportX to the PROMCODE server.

8. Supplier click the button "Publish Report" on the Excel Client.

9. Excel Client creates Measure and Measurement resources based on the update by Supplier.

10. Excel Client extracts Measure Container and Measurement Container for each Artifact resource, and submits
   HTTP POST request that includes Measure and Measurement resources to the Measure Container and Measurement Conatiner
   respectively..

Listing of Measure resource for code size

~~~~~{.example}
<?xml version="1.0"?>
<oslc_promcode:Meaure xmlns:rdf="http://www.w3.org/1999/02/22-rdf-syntax-ns#"
   xmlns:dcterms="http://purl.org/dc/terms/" xmlns:oslc_promcode="http://open-services.net/ns/promcode#"
   rdf:about="http://example.com/pm/measures/6101">
   <dcterms:title>Code size (kloc)</dcterms:title>
   <oslc_promcode:value >15</oslc_promcode:value>
   <oslc_promcode:metricOfMeasure resource=”http://open-services.net/ns/ems/metric#Sloc” />
   <oslc_promcode:unitOfMeasure resource=”http://open-services.net/ns/ems/unit#Loc” />
</oslc_promcode:Measure>
~~~~~

Listing of Measurement resource

~~~~~{.example}
<?xml version="1.0"?>
<oslc_promcode:Measurement xmlns:rdf="http://www.w3.org/1999/02/22-rdf-syntax-ns#"
   xmlns:dcterms="http://purl.org/dc/terms/" xmlns:oslc_promcode="http://open-services.net/ns/promcode#"
   rdf:about="http://example.com/pm/measurements/5010">
   <dcterms:date>2015-03-15</dcterms:date>
   <oslc_promcode:observes>http://example.com/pm/artifacts/2010</oslc_promcode:observes>
   <oslc_promcode:determins>http://example.com/pm/measures/6101</oslc_promcode:determins>
</oslc_promcode:Mreasurement>

~~~~~

11. Excel Client submits HTTP PUT request to the PROMCODE server and updates ScopeItem and WorkItem resources in planX.

Listing of ScopeItem resource

~~~~~{.example}
<?xml version="1.0"?>
<oslc_promcode:ScopeItem xmlns:rdf="http://www.w3.org/1999/02/22-rdf-syntax-ns#"
   xmlns:dcterms="http://purl.org/dc/terms/" xmlns:oslc_promcode="http://open-services.net/ns/promcode#"
   rdf:about="http://example.com/pm/scopeitems/1010">
   <dcterms:identifier>1010</dcterms:identifier>
   <dcterms:title>Reservation System</dcterms:title>
   <oslc_promcode:plannedSize>20</oslc_promcode:plannedSize>
   <oslc_promcode:actualSize>25</oslc_promcode:actualSize>
</oslc_promcode:ScopeItem>
~~~~~

Listing of WorkItem resource

~~~~~{.example}
<?xml version="1.0"?>
<oslc_promcode:WorkItem xmlns:rdf="http://www.w3.org/1999/02/22-rdf-syntax-ns#"
   xmlns:dcterms="http://purl.org/dc/terms/" xmlns:oslc_promcode="http://open-services.net/ns/promcode#"
   rdf:about="http://example.com/pm/workitems/3010">
   <dcterms:identifier>3010</dcterms:identifer>
   <dcterms:title>Implement Reservation System</dcterms:title>
   <oslc_promcode:planedStartDate>2015-01-05</oslc_promcode: planedStartDate >
   <oslc_promcode:actualStartDate>2015-01-05</oslc_promcode:actualStartDate >
   <oslc_promcode:planedEndDate>2015-03-31</oslc_promcode: planedEndDate >
<oslc_promcode:requiredBy>http://example.com/pm/artifact/2010</oslc_promcode:requiredBy>
</oslc_promcode:WorkItem >
~~~~~

12. Excel Client creates a new Report resource, reportX.

13. Excel Client extracts Report Container from the projX resource, and submits HTTP POST request that
    includes the Report resource to the Report Container.

Listing of Report resource

~~~~~{.example}
<?xml version="1.0"?>
<oslc_promcode:Report xmlns:rdf="http://www.w3.org/1999/02/22-rdf-syntax-ns#"
   xmlns:dcterms="http://purl.org/dc/terms/" xmlns:oslc_promcode="http://open-services.net/ns/promcode#"
   rdf:about="http://example.com/pm/reports/300">
   <dcterms:identifier>300</dcterms:identifier>
   <dcterms:title>reportX</dcterms:title>
   <dcterms:date>2015-03-15</dcterms:date>
   <oslc_promcode:belongsTo> http://example.com/pm/projects/100</oslc_promcode:belongsTo >
</oslc_promcode:Report>
~~~~~

14. PROMCODE server returns the URL of ReportX.

15. Excel Client displays the URL of reportX so that Supplier can get the URL.

Now the Report resource reportX is created and it’s ready to review by Acquirer. Supplier notifies the URL of reportX to Acquirer.

16. Supplier sends an e-mail which contains the URL of reportX

Upon the notification, Acquirer starts review of the status of the project.

17. Acquirer gets the URL of reportX from the e-mail, then set it to the Excel Client.

18. Excel Client submits HTTP GET request to the PROMCODE server and retrieve the reportX resource.

19. Excel Client parses the reportX resources and lists associated resources, such as ScopeItem, WorkItem and Artifact resources.

20. Excel Client then submits HTTP GET request to the PROMCODE server and retrieve the ScopeItem, WorkItem and Artifact, Measure and Measurement resources.

21. Excel Client parses the resources and converts them to human readable format. Excel Client displays the resources.

22. Acquirer reviews the resources.

#### Summary Sequence Diagram

The following sequence diagram summarizes Status reporting scenario:

<figure id="status-reporting">
![](img/status-reporting.png)
<figcaption>Status Reporting</figcaption>
</figure>

###  Review and actions for schedule problems

This use case is just interaction between persons. As the results, the scenario continues to the Risk Management scenario.

### Review and actions for quality problems

This use case is just interaction between persons. As the results, the scenario continues to the Risk Management scenario. 

### Risk Management

This scenario illustrates how OSLC PROMCODE 1.0 may be used in the process of risk management.

#### Scenario

First Acquirer evaluates the reportX and finds possible risks.

1. Acquirer sets the URL of reportX to Excel Client

2. Excel Client submits HTTP GET request to PROMCODE server to retrieve reportX resource and associated projX resouce.

3. Excel Client parses the reportX resource and list associated resources, such as ScopeItem, WorkItem, Artifact, Measurement and Measure.

4. Excel Client displays the resources on the sheet.

5. Acquirer then reviews the resources and finds possible risks. 

Next, Acquirer registers a RiskCollection resource that is a placeholder of risks.

6. Acquirer clicks the "Create RiskCollection" button on PROMCODE Server Web UI.

7. PROMCODE Server Web UI extracts RiskCollection Container from the projX resource.

8. PROMCODE Server Web UI creates a new RiskCollection resource riskCollectionX, and submits HTTP POST request 
   that includes the RiskCollection resource to the RiskCollection Container.

Listing of RiskCollection resource

~~~~~{.example}
<?xml version="1.0"?>
<oslc_promcode:RiskCollection xmlns:rdf="http://www.w3.org/1999/02/22-rdf-syntax-ns#"
   xmlns:dcterms="http://purl.org/dc/terms/" xmlns:oslc_promcode="http://open-services.net/ns/promcode#"
   rdf:about="http://example.com/pm/riskcollections/800">
   <dcterms:identifier>800</dcterms:identifier>
   <dcterms:title>riskCollectionX</dcterms:title>
   <oslc_promcode:belongsTo> http://example.com/pm/projects/100</oslc_promcode:belongsTo>
</oslc_promcode:RiskCollection>
~~~~~

9. PROMCODE Server returns the URL of riskCollectionX resource to PROMCODE Server Web UI.

10. PROMCODE Server Web UI displays the URL of riskCollectionX.

Acquirer notify the URL of riskCollectionX to Supplier, and ask to file possible risks.

11. Acquirer sends an e-mail which contains the URL of riskCollectionX

Supplier already identifies possible risks during project execution, then supplier registers a Risk for riskCollectionX.

12. Supplier sets the URL of riskCollectionX to PROMCODE Server Web UI.

13. Supplier click the "File Risk" button on PROMCODE Server Web UI.

14. PROMCODE Server Web UI creates a new Risk resource, riskX.

15. PROMCODE Server Web UI extracts ManagedItem Container from projX resource, and submits HTTP POST request 
    that includes riskX resource to the ManagedItem Container.

Listing of Risk resource

~~~~~{.example}
<?xml version="1.0"?>
<oslc_promcode:Risk xmlns:rdf="http://www.w3.org/1999/02/22-rdf-syntax-ns#"
   xmlns:dcterms="http://purl.org/dc/terms/" xmlns:oslc_promcode="http://open-services.net/ns/promcode#"
   rdf:about="http://example.com/pm/risks/8000">
   <dcterms:identifier>8000</dcterms:identifier>
   <dcterms:title>Work load for Make Reservation UI may exceed estimation</dcterms:title>
   <oslc_promcode:raisedDate>2015-03-15</oslc_promcode:raisedDate>
   <oslc_promcode:identifiedFor>http://example.com/pm/scopeitem/1010</oslc_promcode:identifiedFor>
   <oslc_promcode:stateOfRisk resource=” http://example.com/project/status#open” />
</oslc_promcode:Risk>
~~~~~

16. PROMCODE Server Web UI submits HTTP PUT request to PROMCODE Server to update the riskCollectionX to have the riskX.

Listing of RiskCollection resource

~~~~~{.example}
<?xml version="1.0"?>
<oslc_promcode:RiskCollection xmlns:rdf="http://www.w3.org/1999/02/22-rdf-syntax-ns#"
   xmlns:dcterms="http://purl.org/dc/terms/" xmlns:oslc_promcode="http://open-services.net/ns/promcode#"
   rdf:about="http://example.com/pm/riskcollections/800">
   <dcterms:identifier>800</dcterms:identifier>
   <dcterms:title>riskCollectionX</dcterms:title>
   <oslc_promcode:belongsTo> http://example.com/pm/projects/100</oslc_promcode:belongsTo>
   <oslc_promcode:collects> http://example.com/pm/risks/8000</oslc_promcode:collects>
</oslc_promcode:RiskCollection>
~~~~~

17. PROMCODE Server returns the URL of riskX to PROMCODE server Web UI.

19. PROMCODE Server Web UI displays the URL of riskX.

Now the riskX is ready to review by Acquirer. Supplier notify the URL of riskX to Acquirer.

20. Supplier sends an e-mail which contains the URL of riskX.

Acquirer reviews the riskX and creates a new issue.

21. Acquirer set the URL of issueX to get the resource to PROMCODDE Server Web UI.

22. PROMCODE Server Web UI submits HTTP GET request to PROMCODE server, and retrieves the issueX.

23. PROMCODE Server returns issueX resource to PROMCODE Server Web UI.

24. PROMCODE Server Web UI displays the issueX.

25. Acquire reviews the issueX.

26. Go to Issue Management scenario to create a new issue if necessary.

Acquirer then closes the riskX.

27. Acquirer clicks the "Close Risk" button on PROMCODE Server Web UI, if the riskX is no longer needed.

28. PROMCODE Server Web UI changes the statusOfRisk property of the riskX to "Closed", and submits HTTP PUT request to PROMCODE Server.

Listing of Risk resource

~~~~~{.example}
<?xml version="1.0"?>
<oslc_promcode:Risk xmlns:rdf="http://www.w3.org/1999/02/22-rdf-syntax-ns#"
   xmlns:dcterms="http://purl.org/dc/terms/" xmlns:oslc_promcode="http://open-services.net/ns/promcode#"
   rdf:about="http://example.com/pm/risks/8000">
   <dcterms:identifier>8000</dcterms:identifier>
   <dcterms:title>Work load for Make Reservation may exceed estimation</dcterms:title>
   <oslc_promcode:raisedDate>2015-03-31</oslc_promcode:raisedDate>
   <oslc_promcode:identifiedFor>http://example.com/pm/scopeitem/1010</oslc_promcode:identifiedFor>
   <oslc_promcode:stateOfRisk resource=” http://example.com/project/status#closed” />
</oslc_promcode:Risk>
~~~~~

29. PROMCODE server returns the closed riskX resource to PROMCODE Server Web UI.

30. PROMCODE Server Web UI displays the closed riskX.

#### Summary Sequence Diagram

The following sequence diagram summarizes Risk Management scenario:

<figure id="risk-management">
![](img/risk-management.png)
<figcaption>Risk Management</figcaption>
</figure>

### Issue Management

This scenario illustrates how OSLC PROMCODE 1.0 may be used in the process of issue management.

### Scenario

First, Acquirer registers an IssueCollection resource that is a placeholder of issues.

1.  Acquirer clicks the "Create IssueCollection" button on PROMCODE Server Web UI.

2.  PROMCODE Server Web UI creates a new IssueCollection resource, issueCollectionX.

3.  PROMCODE Server Web UI extracts IssueCollection Container from the projX resource, and 
    submits HTTP POST request that includes issueCollectionX resource to the IssueCollection Container.

Listing of IssueCollection resource

~~~~~{.example}
<?xml version="1.0"?>
<oslc_promcode:IssueCollection xmlns:rdf="http://www.w3.org/1999/02/22-rdf-syntax-ns#"
   xmlns:dcterms="http://purl.org/dc/terms/" xmlns:oslc_promcode="http://open-services.net/ns/promcode#"
   rdf:about="http://example.com/pm/issuecollections/710">
   <dcterms:identifier>710</dcterms:identifier>
   <dcterms:title>issueCollectionX</dcterms:title>
   <oslc_promcode:belongsTo> http://example.com/pm/projects/100</oslc_promcode:belongsTo>
</oslc_promcode:IssueCollection>
~~~~~

4.  PROMCODE Server returns the URL of issueCollectionX resource to PROMCODE Server Web UI.

5.  PROMCODE Server Web UI displays the URL of issueCollectionX.

Acquirer notify the URL of issueCollectionX to Supplier.

6.  Acquirer sends an e-mail which contains the URL of issueCollectionX

Supplier already identifies possible issues during the project execution, then supplier registers an Issue for issueCollectionX.

7.  Supplier sets the URL of issueCollectionX to PROMCODE Server Web UI.

8.  Supplier clicks the "File Issue" button on PROMCODE Server Web UI.

9.  PROMCODE Server Web UI creates a new Issue resource, issueX.

10.  PROMCODE Server Web UI extracts ManagedItem Conatiner from the projX resource, and csubmits HTTP POST request 
    that includes the issueX resource to the ManagedItem Container.

Listing of Issue resource

~~~~~{.example}
<?xml version="1.0"?>
<oslc_promcode:Issue xmlns:rdf="http://www.w3.org/1999/02/22-rdf-syntax-ns#"
   xmlns:dcterms="http://purl.org/dc/terms/" xmlns:oslc_promcode="http://open-services.net/ns/promcode#"
   rdf:about="http://example.com/pm/issues/7010">
   <dcterms:identifier>7010</dcterms:identifier>
   <dcterms:title>Estimation for Make Reservation UI needs to be updated</dcterms:title>
   <oslc_promcode:raisedDate>2015-03-15</oslc_promcode:raisedDate>
<oslc_promcode:raisedFor>http://example.com/pm/scopeitem/1010</oslc_promcode:raisedFor>
   <oslc_promcode:stateOfIssue resource="http://example.com/project/status#open" />
</oslc_promcode:Issue>
~~~~~

11.  PROMCODE Server Web UI submits HTTP PUT request to PROMCODE server to update the issueCollectionX to have the issueX.

Listing of IssueCollection resource

~~~~~{.example}
<?xml version="1.0"?>
<oslc_promcode:IssueCollection xmlns:rdf="http://www.w3.org/1999/02/22-rdf-syntax-ns#"
   xmlns:dcterms="http://purl.org/dc/terms/" xmlns:oslc_promcode="http://open-services.net/ns/promcode#"
   rdf:about="http://example.com/pm/issuecollections/710">
   <dcterms:identifier>710</dcterms:identifier>
   <dcterms:title>issueCollectionX</dcterms:title>
   <oslc_promcode:belongsTo> http://example.com/pm/projects/100</oslc_promcode:belongsTo>
   <oslc_promcode:collects> http://example.com/pm/issues/7010</oslc_promcode:collects>
</oslc_promcode:IssueCollection>
~~~~~

12.  PROMCODE Server returns the URL of issueX to PROMCODE Server Web UI.

13.  PROMCODE Server Web UI displays the URL of issueX.

Now the issueX is ready to review by Acquirer. Supplier notify the URL of issueX to Acquirer.

14.  Supplier sends an e-mail which contains the URL of issueX.

Acquirer reviews the issueX and change plan.

15.  Acquirer sets the URL of issueX to get the resource to PROMCODDE Server Web UI.

16.  PROMCODE Server Web UI submits HTTP GET request to PROMCODE server, and retrieves the issueX.

17.  PROMCODE Server returns issueX resource to PROMCODE Server Web UI.

18.  PROMCODE Server Web UI displays the issueX.

19.  Acquire reviews the issueX.

20.  Go to Plan Change scenario to change plan if necessary.

Acquirer then closes the issueX

21.  Acquirer clicks the "Close Issue" button on PROMCODE Server Web UI.

22.  PROMCODE Server Web UI changes the statusOfIssue property of the issueX to "Closed", and submits HTTP PUT request to PROMCODE Server.

Listing of Issue resource

~~~~~{.example}
<?xml version="1.0"?>
<oslc_promcode:Issue xmlns:rdf="http://www.w3.org/1999/02/22-rdf-syntax-ns#"
   xmlns:dcterms="http://purl.org/dc/terms/" xmlns:oslc_promcode="http://open-services.net/ns/promcode#"
   rdf:about="http://example.com/pm/issues/7010">
   <dcterms:identifier>7010</dcterms:identifier>
   <dcterms:title>Estimation for Make Reservation UI needs to be updated</dcterms:title>
   <oslc_promcode:raisedDate>2015-03-15</oslc_promcode:raisedDate>
<oslc_promcode:raisedFor>http://example.com/pm/scopeitem/1010</oslc_promcode:raisedFor>
   <oslc_promcode:stateOfIssue resource="http://example.com/project/status#closed" />
</oslc_promcode:Issue>
~~~~~

23.	PROMCODE Server returns the closed issueX resource to PROMCODE Server Web UI.

24.	PROMCODE Server Web UI displays the closed issueX.

#### Summary Sequence Diagram

The following sequence diagram summarizes Issue Management scenario:

<figure id="issue-management">
![](img/issue-management.png)
<figcaption>Issue Management</figcaption>
</figure>


### Plan Change

This scenario illustrates how OSLC PROMCODE 1.0 may be used in the process of Plan Change scenario described in chapter 6.3.2.5

#### Scenario

First, Acquirer gets the plan planX and ScopeItem, WorkItem and Artifact resources that are associated with planX.

1.  Acquirer inputs the planX URL to Excel Client.

2.  Excel Client submits HTTP GET request to the PROMCODE server and retrieves the planX resource and associated projX resource.

3.  Excel Client parses the planX resource and lists associated resources, such as ScopeItem, WorkItem and Artifact resources.

4.  Excel Client then submits HTTP GET request to the PROMCODE server and retrieve the ScopeItem, WorkItem, Artifact, Measure, Measurement and Target resources. 

5.  Excel Client parses the resources and converts them to human readable format to display the resources.

Next, Acquirer updates the ScopeItem, WorkItem, Artifact, Measure and Target resources for the changes of plan.

6.  Acquirer updates the resources on Excel Client

Next, Acquirer publishes the plan to the PROMCODE server.

7.  Acquirer click the button "Update Plan" on the Excel Client.

8.  Exel Client submits HTTP PUT request to the PROMCODE server and updates ScopeItem resources in planX.

Listing of ScopeItem resource

~~~~~{.example}
<?xml version="1.0"?>
<oslc_promcode:ScopeItem xmlns:rdf="http://www.w3.org/1999/02/22-rdf-syntax-ns#"
   xmlns:dcterms="http://purl.org/dc/terms/" xmlns:oslc_promcode="http://open-services.net/ns/promcode#"
   rdf:about="http://example.com/pm/scopeitems/1010">
   <dcterms:identifier>1010</dcterms:identifier>
   <dcterms:title>Reservation System</dcterms:title>
   <oslc_promcode:plannedSize>25</oslc_promcode:plannedSize>
   <oslc_promcode:actualSize>25</oslc_promcode:actualSize>
</oslc_promcode:ScopeItem>
~~~~~

9.  Excel Client creates a new Measure resource.

10.  Excel Client extracts ManagedItem Container from the projX resource, and submits HTTP POST request that
    includes the Measure resource to the ManagedItem Container.

Listing of Measure resource for code size

~~~~~{.example}
<?xml version="1.0"?>
<oslc_promcode:Measure xmlns:rdf="http://www.w3.org/1999/02/22-rdf-syntax-ns#"
   xmlns:dcterms="http://purl.org/dc/terms/" xmlns:oslc_promcode="http://open-services.net/ns/promcode#"
   rdf:about="http://example.com/pm/measures/6102">
   <dcterms:title>Code size (kloc)</dcterms:title>
   <oslc_promcode:value >15</oslc_promcode:value>
   <oslc_promcode:metricOfMeasure resource="http://open-services.net/ns/ems/metric#Sloc" />
   <oslc_promcode:unitOfMeasure resource="http://open-services.net/ns/ems/unit#Loc" />
</oslc_promcode:Measure>
~~~~~

11.  Excel Client submit HTTP PUT request to the PROMCODE server to update Target resource.

Listing of Target resource

~~~~~{.example}
<?xml version="1.0"?>
<oslc_promcode:Target xmlns:rdf="http://www.w3.org/1999/02/22-rdf-syntax-ns#"
   xmlns:dcterms="http://purl.org/dc/terms/" xmlns:oslc_promcode="http://open-services.net/ns/promcode#"
   rdf:about="http://example.com/pm/targets/4000">
   <oslc_promcode:definedFor>http://example.com/pm/artifacts/2010</oslc_promcode:definedFor>
   <oslc_promcode:determins>http://example.com/pm/measures/6102</oslc_promcode:determins>
   <oslc_promcode:determins>http://example.com/pm/measures/6200</oslc_promcode:determins>
</oslc_promcode:Target>
~~~~~

12.  Excel Client creates a new Plan resource, planX-2.

13.  Excel Client extracts Plan Conatiner from the projX resource, and submits HTTP POST request that
     includes the planX-2 resource to the Plan Container.

Listing of updated Plan resource 

~~~~~{.example}
<?xml version="1.0"?>
<oslc_promcode:Plan xmlns:rdf="http://www.w3.org/1999/02/22-rdf-syntax-ns#"
   xmlns:dcterms="http://purl.org/dc/terms/" xmlns:oslc_promcode="http://open-services.net/ns/promcode#"
   rdf:about="http://example.com/pm/plans/201">
   <dcterms:identifier>201</dcterms:identifier>
   <dcterms:title>planX-2</dcterms:title>
   <oslc_promcode:belongsTo>http://example.com/pm/projects/100</oslc_promcode:belongsTo >
   <oslc_promcode:collects>http://example.com/pm/scopeitems/1010</oslc_promcode:collects >
</oslc_promcode:Plan>
~~~~~

14.  PROMCODE Server returns the URL of planX-2.

15.  Excel Client displays the URL of planX-2 so that Acquirer can get the URL.

Now the Plan resource planX-2 is created and it’s ready to review by Supplier. Acquirer notifies the URL of planX-2 to Supplier.

16.  Acquirer sends an e-mail which contains the URL of planX-2.

Upon the notification, Supplier starts review of the change of the plan.

17.  Supplier gets the URL of planX-2 from the e-mail, then sets it to the Excel Client.

18.  Excel Client submits HTTP GET request to the PROMCODE Server and retrieves the planX-2 resource. 

19.  Excel Client parses the planX-2 resources and lists associated resources, such as ScopeItem, WorkItem and Artifact resources.

20.  Excel Client then submits HTTP GET request to the PROMCODE Server and retrieves the ScopeItem, WorkItem and Artifact resources. 

21.  Excel Client parses the resources and converts them to human readable format. Excel Client displays the resources.

22.  Supplier reviews the resources.

23.  Supplier notifies the result of review to Acquirer.

If necessary, Acquirer update the plan again by go through the scenario again.

#### Summary Sequence Diagram

The following sequence diagram summarizes Plan Change scenario:

<figure id="plan-change">
![](img/plan-change.png)
<figcaption>Plan Change</figcaption>
</figure>


