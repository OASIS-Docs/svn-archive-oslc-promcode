# Systems and Data Flow for Scenarios{.informative}

This chapter describes example data flows among tools and users for each
use case described in Chapter 7.

## Roles and Tools

In this chapter, we use the following tools to illustrate the
system flow sequences.

PROMCODE Server
: A tool which supports OSLC PROMCODE Interface Specification Version 1.0. It provides a Web user interface to access project management data in addition to REST services defined in OSLC PROMCODE Interface Specification Version 1.0. It supports the POST method to create PROMCODE resources.

PROMCODE Server Web UI
: Web user interface of PROMCODE Server. It provides user interfaces with the following operations:

-   Create Project and Plan
-   List Projects
-   List Plans for a project
-   List Reports for a project
-   Publish Report
-   Create Risk Collection
-   File Risk
-   Close Risk
-   Create Issue Collection
-   File Issue
-   Close Issue
-   Update Plan

PROMCODE Adapter
: A tool which accepts spreadsheet files as input from user through its web user interface. It then converts the data in the spreadsheet files and converts them into PROMCODE resources. PROMCODE resources are stored in PROMCODE Server through PROMCODE REST services.

PROMCODE Client for Spreadsheet
: A spreadsheet tool which has capabilities to retrieve and submit PROMCODE resources using PROMCODE services.


## Assumption (Precondition)

-   Initial ScopeItem, WorkItem, Artifact were already defined
    as a result of prior offline meetings among Acquirer and Suppliers.
