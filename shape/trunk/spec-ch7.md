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

-   Create a project
-   Create a plan for a project
-   List projects
-   List plans for a project
-   List reports for a project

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
    UI and submit them to PROMCODE Server.

    -   project name : “projX”

    -   plan name : “planX”

    -   metric and unit of size of ScopeItem: “Person Month”

2.  PROMCODE Server creates PROMCODE Project resource and Plan resource,
    and returns the URLs to Acquirer through its Web UI.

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

1.  Acquirer creates an Excel file (<a href="#fig-data-xls"></a>) which contains all scope
    items for projX.

<figure id="fig-data-xls">
<img src="img/data-xls.png" width="80%"/>
<figcaption>`data.xls`</figcaption>
</figure>

2.  Acquirer creates another Excel file (<a href="#fig-mapping-xls"></a>) which defines
    mapping from Excel cells in data.xls file to PROMCODE resources and
    properties.

<figure id="fig-mapping-xls">
<img src="img/mapping-xls.png" width="80%"/>
<figcaption>`mapping.xls`</figcaption>
</figure>

3.  Acquirer sends the planX URL and two Excel files to Excel Adapter
through its Web UI. Excel Adapter parses the `data.xml` using mapping information defined in
`mapping.xls`, creates PROMCODE ScopeItem, WorkItem, Artifact, Target,
Measure resources, and posts the resources to PROMCODE server for
planX.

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

4.  Excel Adapter’s Web UI displays list of SopeItem resources.

Acquirer sends an e-mail to Supplier to notify URL of planX and ask
supplier to review it.

When Supplier receives the notification from Acquirer, Supplier reviews
the planX using Excel Client.

1.  Supplier sets planX URL to Excel Client.
1.  Excel Client submits HTTP GET request to the PROMCODE server and retrieves Scope Item resources for planX from PROMCODE server and display the Scope Item resources on Excel sheet.
1.  Supplier reviews the scope items on the Excel.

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
2. Excel Client submits HTTP GET request to the PROMCODE server and retrieves the planX resource.
3. Excel Client parses the planX resource and lists associated resources, such as ScopeItem, WorkItem and Artifact resources.

4. Excel Client then submits GET request to the PROMCODE server and retrieve the ScopeItem, WorkItem, Artifact, Target and Measure resources.

5. Excel Client parses the resources and converts them to human readable format to display the resources.

6. Supplier reviews the resources.

Next, Supplier updates and createsthe ScopeItem, WorkItem, Artifact, Measure and Mesasurement resources, based on the current status of the project.
1. Supplier updates the resources on Excel Client

Next, Supplier publishes the report reportX to the PROMCODE server.
1. Supplier click the button “publish report” on the Excel Client.
2. Excel Client submits HTTP POST request to the PROMCODE server and creates Measure and Measurement resources in planX.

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

3. Excel Client submits HTTP PUT request to the PROMCODE server and updates ScopeItem and WorkItem resources in planX.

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

4. Excel Client then submit HTTP POST request to the PROMCODE server to create a new Report resource reportX.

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

5. PROMCODE server returns the URL of ReportX.
6. Excel Client displays the URL of reportX so that Supplier can get the URL.

Now the Report resource reportX is created and it’s ready to review by Acquirer. Supplier notifies the URL of reportX to Acquirer.

1. Supplier sends an e-mail which contains the URL of reportX

Upon the notification, Acquirer starts review of the status of the project.

1. Acquirer gets the URL of reportX from the e-mail, then set it to the Excel Client.
2. Excel Client submits HTTP GET request to the PROMCODE server and retrieve the reportX resource.
3. Excel Client parses the reportX resources and lists associated resources, such as ScopeItem, WorkItem and Artifact resources.
4. Excel Client then submits HTTP GET request to the PROMCODE server and retrieve the ScopeItem, WorkItem and Artifact, Measure and Measurement resources.
5. Excel Client parses the resources and converts them to human readable format. Excel Client displays the resources.
6. Acquirer reviews the resources.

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

This scenario illustrates how OSLC PROMCODE 1.0 may be used in the process of issue management.

#### Scenario

First Acquirer evaluates the reportX and finds possible risks.
1. Acquirer sets the URL of reportX to Excel Client
2. Excel Client submits HTTP GET request to PROMCODE server to retrieve reportX and associated resources, such as ScopeItem, WorkItem, Artifact, Measurement and Measure.
3. Excel Client parses resources and displays on the sheet.
4. Acquirer then reviews the resources and finds possible risks. 