-   Adopt [EMS](#bib-ems) metrics and units for the following sizes 

~~~~~{.example title="ScopeItemSize"}
<ems:metric rdf:resource="http://open-services.net/ns/ems/metric#Effort" />
<ems:unitOfMeasure rdf:resource="http://open-services.net/ns/ems/unit#PersonMonth" />
~~~~~

~~~~~{.example title="Measure for Source Code artifact"}
<ems:metric rdf:resource="http://open-services.net/ns/ems/metric#Sloc" />
<ems:unitOfMeasure rdf:resource="http://open-services.net/ns/ems/unit#Loc" />
~~~~~

~~~~~{.example title="Measure Test Case artifact"}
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
The corresponding use case  is described in [Project start](#project-start).

Project start is the first phase in the lifecycle of a project.

#### Scenario

The first step of starting a project is to create a Project resource and a
Plan resource in the PROMCODE Server through the PROMCODE Server Web UI.

1.  Acquirer inputs the following information in the PROMCDE Server Web
    UI and clicks the button "Create Project with Plan".

    -   project name : "projX"

    -   plan name : "planX"

    -   metric and unit of size of ScopeItem: "Function Point"

2.  PROMCODE Server Web UI submits an HTTP GET request to the PROMCODE Sever and retrieves the Project Container resource. ProjectContainer is already created by default in the beginning.

~~~~~{.example title="Request - retrieving a Project Container"}
GET /pm/ HTTP/1.1
Host: example.org
Accept: text/turtle
~~~~~

~~~~~{.example title="Response - retrieving a Project Container"}
HTTP/1.1 200 OK 
Content-Type: text/turtle; charset=UTF-8
Link: <http://www.w3.org/ns/ldp#BasicContainer>; rel="type", <http://www.w3.org/ns/ldp#Resource>; rel="type"
Allow: OPTIONS,HEAD,GET,POST,PUT,PATCH
Accept-Post: text/turtle, application/ld+json
Content-Length: 250
ETag: W/'123456789'
	
@prefix dcterms: <http://purl.org/dc/terms/>.
@prefix ldp: <http://www.w3.org/ns/ldp#>.
	
<http://example.org/pm/> a ldp:Container, ldp:BasicContainer .
~~~~~

3.  PROMCODE Server Web UI creates a content of Project resource for projX in RDF (e.g. Turtle format) from the information which is set at step1.

4.  PROMCODE Server Web UI submits an HTTP POST request that includes the content of the projX resource to the Project Container. plannedSize and description are optional properties so they don't need to be filled at this time.

~~~~~{.example title="Request - creating a Project resource"}
POST /pm/ HTTP/1.1
Host: example.org
Link: <http://www.w3.org/ns/ldp#Resource>; rel="type"
Content-Type: text/turtle

@prefix dcterms: <http://purl.org/dc/terms/> .
@prefix promcode: <http://open-services.net/ns/promcode#> .

<>
  a promcode:Project ;
  dcterms:identifier "100" ;
  dcterms:title "projX" ;
  promcode:metrixOfScopeItemSize <http://open-services.net/ns/ems/metric#Effort> ;
  promcode:unitOfScopeItemSize <http://open-services.net/ns/ems/unit#PersonMonth> .
~~~~~

5.  PROMCODE Server creates the projX resource and returns the URL to the PROMCODE Server Web UI.

~~~~~{.example title="Response - creating a Project resource"}
HTTP/1.1 201 Created
Location: http://example.com/pm/projects/100
Link: <http://www.w3.org/ns/ldp#Resource>; rel="type"
Content-Length: 0 
~~~~~


6.  PROMCODE Server Web UI submits an HTTP GET request to the PROMCODE Server and retrieves the projX resource, and
    extracts the ManagedItem Container.
    
~~~~~{.example title="Request - container retrieval after resource created"}
GET /pm/projects/100 HTTP/1.1
Host: example.org
Accept: text/turtle
~~~~~

~~~~~{.example title="Response - container retrieval after resource created"}
HTTP/1.1 200 OK 
Content-Type: text/turtle; charset=UTF-8
Link: <http://www.w3.org/ns/ldp#Resource>; rel="type"
Allow: OPTIONS,HEAD,GET,PUT,PATCH,DELETE
Accept-Post: text/turtle, application/ld+json
Content-Length: 250
ETag: W/'123456789'

@prefix dcterms: <http://purl.org/dc/terms/> .
@prefix promcode: <http://open-services.net/ns/promcode#> .

<http://example.com/pm/projects/100>
  a promcode:Project ;
  dcterms:identifier "100" ;
  dcterms:title "projX" ;
  promcode:metrixOfScopeItemSize <http://open-services.net/ns/ems/metric#Effort> ;
  promcode:unitOfScopeItemSize <http://open-services.net/ns/ems/unit#PersonMonth> ;
  promcode:planContainer <http://example.com/pm/projects/100/planContainer> ;
  promcode:reportContainer <http://example.com/pm/projects/100/reportContainer> ;
  promcode:scopeItemContainer <http://example.com/pm/projects/100/scopeItemContainer> ;
  promcode:workItemContainer <http://example.com/pm/projects/100/workItemContainer> ;
  promcode:artifactContainer <http://example.com/pm/projects/100/artifactContainer> ;
  promcode:riskContainer <http://example.com/pm/projects/100/riskContainer> ;
  promcode:issueContainer <http://example.com/pm/projects/100/issueContainer> ;
  promcode:riskCollectionContainer <http://example.com/pm/projects/100/riskCollectionContainer> ;
  promcode:issueCollectionContainer <http://example.com/pm/projects/100/issueCollectionContainer> .

~~~~~

7.  PROMCODE Server Web UI creates a content of Plan resource for planX in RDF from the information which is set at step1.

8.  PROMCODE Server Web UI submits an HTTP POST request that includes the content of the planX resource
    to the Plan Container.

~~~~~{.example title="Request - creating a Plan resource"}
POST /pm/projects/100/planContainer HTTP/1.1
Host: example.org
Link: <http://www.w3.org/ns/ldp#Resource>; rel="type"
Content-Type: text/turtle

@prefix dcterms: <http://purl.org/dc/terms/> .
@prefix promcode: <http://open-services.net/ns/promcode#> .

<>
  a promcode:Plan ;
  dcterms:title "planX" ;
  promcode:belongsTo <http://example.com/pm/projects/100> .
~~~~~

9.  PROMCODE Server creates the planX resource,
    and returns the URL to Acquirer through its Web UI.

~~~~~{.example title="Response - creating a Plan resource"}
HTTP/1.1 201 Created
Location: http://example.com/pm/plans/200
Link: <http://www.w3.org/ns/ldp#Resource>; rel="type"
Content-Length: 0 
~~~~~

The next step is to fill scope items for the plan.

10.  Acquirer creates <a href="#fig-data-xls">a spreadsheet file</a> which contains all scope
    items for projX.

<figure id="fig-data-xls">
<img src="img/data-xls.png" style="width:auto"/>
<figcaption>`data.xls`</figcaption>
</figure>

11.  Acquirer sends the planX URL and the  `data.xls` to PROMCODE Adapter
through its Web UI. 

12.  PROMCODE Adapter submits an HTTP GET request to the PROMCODE Server and retrieves the planX resource and 
    the associated projX resource. PROMCODE Adapter then extracts the ManagedItem Container URL.

~~~~~{.example title="Request - retrieving the planX"}
GET /pm/plans/200 HTTP/1.1
Host: example.org
Accept: text/turtle
~~~~~

~~~~~{.example title="Response - retrieving the planX"}
HTTP/1.1 200 OK 
Content-Type: text/turtle; charset=UTF-8
Link: <http://www.w3.org/ns/ldp#Resource>; rel="type"
Allow: OPTIONS,HEAD,GET,PUT,PATCH,DELETE
Accept-Post: text/turtle, application/ld+json
Content-Length: 250
ETag: W/'123456789'

@prefix dcterms: <http://purl.org/dc/terms/> .
@prefix promcode: <http://open-services.net/ns/promcode#> .

<http://example.com/pm/plans/200>
  a promcode:Plan ;
  dcterms:identifier "200" ;
  dcterms:title "planX" ;
  promcode:belongsTo <http://example.com/pm/projects/100> .
~~~~~

~~~~~{.example title="Request - retrieving the projX"}
GET /pm/projects/100 HTTP/1.1
Host: example.org
Accept: text/turtle
~~~~~

~~~~~{.example title="Response - retrieving the projX"}
HTTP/1.1 200 OK 
Content-Type: text/turtle; charset=UTF-8
Link: <http://www.w3.org/ns/ldp#Resource>; rel="type"
Allow: OPTIONS,HEAD,GET,PUT,PATCH,DELETE
Accept-Post: text/turtle, application/ld+json
Content-Length: 250
ETag: W/'123456789'

@prefix dcterms: <http://purl.org/dc/terms/> .
@prefix promcode: <http://open-services.net/ns/promcode#> .

<http://example.com/pm/projects/100>
  a promcode:Project ;
  dcterms:identifier "100" ;
  dcterms:title "projX" ;
  promcode:metrixOfScopeItemSize <http://open-services.net/ns/ems/metric#Effort> ;
  promcode:unitOfScopeItemSize <http://open-services.net/ns/ems/unit#PersonMonth> ;
  promcode:planContainer <http://example.com/pm/projects/100/planContainer> ;
  promcode:reportContainer <http://example.com/pm/projects/100/reportContainer> ;
  promcode:scopeItemContainer <http://example.com/pm/projects/100/scopeItemContainer> ;
  promcode:workItemContainer <http://example.com/pm/projects/100/workItemContainer> ;
  promcode:artifactContainer <http://example.com/pm/projects/100/artifactContainer> ;
  promcode:riskContainer <http://example.com/pm/projects/100/riskContainer> ;
  promcode:issueContainer <http://example.com/pm/projects/100/issueContainer> ;
  promcode:riskCollectionContainer <http://example.com/pm/projects/100/riskCollectionContainer> ;
  promcode:issueCollectionContainer <http://example.com/pm/projects/100/issueCollectionContainer> .

~~~~~

13.  PROMCODE Adapter parses the `data.xls` and converts the contents to ScopeItem, WorkItem, Artifact resources in RDF.
     PROMCODE Adapter also creates a content of the Measure resource as a sub-resource of the Artifact in RDF.


14.  PROMCODE Adapter submits a set of HTTP POST requests to the ManagedItem Container to create ScopeItem, WorkItem, Artifact resources. 
     PROMCODE Server creates new ScopeItem, WorkItem, Artifact resources, and returns the URLs to PROMCODE Adapter.
    

~~~~~{.example title="Request - creating a ScopeItem resource"}
POST /pm/projects/100/scopeItemContainer HTTP/1.1
Host: example.org
Link: <http://www.w3.org/ns/ldp#Resource>; rel="type"
Content-Type: text/turtle

@prefix dcterms: <http://purl.org/dc/terms/> .
@prefix promcode: <http://open-services.net/ns/promcode#> .

<>
  a promcode:ScopeItem ;
  dcterms:title "Make Reservation UI" ;
  promcode:plannedSize "20" .
~~~~~

~~~~~{.example title="Response - creating a ScopeItem resource"}
HTTP/1.1 201 Created
Location: http://example.com/pm/scopeitems/1010
Link: <http://www.w3.org/ns/ldp#Resource>; rel="type"
Content-Length: 0 
~~~~~

~~~~~{.example title="Request - creating an Artifact resource and Measure resources for the Artifact"}
POST /pm/projects/100/artifactContainer HTTP/1.1
Host: example.org
Link: <http://www.w3.org/ns/ldp#Resource>; rel="type"
Content-Type: text/turtle

@prefix dcterms: <http://purl.org/dc/terms/> .
@prefix promcode: <http://open-services.net/ns/promcode#> .

<>
  a promcode:Artifact ;
  dcterms:title "Make Reservation UI Source Code" ;
  promcode:producedFor <http://example.com/pm/scopeitem/1010> .
  promcode:targets <#measure_1>, <#measure_2> .
  
<#measure_1>
  a promcode:Measure ;
  dcterms:title "Code size (kloc)" ;
  promcode:value "10" ;
  promcode:metricOfMeasure <http://open-services.net/ns/ems/metric#Sloc> ;
  promcode:unitOfMeasure <http://open-services.net/ns/ems/unit#Loc> .

<#measure_2>
  a promcode:Measure ;
  dcterms:title "Number of defects" ;
  promcode:value "10" ;
  promcode:metricOfMeasure <http://open-services.net/ns/ems/metric#Defects> ;
  promcode:unitOfMeasure <http://open-services.net/ns/ems/unit#Defect> .
  
~~~~~

~~~~~{.example title="Response - creating an Artifact resource and Measure resources for the Artifact"}
HTTP/1.1 201 Created
Location: http://example.com/pm/artifacts/2010
Link: <http://www.w3.org/ns/ldp#Resource>; rel="type"
Content-Length: 0 
~~~~~

    
~~~~~{.example title="Request - creating a WorkItem resource"}
POST /pm/projects/100/workItemContainer HTTP/1.1
Host: example.org
Link: <http://www.w3.org/ns/ldp#Resource>; rel="type"
Content-Type: text/turtle

@prefix dcterms: <http://purl.org/dc/terms/> .
@prefix promcode: <http://open-services.net/ns/promcode#> .

<>
  a promcode:WorkItem ;
  dcterms:identifier "3010" ;
  dcterms:title "Implement Make Reservation UI" ;
  promcode:plannedStartDate "2015-01-05T09:00:00Z" ;
  promcode:plannedEndDate "2015-03-31T18:00:00Z" ;
  promcode:requiredBy <http://example.com/pm/artifacts/2010> .
~~~~~

~~~~~{.example title="Response - creating a WorkItem resource"}
HTTP/1.1 201 Created
Location: http://example.com/pm/workitems/3010
Link: <http://www.w3.org/ns/ldp#Resource>; rel="type"
Content-Length: 0 
~~~~~

    
15.  PROMCODE Adapter adds ScopeItem, Artifact, and WorkItem resources as collects property of the Plan resource 
so that supplier can retrieve all related information for the planX.   

16. PROMCODE Adapter submits an HTTP PUT request to update the planX.

~~~~~{.example title="Request - updating the planX"}
PUT /pm/plans/200 HTTP/1.1
Host: example.org
Link: <http://www.w3.org/ns/ldp#Resource>; rel="type"
Content-Type: text/turtle

@prefix dcterms: <http://purl.org/dc/terms/> .
@prefix promcode: <http://open-services.net/ns/promcode#> .

<http://example.com/pm/plans/200>
  a promcode:Plan ;
  dcterms:identifier "200" ;
  dcterms:title "planX" ;
  promcode:belongsTo <http://example.com/pm/projects/100> ;
  promcode:collects <http://example.com/pm/scopeitems/1010>, <http://example.com/pm/scopeitems/1011>, 
  				<http://example.com/pm/artifacts/2010>, <http://example.com/pm/artifacts/2011>,
  				<http://example.com/pm/workitems/3010>, <http://example.com/pm/scopeitems/3011> .
~~~~~

~~~~~{.example title="Response - updating the planX"}
HTTP/1.1 204 No Content 
Link: <http://www.w3.org/ns/ldp#Resource>; rel="type" 
~~~~~

17.  PROMCODE Adapter’s Web UI displays list of SopeItem resources.

Acquirer sends an e-mail to Supplier to notify URL of planX and ask
the supplier to review it.

When Supplier receives the notification from Acquirer, Supplier reviews
the planX using PROMCODE Client for Spreadsheet.

18.  Supplier sets the planX URL to PROMCODE Client for Spreadsheet.

19.  PROMCODE Client for Spreadsheet submits an HTTP GET request to the PROMCODE Server and retrieves planX resource.

~~~~~{.example title="Request - retrieving the planX"}
GET /pm/plans/200 HTTP/1.1
Host: example.org
Accept: text/turtle
~~~~~

~~~~~{.example title="Response - retrieving the planX"}
HTTP/1.1 200 OK 
Content-Type: text/turtle; charset=UTF-8
Link: <http://www.w3.org/ns/ldp#Resource>; rel="type"
Allow: OPTIONS,HEAD,GET,PUT,PATCH,DELETE
Accept-Post: text/turtle, application/ld+json
Content-Length: 250
ETag: W/'123456789'

@prefix dcterms: <http://purl.org/dc/terms/> .
@prefix promcode: <http://open-services.net/ns/promcode#> .

<http://example.com/pm/plans/200>
  a promcode:Plan ;
  dcterms:identifier "200" ;
  dcterms:title "planX" ;
  promcode:belongsTo <http://example.com/pm/projects/100> ;
  promcode:collects <http://example.com/pm/scopeitems/1010>, <http://example.com/pm/scopeitems/1011>,
  				<http://example.com/pm/artifacts/2010>, <http://example.com/pm/artifacts/2011>,
  				<http://example.com/pm/workitems/3010>, <http://example.com/pm/scopeitems/3011> .
~~~~~

20.  PROMCODE Client for Spreadsheet submits an HTTP GET request to the PROMCODE Server and retrieves Scope Item resources for planX and display the Scope Item resources on the spreadsheet.

~~~~~{.example title="Request - retrieving a ScopeItem"}
GET /pm/scopeitems/1010 HTTP/1.1
Host: example.org
Accept: text/turtle
~~~~~

~~~~~{.example title="Response - retrieving a ScopeItem"}
HTTP/1.1 200 OK 
Content-Type: text/turtle; charset=UTF-8
Link: <http://www.w3.org/ns/ldp#Resource>; rel="type"
Allow: OPTIONS,HEAD,GET,PUT,PATCH,DELETE
Accept-Post: text/turtle, application/ld+json
Content-Length: 250
ETag: W/'123456789'

@prefix dcterms: <http://purl.org/dc/terms/> .
@prefix promcode: <http://open-services.net/ns/promcode#> .

<http://example.com/pm/scopeitems/1010>
  a promcode:ScopeItem ;
  dcterms:title "Make Reservation UI" ;
  promcode:plannedSize "20" .
~~~~~

21.  Supplier reviews the scope items on the spreadsheet.

#### Summary Sequence Diagram

The following sequence diagram summarizes Project Start scenario:

<figure id="project-start-with-promcode">
<img src="img/project-start-with-promcode.png" style="width:auto"/>
<figcaption>Project start with PROMCODE with a spreadsheet file</figcaption>
</figure>


### Status reporting

This scenario illustrates how OSLC PROMCODE 1.0 can be used in the
process of status reporting.
The corresponding use case  is described in [Status reporting](#status-reporting).

Status reporting is a middle phase during project execution.

#### Scenario

First, Acquirer gets the plan planX and ScopeItem, WorkItem and Artifact resources that are associated with planX.

1. Acquirer inputs the planX URL to the PROMCODE Client for Spreadsheet.

2. PROMCODE Client for Spreadsheet submits an HTTP GET request to the PROMCODE Server and retrieves the planX resource and associated projX resouce.

3. PROMCODE Client for Spreadsheet parses the planX resource and gets URLs of associated resources, such as ScopeItem, WorkItem and Artifact resources.

4. PROMCODE Client for Spreadsheet then submits an GET request to the PROMCODE Server and retrieves the ScopeItem, WorkItem, Artifact and Measurement resources.

5. PROMCODE Client for Spreadsheet parses the resources and converts them to human readable format to display the resources.

Next, Acquirer selects resources which should be in a Report, and put them into the Report resource.

6. Acquirer selects resources in the PROMCODE Client for Spreadsheet.

7. Acquirer clicks the button "Create Report" on the PROMCODE Client for Spreadsheet.

8. PROMCODE Client for Spreadsheet creates a content of the Report resource for reportX in RDF.

9. PROMCODE Client for Spreadsheet extracts Report Container URL from the projX resource, and submits an HTTP POST request that
    includes the content of the Report resource to the Report Container.

~~~~~{.example title="Request - creating a Report resource"}
POST /pm/projects/100/reportContainer HTTP/1.1
Host: example.org
Link: <http://www.w3.org/ns/ldp#Resource>; rel="type"
Content-Type: text/turtle

@prefix dcterms: <http://purl.org/dc/terms/> .
@prefix promcode: <http://open-services.net/ns/promcode#> .

<>
  a promcode:Report ;
  dcterms:title "reportX" ;
  dcterms:date "2015-03-15T18:00:00Z" ;
  promcode:belongsTo <http://example.com/pm/projects/100> ;
  promcode:collects <http://example.com/pm/scopeitems/1010>, <http://example.com/pm/scopeitems/1011>,
  				<http://example.com/pm/artifacts/2010>, <http://example.com/pm/artifacts/2011>,
  				<http://example.com/pm/workitems/3010>, <http://example.com/pm/scopeitems/3011> .
  
~~~~~

10. PROMCODE Server returns the URL of reportX.

~~~~~{.example title="Response - creating a Report resource"}
HTTP/1.1 201 Created
Location: http://example.com/pm/reports/300
Link: <http://www.w3.org/ns/ldp#Resource>; rel="type"
Content-Length: 0 
~~~~~

11. PROMCODE Client for Spreadsheet displays the URL of reportX so that Acquirer can get the URL.

12. Now the Report resource reportX is created and it’s ready to be updated by the supplier. Acquirer notifies the URL of reportX to Supplier.

Next, Supplier updates the ScopeItem, WorkItem, Artifact, and creates Measurement and Measure resources, based on the current status of the project.

13. Acquirer enters the reportX URL to PROMCODE Client for Spreadsheet.

14. PROMCODE Client for Spreadsheet submits an HTTP GET request to the PROMCODE Server and retrieves the reportX resource and associated projX resource.

15. PROMCODE Client for Spreadsheet parses the reportX resource and lists associated resources, such as ScopeItem, WorkItem and Artifact resources.

16. PROMCODE Client for Spreadsheet then submits an HTTP GET request to the PROMCODE Server and retrieves the ScopeItem, WorkItem, Artifact and Measurement resources.

17. PROMCODE Client for Spreadsheet parses the resources and converts them to human readable format to display the resources.

18. Supplier updates the resources on the PROMCODE Client for Spreadsheet

Next, Supplier publishes the updated resources to the PROMCODE Server.

19. Supplier click the button "Publish Report" on the PROMCODE Client for Spreadsheet.

20. PROMCODE Client for Spreadsheet creates a content of Measurement resource in RDF, based on the updates by Supplier.
   PROMCODE Client for Spreadsheet also creates a content of Measure resource as inline resource of the Measurement in RDF.

21. PROMCODE Client for Spreadsheet extracts Measurement Container for each Artifact resource, and submits
   HTTP POST request that includes the content of Measurement resource to the Measurement Container.

~~~~~{.example title="Listing of an Artifact"}
@prefix dcterms: <http://purl.org/dc/terms/> .
@prefix promcode: <http://open-services.net/ns/promcode#> .

<http://example.com/pm/artifacts/2010>
  a promcode:Artifact ;
  dcterms:title "Make Reservation UI Source Code" ;
  promcode:measurementContainer <http://example.com/pm/artifacts/2010/measurementContainer> ;
  promcode:producedFor <http://example.com/pm/scopeitem/1010> .
  promcode:targets <#measure_1>, <#measure_2> .
  
<#measure_1>
  a promcode:Measure ;
  dcterms:title "Code size (kloc)" ;
  promcode:value "10" ;
  promcode:metricOfMeasure <http://open-services.net/ns/ems/metric#Sloc> ;
  promcode:unitOfMeasure <http://open-services.net/ns/ems/unit#Loc> .

<#measure_2>
  a promcode:Measure ;
  dcterms:title "Number of defects" ;
  promcode:value "10" ;
  promcode:metricOfMeasure <http://open-services.net/ns/ems/metric#Defects> ;
  promcode:unitOfMeasure <http://open-services.net/ns/ems/unit#Defect> .

~~~~~

~~~~~{.example title="Request - creating a Measurement resource with Measure resources for an Artifact"}
POST /pm/artifacts/2010/measurementContainer HTTP/1.1
Host: example.org
Link: <http://www.w3.org/ns/ldp#Resource>; rel="type"
Content-Type: text/turtle

@prefix dcterms: <http://purl.org/dc/terms/> .
@prefix promcode: <http://open-services.net/ns/promcode#> .

<>
  a promcode:Measurement ;
  dcterms:date "2015-03-15T18:00:00Z" ;
  promcode:measures <http://example.com/pm/artifacts/2010> ;
  promcode:observes <#measure_1> .
  
<#measure_1>
  a promcode:Measure ;
  dcterms:title "Code size (kloc)" ;
  promcode:value "15" ;
  promcode:metricOfMeasure <http://open-services.net/ns/ems/metric#Sloc> ;
  promcode:unitOfMeasure <http://open-services.net/ns/ems/unit#Loc> .

~~~~~

~~~~~{.example title="Response - creating a Measurement resource with Measure resources for an Artifact"}
HTTP/1.1 201 Created
Location: http://example.com/pm/measurements/5010
Link: <http://www.w3.org/ns/ldp#Resource>; rel="type"
Content-Length: 0 
~~~~~

22. PROMCODE Client for Spreadsheet submits an HTTP PUT request to the PROMCODE Server and updates ScopeItem and WorkItem resources in reportX.

Listing of resources

~~~~~{.example title="ScopeItem resource"}
@prefix dcterms: <http://purl.org/dc/terms/> .
@prefix promcode: <http://open-services.net/ns/promcode#> .

<http://example.com/pm/scopeitems/1010>
  a promcode:ScopeItem ;
  dcterms:identifier "1010" ;
  dcterms:title "Reservation System" ;
  promcode:plannedSize "20" ;
  promcode:actualSize "25" .
~~~~~

~~~~~{.example title="WorkItem resource"}
@prefix dcterms: <http://purl.org/dc/terms/> .
@prefix promcode: <http://open-services.net/ns/promcode#> .

<http://example.com/pm/workitems/3010>
  a promcode:WorkItem ;
  dcterms:identifier "3010" ;
  dcterms:title "Implement Reservation System" ;
  promcode:plannedStartDate "2015-01-05T09:00:00Z" ;
  promcode:actualStartDate "2015-01-05T09:00:00Z" ;
  promcode:plannedEndDate "2015-03-31T18:00:00Z" ;
  promcode:requiredBy <http://example.com/pm/artifacts/2010> .
~~~~~


23. Supplier sends an e-mail which contains the URL of reportX

Upon the notification, Acquirer starts review of the status of the project.

24. Acquirer gets the URL of reportX from the e-mail, then set it to the PROMCODE Client for Spreadsheet.

25. PROMCODE Client for Spreadsheet submits an HTTP GET request to the PROMCODE Server and retrieve the reportX resource.

26. PROMCODE Client for Spreadsheet parses the reportX resources and lists associated resources, such as ScopeItem, WorkItem and Artifact resources.

27. PROMCODE Client for Spreadsheet then submits an HTTP GET request to the PROMCODE Server and retrieve the ScopeItem, WorkItem and Artifact, and Measurement resources.

28. PROMCODE Client for Spreadsheet parses the resources and converts them to human readable format. PROMCODE Client for Spreadsheet displays the resources.

29. Acquirer reviews the resources.

#### Summary Sequence Diagram

The following sequence diagram summarizes Status reporting scenario:

<figure id="status-reporting">
<img src="img/status-reporting.png" style="width:auto"/>
<figcaption>Status Reporting</figcaption>
</figure>

###  Review and actions for schedule problems

The corresponding use case is described in [Review and actions for schedule problems](#review-and-actions-for-schedule-problems).
This use case doesn't have any interaction with systems. The scenario continues to the Risk Management scenario.


### Review and actions for quality problems

The corresponding use case is described in [Review and actions for quality problems](#review-and-actions-for-quality-problems)
This use case doesn't have any interaction with systems. The scenario continues to the Risk Management scenario.

### Risk Management

This scenario illustrates how OSLC PROMCODE 1.0 can be used in the process of risk management.
The corresponding use case is described in [Risk management](#risk-management)

#### Scenario

First Acquirer evaluates the reportX and finds possible risks.

1. Acquirer sets the URL of reportX to PROMCODE Client for Spreadsheet

2. PROMCODE Client for Spreadsheet submits an HTTP GET request to the PROMCODE Server to retrieve reportX resource and associated projX resource.

3. PROMCODE Client for Spreadsheet parses the reportX resource and list associated resources, such as ScopeItem, WorkItem, Artifact, Measurement and Measure.

4. PROMCODE Client for Spreadsheet displays the resources on the sheet.

5. Acquirer then reviews the resources and finds possible risks. 

Next, Acquirer registers a RiskCollection resource that is a placeholder of risks.

6. Acquirer clicks the "Create RiskCollection" button on the PROMCODE Server Web UI.

7. PROMCODE Server Web UI extracts RiskCollection Container from the projX resource.

8. PROMCODE Server Web UI creates a content of the RiskCollection resource for riskCollectionX in RDF, and submits an HTTP POST request 
   that includes the content of the RiskCollection resource to the RiskCollection Container.

~~~~~{.example title="Request - creating a RiskCollection resource"}
POST /pm/projects/100/riskCollectionContainer HTTP/1.1
Host: example.org
Link: <http://www.w3.org/ns/ldp#Resource>; rel="type"
Content-Type: text/turtle

@prefix dcterms: <http://purl.org/dc/terms/> .
@prefix promcode: <http://open-services.net/ns/promcode#> .

<>
  a promcode:RiskCollection ;
  dcterms:title "riskCollectionX" ;
  promcode:belongsTo <http://example.com/pm/projects/100> .
~~~~~

9. PROMCODE Server returns the URL of riskCollectionX resource to the PROMCODE Server Web UI.

~~~~~{.example title="Response - creating a RiskCollection resource"}
HTTP/1.1 201 Created
Location:http://example.com/pm/riskcollections/800
Link: <http://www.w3.org/ns/ldp#Resource>; rel="type"
Content-Length: 0 
~~~~~

10. PROMCODE Server Web UI displays the URL of riskCollectionX.

Acquirer notifies the URL of riskCollectionX to Supplier, and ask to register possible risks.

11. Acquirer sends an e-mail which contains the URL of riskCollectionX

Supplier identifies possible risks during project execution, then supplier registers a Risk for riskCollectionX.

12. Supplier sets the URL of riskCollectionX to the PROMCODE Server Web UI.

13. Supplier click the "File Risk" button on the PROMCODE Server Web UI.

14. PROMCODE Server Web UI creates a content of Risk resource for riskX in RDF.

15. PROMCODE Server Web UI extracts ManagedItem Container from projX resource, and submits an HTTP POST request 
    that includes riskX resource to the ManagedItem Container.

~~~~~{.example title="Request - creating a Risk resource"}
POST /pm/projects/100/riskContainer HTTP/1.1
Host: example.org
Link: <http://www.w3.org/ns/ldp#Resource>; rel="type"
Content-Type: text/turtle

@prefix dcterms: <http://purl.org/dc/terms/> .
@prefix promcode: <http://open-services.net/ns/promcode#> .

<>
  a promcode:Risk ;
  dcterms:title "Work load for Make Reservation UI may exceed estimation" ;
  promcode:raisedDate "2015-03-15T20:00:00Z" ;
  promcode:identifiedFor <http://example.com/pm/scopeitem/1010> ;
  promcode:stateOfRisk <http://example.com/project/status#open> .
~~~~~

16. PROMCODE Server returns the URL of riskX to the PROMCODE Server Web UI.

~~~~~{.example title="Response - creating a Risk resource"}
HTTP/1.1 201 Created
Location:http://example.com/pm/risks/8000
Link: <http://www.w3.org/ns/ldp#Resource>; rel="type"
Content-Length: 0 
~~~~~

17. PROMCODE Server Web UI submits an HTTP PUT request to the PROMCODE Server to update the riskCollectionX to have the riskX.

~~~~~{.example title="Request - updating a RiskCollection resource"}
PUT http://example.com/pm/riskcollections/800 HTTP/1.1
Host: example.org
Link: <http://www.w3.org/ns/ldp#Resource>; rel="type"
Content-Type: text/turtle

@prefix dcterms: <http://purl.org/dc/terms/> .
@prefix promcode: <http://open-services.net/ns/promcode#> .

<http://example.com/pm/riskcollections/800>
  a promcode:RiskCollection ;
  dcterms:identifier "800" ;
  dcterms:title "riskCollectionX" ;
  promcode:belongsTo <http://example.com/pm/projects/100> ;
  promcode:collects <http://example.com/pm/risks/8000> .
~~~~~

~~~~~{.example title="Response - updating a RiskCollection resource"}
HTTP/1.1 204 No Content 
Link: <http://www.w3.org/ns/ldp#Resource>; rel="type" 
~~~~~

18. PROMCODE Server Web UI displays the URL of riskX.

19. Supplier notifies Acquirer that riskCollectionX is updated.

Acquirer reviews risks in the riskCollectionX and creates a new issue for the riskX.

20. Acquirer set the URL of riskCollectionX to get the resource to the PROMCODDE Server Web UI.

21. PROMCODE Server Web UI submits an HTTP GET request to the PROMCODE Server, and retrieves the riskCollectionX.

22. PROMCODE Server returns riskCollectionX resource to the PROMCODE Server Web UI.

23. PROMCODE Server Web UI displays the riskCollectionX.

24. Acquirer selects riskX on the PROMCODDE Server Web UI.

25. PROMCODE Server Web UI submits an HTTP GET request to the PROMCODE Server, and retrieves the riskX.

26. PROMCODE Server returns riskX resource to the PROMCODE Server Web UI.

27. PROMCODE Server Web UI displays the riskX.

28. Acquire reviews the riskX.

29. Go to Issue Management scenario to create a new issue if necessary.

Acquirer then closes the riskX.

30. Acquirer clicks the "Close Risk" button on the PROMCODE Server Web UI, if the riskX is no longer needed.

31. PROMCODE Server Web UI submits an HTTP PUT request to the PROMCODE Server to change the statusOfRisk property of the riskX.

~~~~~{.example title="Listing of Risk resource"}
@prefix dcterms: <http://purl.org/dc/terms/> .
@prefix promcode: <http://open-services.net/ns/promcode#> .

<http://example.com/pm/risks/8000>
  a promcode:Risk ;
  dcterms:identifier "8000" ;
  dcterms:title "Work load for Make Reservation may exceed estimation" ;
  promcode:raisedDate "2015-03-15T20:00:00Z" ;
  promcode:identifiedFor <http://example.com/pm/scopeitem/1010> ;
  promcode:stateOfRisk <http://example.com/project/status#closed> .
~~~~~

28. PROMCODE Server returns the closed riskX resource to the PROMCODE Server Web UI.

29. PROMCODE Server Web UI displays the closed riskX.

#### Summary Sequence Diagram

The following sequence diagram summarizes Risk Management scenario:

<figure id="risk-management">
<img src="img/risk-management.png" style="width:auto"/>
<figcaption>Risk Management</figcaption>
</figure>

### Issue Management

This scenario illustrates how OSLC PROMCODE 1.0 may be used in the process of issue management.
The corresponding use case is described in [Issue management](#issue-management)

### Scenario

First, Acquirer registers an IssueCollection resource that is a placeholder of issues.

1.  Acquirer clicks the "Create IssueCollection" button on the PROMCODE Server Web UI.

2.  PROMCODE Server Web UI creates a content of IssueCollection resource for issueCollectionX in RDF.

3.  PROMCODE Server Web UI extracts IssueCollection Container from the projX resource, and 
    submits an HTTP POST request that includes issueCollectionX resource to the IssueCollection Container.

~~~~~{.example title="Request - creating an IssueCollection resource"}
POST /pm/projects/100/issueCollectionContainer HTTP/1.1
Host: example.org
Link: <http://www.w3.org/ns/ldp#Resource>; rel="type"
Content-Type: text/turtle

@prefix dcterms: <http://purl.org/dc/terms/> .
@prefix promcode: <http://open-services.net/ns/promcode#> .

<>
  a promcode:IssueCollection ;
  dcterms:title "issueCollectionX" ;
  promcode:belongsTo <http://example.com/pm/projects/100> .
~~~~~

4.  PROMCODE Server returns the URL of issueCollectionX resource to the PROMCODE Server Web UI.

~~~~~{.example title="Response - creating an IssueCollection resource"}
HTTP/1.1 201 Created
Location:http://example.com/pm/issuecollections/710
Link: <http://www.w3.org/ns/ldp#Resource>; rel="type"
Content-Length: 0 
~~~~~

5.  PROMCODE Server Web UI displays the URL of issueCollectionX.

Acquirer notifies the URL of issueCollectionX to Supplier.

6.  Acquirer sends an e-mail which contains the URL of issueCollectionX

Supplier already identifies possible issues during the project execution, then registers an Issue for issueCollectionX.

7.  Supplier sets the URL of issueCollectionX to the PROMCODE Server Web UI.

8.  Supplier clicks the "File Issue" button on the PROMCODE Server Web UI.

9.  PROMCODE Server Web UI creates a content of Issue resource for issueX in RDF.

10.  PROMCODE Server Web UI extracts ManagedItem Container from the projX resource, and submits an HTTP POST request 
    that includes the issueX resource to the ManagedItem Container.

~~~~~{.example title="Request - creating an Issue resource"}
POST /pm/projects/100/issueContainer HTTP/1.1
Host: example.org
Link: <http://www.w3.org/ns/ldp#Resource>; rel="type"
Content-Type: text/turtle

@prefix dcterms: <http://purl.org/dc/terms/> .
@prefix promcode: <http://open-services.net/ns/promcode#> .

<>
  a promcode:Issue ;
  dcterms:title "Estimation for Make Reservation UI needs to be updated" ;
  promcode:raisedDate "2015-03-16T17:00:00Z" ;
  promcode:raisedFor <http://example.com/pm/scopeitem/1010> ;
  promcode:stateOfIssue <http://example.com/project/status#open> .
~~~~~

11.  PROMCODE Server returns the URL of issueX to the PROMCODE Server Web UI.

~~~~~{.example title="Response - creating an Issue resource"}
HTTP/1.1 201 Created
Location:http://example.com/pm/issues/7010
Link: <http://www.w3.org/ns/ldp#Resource>; rel="type"
Content-Length: 0 
~~~~~

12.  PROMCODE Server Web UI submits an HTTP PUT request to the PROMCODE Server to update the issueCollectionX to have the issueX.

~~~~~{.example title="Request - updating an IssueCollection resource"}
PUT http://example.com/pm/issuecollections/710 HTTP/1.1
Host: example.org
Link: <http://www.w3.org/ns/ldp#Resource>; rel="type"
Content-Type: text/turtle

@prefix dcterms: <http://purl.org/dc/terms/> .
@prefix promcode: <http://open-services.net/ns/promcode#> .

<http://example.com/pm/issuecollections/710>
  a promcode:IssueCollection ;
  dcterms:identifier "710" ;
  dcterms:title "issueCollectionX" ;
  promcode:belongsTo <http://example.com/pm/projects/100> ;
  promcode:collects <http://example.com/pm/issues/7010> .
~~~~~

~~~~~{.example title="Response - updating an IssueCollection resource"}
HTTP/1.1 204 No Content 
Link: <http://www.w3.org/ns/ldp#Resource>; rel="type" 
~~~~~

13.  PROMCODE Server Web UI displays the URL of issueX.

14.  Supplier notifies Acquirer that issueCollectionX is updated.

Acquirer reviews issues in the issueCollectionX and change plan.

15.  Acquirer sets the URL of issueCollectionX to get the resource to the PROMCODDE Server Web UI.

16.  PROMCODE Server Web UI submits an HTTP GET request to the PROMCODE Server, and retrieves the issueCollectionX.

17.  PROMCODE Server returns issueCollectionX resource to the PROMCODE Server Web UI.

18.  PROMCODE Server Web UI displays the issueCollectionX.

19.  Acquirer selects issueX on the PROMCODDE Server Web UI.

20.  PROMCODE Server Web UI submits an HTTP GET request to the PROMCODE Server, and retrieves the issueX.

21.  PROMCODE Server returns issueX resource to the PROMCODE Server Web UI.

22.  PROMCODE Server Web UI displays the issueX.

23.  Acquire reviews the issueX.

24.  Go to Plan Change scenario to change the plan if necessary.

Acquirer then closes the issueX

25.  Acquirer clicks the "Close Issue" button on the PROMCODE Server Web UI.

26.  PROMCODE Server Web UI changes the statusOfIssue property of the issueX to "Closed", and submits an HTTP PUT request to the PROMCODE Server.

~~~~~{.example title="Listing of Issue resource"}
@prefix dcterms: <http://purl.org/dc/terms/> .
@prefix promcode: <http://open-services.net/ns/promcode#> .

<http://example.com/pm/issues/7010>
  a promcode:Issue ;
  dcterms:identifier "7010" ;
  dcterms:title "Estimation for Make Reservation UI needs to be updated" ;
  promcode:raisedDate "2015-03-16T17:00:00Z" ;
  promcode:raisedFor <http://example.com/pm/scopeitem/1010> ;
  promcode:stateOfIssue <http://example.com/project/status#closed> .
~~~~~

23.	PROMCODE Server returns the closed issueX resource to the PROMCODE Server Web UI.

24.	PROMCODE Server Web UI displays the closed issueX.

#### Summary Sequence Diagram

The following sequence diagram summarizes Issue Management scenario:

<figure id="issue-management">
<img src="img/issue-management.png" style="width:auto"/>
<figcaption>Issue Management</figcaption>
</figure>


### Plan Change

This scenario illustrates how OSLC PROMCODE 1.0 may be used in the process of Plan Change scenario described in chapter 6.3.2.5

#### Scenario

First, Acquirer gets the plan planX and the ScopeItem, WorkItem and Artifact resources that are associated with planX.

1.  Acquirer inputs the planX URL to PROMCODE Client for Spreadsheet.

2.  PROMCODE Client for Spreadsheet submits an HTTP GET request to the PROMCODE Server and retrieves the planX resource and associated projX resource.

3.  PROMCODE Client for Spreadsheet parses the planX resource and lists associated resources, such as ScopeItem, WorkItem and Artifact resources.

4.  PROMCODE Client for Spreadsheet then submits an HTTP GET request to the PROMCODE Server and retrieve the ScopeItem, WorkItem, Artifact and Measurement resources. 

5.  PROMCODE Client for Spreadsheet parses the resources and converts them to human readable format to display the resources.

Next, Acquirer updates the ScopeItem, WorkItem, Artifact and Measure resources for the changes of plan.

6.  Acquirer updates the resources on PROMCODE Client for Spreadsheet

Next, Acquirer publishes the plan to the PROMCODE Server.

7.  Acquirer clicks the button "Update Plan" on the PROMCODE Client for Spreadsheet.

8.  PROMCODE Client for Spreadsheet submits an HTTP PUT request to the PROMCODE Server and updates ScopeItem resources in planX.

~~~~~{.example title="Listing of ScopeItem resource"}
@prefix dcterms: <http://purl.org/dc/terms/> .
@prefix promcode: <http://open-services.net/ns/promcode#> .

<http://example.com/pm/scopeitems/1010>
  a promcode:ScopeItem ;
  dcterms:identifier "1010" ;
  dcterms:title "Reservation System" ;
  promcode:plannedSize "25" ;
  promcode:actualSize "25" .
~~~~~

9.  PROMCODE Client for Spreadsheet creates a content of the Measure resource in RDF as a sub-resource of the Artifact resource.
10.  PROMCODE Client for Spreadsheet submit HTTP PUT request to the PROMCODE Server to update Artifact resource with new target value for Code size.

~~~~~{.example title="Request - updating a Measure in the Artifact resource"}
PUT /pm/artifacts/2010 HTTP/1.1
Host: example.org
Link: <http://www.w3.org/ns/ldp#Resource>; rel="type"
Content-Type: text/turtle

@prefix dcterms: <http://purl.org/dc/terms/> .
@prefix promcode: <http://open-services.net/ns/promcode#> .

<http://example.com/pm/artifacts/2010>
  a promcode:Artifact ;
  dcterms:identifier "2010" ;
  dcterms:title "Make Reservation UI Source Code" ;
  promcode:producedFor <http://example.com/pm/scopeitem/1010> .
  promcode:targets <#measure_1>, <#measure_2> .

<#measure_1>
  a promcode:Measure ;
  dcterms:title "Code size (kloc)" ;
  promcode:value "15" ;
  promcode:metricOfMeasure <http://open-services.net/ns/ems/metric#Sloc> ;
  promcode:unitOfMeasure <http://open-services.net/ns/ems/unit#Loc> .
<#measure_2>
  a promcode:Measure ;
  dcterms:title "Number of defects" ;
  promcode:value "10" ;
  promcode:metricOfMeasure <http://open-services.net/ns/ems/metric#Defects> ;
  promcode:unitOfMeasure <http://open-services.net/ns/ems/unit#Defect> .
~~~~~

~~~~~{.example title="Response - updating a Measure in the Artifact resource"}
HTTP/1.1 204 No Content 
Link: <http://www.w3.org/ns/ldp#Resource>; rel="type" 
~~~~~

11.  PROMCODE Client for Spreadsheet creates a content of the Plan resource for planX-2 in RDF.

12.  PROMCODE Client for Spreadsheet extracts Plan Container from the projX resource, and submits an HTTP POST request that
     includes the planX-2 resource to the Plan Container.

~~~~~{.example title="Request - creating an updated plan resource"}
POST /pm/projects/100/planContainer HTTP/1.1
Host: example.org
Link: <http://www.w3.org/ns/ldp#Resource>; rel="type"
Content-Type: text/turtle

@prefix dcterms: <http://purl.org/dc/terms/> .
@prefix promcode: <http://open-services.net/ns/promcode#> .

<>
  a promcode:Plan ;
  dcterms:title "planX-2" ;
  promcode:belongsTo <http://example.com/pm/projects/100> ;
  promcode:collects <http://example.com/pm/scopeitems/1010>, <http://example.com/pm/scopeitems/1011>, 
  				<http://example.com/pm/artifacts/2010>, <http://example.com/pm/artifacts/2011>,
  				<http://example.com/pm/workitems/3010>, <http://example.com/pm/scopeitems/3011> .
~~~~~


13.  PROMCODE Server returns the URL of planX-2.

~~~~~{.example title="Response - creating an updated plan resource"}
HTTP/1.1 201 Created
Location: http://example.com/pm/plans/201
Link: <http://www.w3.org/ns/ldp#Resource>; rel="type"
Content-Length: 0 
~~~~~

14.  PROMCODE Client for Spreadsheet displays the URL of planX-2 so that Acquirer can get the URL.

Now the Plan resource planX-2 is created and it’s ready to review by Supplier. Acquirer notifies the URL of planX-2 to Supplier.

15.  Acquirer sends an e-mail which contains the URL of planX-2.

Upon the notification, Supplier starts review of the change of the plan.

16.  Supplier gets the URL of planX-2 from the e-mail, then sets it to the PROMCODE Client for Spreadsheet.

17.  PROMCODE Client for Spreadsheet submits an HTTP GET request to the PROMCODE Server and retrieves the planX-2 resource. 

18.  PROMCODE Client for Spreadsheet parses the planX-2 resources and lists associated resources, such as ScopeItem, WorkItem and Artifact resources.

19.  PROMCODE Client for Spreadsheet then submits an HTTP GET request to the PROMCODE Server and retrieves the ScopeItem, WorkItem and Artifact resources. 

20.  PROMCODE Client for Spreadsheet parses the resources and converts them to human readable format. PROMCODE Client for Spreadsheet displays the resources.

21.  Supplier reviews the resources.

22.  Supplier notifies the result of review to Acquirer.

If necessary, Acquirer update the plan again by walking through the scenario again.

#### Summary Sequence Diagram

The following sequence diagram summarizes Plan Change scenario:

<figure id="plan-change">
<img src="img/plan-change.png" style="width:auto"/>
<figcaption>Plan Change</figcaption>
</figure>


#Conformance{#oasis_conformance}

## Conformance Targets
The PROMCODE specification defines conformance for PROMCODE Server implementations and PROMCOE Client Implementations

## PROMCODE Server
Chapter 5 and 6 define resources that represent comprehensive range of activities in project management. In practice, it is common that some subset of resources is used in project management. To address the situation, conformance level is introduced. 

A PROMCODE server is a *basic server* if it satisfies the following.:

*   If the server is an LDP server, it further requires that it implements ProjectContainer and its MUST level resource operations as described in Chapters 5 and 6. 
*   If a server is not an LDP server, conformance to OSLC Core is the only requirement since such a server has sufficient capabilities needed including resource and service discovery.

A PROMOCODE server is a *full server* if it is a *basic server* and implements all the resources and their must level operations defined in Chapters 5 and 6 except all the container resources if the server is not an LDP server. If the server is an LDP server, it must also implement all the container resources and their operations in Chapters 5 and 6.

Three subsets of resources are used often in many project management activities: the set of scope items , work items and artifacts, the set of plans and reports, and the set of issues and risks. Therefore, the following servers are also defined.

A PROMOCODE server is a *standard resource server*, or *standard server* for short, if it is a *basic server* that implements at least ScopeItem, WorkItem and Artifact. A PROMOCODE server is a *plan and report server*, or *report server* for short, if it is a *basic server* that implements at least Plan and Report. A PROMCODE server is an *issue and risk server*, or *issue server* for short, if it is a *basic server* that implements at least Issue and Risk.

## PROMCODE Client
A PROMCODE client conforms this specification if it satisfies the following:

*   •	It conforms to OSLC Client. [OSLCCore3]

It implements all of 'MUST' level client side resource operations as defined in Chapter 6 for the resources used by the client. These operations are used for obtaining resources from a PROMCODE server.

#Change History{.informative .appendix}

Below is a summary of some of the changes in this draft.

 - 2015-12-08 Working Draft is newly created

#Acknowledgments{.informative .appendix}

The editor and authors would like to thank the members of the PROMCODE Consortium for their constructive discussions during the development of the specification.