Next, Acquirer registers a RiskCollection resource that is a placeholder of risks.

1. Acquirer clicks the “Create a RiskCollection” button on PROMCODE server WebUI.
2. PROMCODE server WebUI submits HTTP POST request to PROMCODE server to create a RiskCollection resource riskCollectionX.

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

3. PROMCODE server returns the URL of riskCollectionX resource to PROMCODE server WebUI.
4. PROMCODE server WebUI displays the URL of riskCollectionX.

Acquirer notify the URL of riskCollectionX to Supplier, and ask to file possible risks.

1. Acquirer sends an e-mail which contains the URL of riskCollectionX

Supplier already identifies possible risks during project execution, then supplier registers a Risk for riskCollectionX.

1. Supplier sets the URL of riskCollectionX to PROMCODE server WebUI.
2. Supplier click the “File a Risk” button on PROMCODE server WebUI.
3. PROMCODE server WebUI submits HTTP POST request to PROMCODE server to create a Risk resource riskX.

Listing of Risk resource

~~~~~{.example}
<?xml version="1.0"?>
<oslc_promcode:Issue xmlns:rdf="http://www.w3.org/1999/02/22-rdf-syntax-ns#"
   xmlns:dcterms="http://purl.org/dc/terms/" xmlns:oslc_promcode="http://open-services.net/ns/promcode#"
   rdf:about="http://example.com/pm/risks/8000">
   <dcterms:identifier>8000</dcterms:identifier>
   <dcterms:title>Work load for Make Reservation UI may exceed estimation</dcterms:title>
   <oslc_promcode:raisedDate>2015-03-15</oslc_promcode:raisedDate>
   <oslc_promcode:identifiedFor>http://example.com/pm/scopeitem/1010</oslc_promcode:identifiedFor>
   <oslc_promcode:stateOfIssue resource=” http://example.com/project/status#open” />
</oslc_promcode:Issue>
~~~~~

4. PROMCODE server WebUI submits HTTP PUT request to PROMCODE server to update the riskCollectionX to have the riskX.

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

5. PROMCODE server returns the URL of riskX to PROMCODE server WebUI.
6. PROMCODE server WebUI displays the URL of riskX.

Now the riskX is ready to review by Acquirer. Supplier notify the URL of riskX to Acquirer.

1. Supplier sends an e-mail which contains the URL of riskX.

Acquirer reviews the riskX and creates a new issue.

1. Acquirer set the URL of issueX to get the resource to PROMCODDE server WebUL.
2. PRMCODE server WebUI submits HTTP GET request to PROMCODE server, and retrieves the issueX.
3. PROMCODE server returns issueX resource to PROMCODE server WebUI.
4. PROMCODE server WebUI displays the issueX.
5. Acquire reviews the issueX.
6. Go to Issue Management scenario to create a new issue if necessary.

Acquirer then closes the riskX.

1. Acquirer clicks the “Close” button on PROMCODE server WebUI, if the riskX is no longer needed.
2. PROMCODE server WebUI changes the statusOfRisk property of the riskX to “Closed”, and submits HTTP PUT request to PROMCODE server.

Listing of Risk resource

~~~~~{.example}
<?xml version="1.0"?>
<oslc_promcode:Issue xmlns:rdf="http://www.w3.org/1999/02/22-rdf-syntax-ns#"
   xmlns:dcterms="http://purl.org/dc/terms/" xmlns:oslc_promcode="http://open-services.net/ns/promcode#"
   rdf:about="http://example.com/pm/risks/8000">
   <dcterms:identifier>8000</dcterms:identifier>
   <dcterms:title>Work load for Make Reservation may exceed estimation</dcterms:title>
   <oslc_promcode:raisedDate>2015-03-31</oslc_promcode:raisedDate>
   <oslc_promcode:identifiedFor>http://example.com/pm/scopeitem/1010</oslc_promcode:identifiedFor>
   <oslc_promcode:stateOfIssue resource=” http://example.com/project/status#closed” />
</oslc_promcode:Issue>
~~~~~
3. PROMCODE server returns the closed riskX resource to PROMCODE server WebUI.
4. PROMCODE server WebUI displays the closed riskX.


