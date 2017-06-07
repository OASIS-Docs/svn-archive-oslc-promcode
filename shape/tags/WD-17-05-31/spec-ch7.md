#Conformance{#oasis_conformance}

## Conformance Targets
The PROMCODE specification defines conformance for PROMCODE server implementations and PROMCOE Client Implementations

## PROMCODE server
Chapters 5 and 6 define resources that represent comprehensive range of activities in project management. In practice, it is common that some subset of resources is used in project management. To address the situation, conformance level is introduced. 

A PROMCODE server is a *basic server* if it satisfies the following.:

*   If the server is an LDP server, it further requires that it implements ProjectContainer and its MUST level resource operations as described in Chapters 5 and 6. 
*   If a server is not an LDP server, conformance to OSLC Core is the only requirement since such a server has sufficient capabilities needed including resource and service discovery.

A PROMOCODE server is a *full server* if it is a *basic server* and implements all the resources and their must level operations defined in Chapters 5 and 6 except all the container resources if the server is not an LDP server. If the server is an LDP server, it must also implement all the container resources and their operations in Chapters 5 and 6.

Three subsets of resources are used often in many project management activities: the set of scope item resources, work item resources and artifact resources, the set of plan resources and report resources, and the set of issue and risk resources. Therefore, the following servers are also defined.

A PROMOCODE server is a *standard resource server*, or *standard server* for short, if it is a *basic server* that implements at least ScopeItem, WorkItem and Artifact. A PROMOCODE server is a *plan and report server*, or *report server* for short, if it is a *basic server* that implements at least Plan and Report. A PROMCODE server is an *issue and risk server*, or *issue server* for short, if it is a *basic server* that implements at least Issue and Risk.

## PROMCODE Client
A PROMCODE client conforms this specification if it satisfies the following:

*   •	It conforms to OSLC Client. [OSLCCore3]

It implements all of 'MUST' level client side resource operations as defined in Chapter 6 for the resources used by the client. These operations are used for obtaining resources from a PROMCODE server.

# Systems and Data Flow for Scenarios{.informative .appendix}

This chapter describes example systems and data flows among tools and users for each
use case described in Chapter 7.

## Tools

In this chapter, we use the following tools to illustrate the
system flow sequences.

PROMCODE server
: A PROMCODE full server which supports OSLC PROMCODE Interface Specification Version 1.0. It provides REST services defined in OSLC PROMCODE Interface Specification Version 1.0. It supports the POST and PUT method to create and update PROMCODE resources. Both acquirer and supplier access a common PROMCODE server.

PROMCODE client
: A PROMCODE client which provides the user with interface for the following operations. Acquirer and supplier install the PROMCODE client in each environment:

-   Create a project and a plan
-   Update a project
-   Update a plan
-   Create a report
-   Publish a report
-   List projects
-   List plans of a project
-   Create a risk collection
-   Create a risk
-   Close a risk
-   Create an issue collection
-   Create an issue
-   Close an issue

## Assumption (Precondition)

-   Initial ScopeItem, WorkItem, Artifact were already defined
    as a result of prior offline meetings among the acquirer and the suppliers.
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
    -   http://example.com/project/status#open
    -   http://example.com/project/status#inprogress
    -   http://example.com/project/status#closed

## Scenarios

### Project Planning

This scenario illustrates how OSLC PROMCODE 1.0 may be used in the
process of starting a project. 
The corresponding use case is described in [Project Planning](#project-planning).

Project planning is the first phase in the lifecycle of a project.

#### Scenario

The first step of project planning is to create a project resource and a
plan resource in the PROMCODE server through the PROMCODE client.

1.  The acquirer executes "Create a project and a plan" operation and inputs the following information in the PROMCDE client.

    -   project name : "PJ1"

    -   plan name : "PN1"

    -   planned start date : "2017/3/1"

    -   planned end date: "2017/12/31"

    -   metric and unit of size of ScopeItem: "Function Point"

2.  The PROMCODE client submits an HTTP GET request to the PROMCODE Sever and retrieves the project container resource. Project container resource is already created by default in the beginning.

~~~~~{.example title="Request - retrieving a project container"}
GET /pm/ HTTP/1.1
Host: example.org
Accept: text/turtle
~~~~~

~~~~~{.example title="Response - retrieving a project container"}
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

3.  The PROMCODE client creates a content of new project resource to be created with title "PJ1" in RDF (e.g. Turtle format) with the information set in step 1.

4.  The PROMCODE client submits an HTTP POST request with the content created in step 3 to the project container resource URL. 

~~~~~{.example title="Request - creating a project resource"}
POST /pm/ HTTP/1.1
Host: example.org
Link: <http://www.w3.org/ns/ldp#Resource>; rel="type"
Content-Type: text/turtle

@prefix dcterms: <http://purl.org/dc/terms/> .
@prefix promcode: <http://open-services.net/ns/promcode#> .

<>
  a promcode:Project ;
  dcterms:identifier "100" ;
  dcterms:title "PJ1" ;
  promcode:plannedStartDate "2017-03-01T00:00:00Z" ;
  promcode:plannedEndDate "2017-12-31T00:00:00Z" ;
  promcode:metrixOfScopeItemSize <http://open-services.net/ns/ems/metric#Effort> ;
  promcode:unitOfScopeItemSize <http://open-services.net/ns/ems/unit#PersonMonth> .
~~~~~

5.  The PROMCODE server creates project PJ1 and returns the URL to the PROMCODE client.

~~~~~{.example title="Response - creating a project resource"}
HTTP/1.1 201 Created
Location: http://example.com/pm/projects/100
Link: <http://www.w3.org/ns/ldp#Resource>; rel="type"
Content-Length: 0 
~~~~~


6.  The PROMCODE client submits an HTTP GET request to the PROMCODE server, retrieves PJ1, and
    extracts containers.
    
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
  dcterms:title "PJ1" ;
  promcode:plannedStartDate "2017-03-01T00:00:00Z" ;
  promcode:plannedEndDate "2017-12-31T00:00:00Z" ;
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

7.  The PROMCODE client creates a content of new plan resource with title "PN1" in RDF with the information set in step 1.

8.  The PROMCODE client submits an HTTP POST request with the content created in step 7 
    to the plan container resource URL.

~~~~~{.example title="Request - creating a plan resource"}
POST /pm/projects/100/planContainer HTTP/1.1
Host: example.org
Link: <http://www.w3.org/ns/ldp#Resource>; rel="type"
Content-Type: text/turtle

@prefix dcterms: <http://purl.org/dc/terms/> .
@prefix promcode: <http://open-services.net/ns/promcode#> .

<>
  a promcode:Plan ;
  dcterms:title "PN1" ;
  promcode:belongsTo <http://example.com/pm/projects/100> .
~~~~~

9.  The PROMCODE server creates plan PN1,
    and returns the URL to the acquirer.

~~~~~{.example title="Response - creating a plan resource"}
HTTP/1.1 201 Created
Location: http://example.com/pm/plans/200
Link: <http://www.w3.org/ns/ldp#Resource>; rel="type"
Content-Length: 0 
~~~~~

The next step is to fill scope items, work items, and artifacts for plan PN1.

10.  The acquirer inputs all scope items, work items, and artifacts for plan PN1.

<figure id="fig-data-xls">
<img src="img/data-xls.png" style="width:auto"/>
<figcaption>Data in the PROMCODE client</figcaption>
</figure>

11.  The PROMCODE client submits an HTTP GET request to the PROMCODE server, retrieves plan PN1 and 
    the associated project PJ1. PROMCODE client then extracts container URLs of project PJ1.

~~~~~{.example title="Request - retrieving plan PN1"}
GET /pm/plans/200 HTTP/1.1
Host: example.org
Accept: text/turtle
~~~~~

~~~~~{.example title="Response - retrieving plan PN1"}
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
  dcterms:title "PN1" ;
  promcode:belongsTo <http://example.com/pm/projects/100> .
~~~~~

~~~~~{.example title="Request - retrieving project PJ1"}
GET /pm/projects/100 HTTP/1.1
Host: example.org
Accept: text/turtle
~~~~~

~~~~~{.example title="Response - retrieving project PJ1"}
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
  dcterms:title "PJ1" ;
  promcode:plannedStartDate "2017-03-01T00:00:00Z" ;
  promcode:plannedEndDate "2017-12-31T00:00:00Z" ;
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

12.  The PROMCODE client converts the contents to scope item, work item, and artifact resources in RDF.
     The PROMCODE client also creates a content of measure resources as a sub-resource of the artifact resource in RDF.

13.  The PROMCODE client submits a set of HTTP POST requests to containers to create scope item, work item, and artifact resources. 
     The PROMCODE server creates new scope item, work item, and artifact resources, and returns the URLs to the PROMCODE client.
    

~~~~~{.example title="Request - creating a scope item resource"}
POST /pm/projects/100/scopeItemContainer HTTP/1.1
Host: example.org
Link: <http://www.w3.org/ns/ldp#Resource>; rel="type"
Content-Type: text/turtle

@prefix dcterms: <http://purl.org/dc/terms/> .
@prefix promcode: <http://open-services.net/ns/promcode#> .

<>
  a promcode:ScopeItem ;
  dcterms:title "UI for making a reservation" ;
  promcode:plannedSize "20" .
~~~~~

~~~~~{.example title="Response - creating a scope item resource"}
HTTP/1.1 201 Created
Location: http://example.com/pm/scopeitems/1010
Link: <http://www.w3.org/ns/ldp#Resource>; rel="type"
Content-Length: 0 
~~~~~

~~~~~{.example title="Request - creating an artifact resource with measure resources"}
POST /pm/projects/100/artifactContainer HTTP/1.1
Host: example.org
Link: <http://www.w3.org/ns/ldp#Resource>; rel="type"
Content-Type: text/turtle

@prefix dcterms: <http://purl.org/dc/terms/> .
@prefix promcode: <http://open-services.net/ns/promcode#> .

<>
  a promcode:Artifact ;
  dcterms:title "UI for making a reservation Source Code" ;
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

~~~~~{.example title="Response - creating an artifact resource with measure resources"}
HTTP/1.1 201 Created
Location: http://example.com/pm/artifacts/2010
Link: <http://www.w3.org/ns/ldp#Resource>; rel="type"
Content-Length: 0 
~~~~~

    
~~~~~{.example title="Request - creating a work item resource"}
POST /pm/projects/100/workItemContainer HTTP/1.1
Host: example.org
Link: <http://www.w3.org/ns/ldp#Resource>; rel="type"
Content-Type: text/turtle

@prefix dcterms: <http://purl.org/dc/terms/> .
@prefix promcode: <http://open-services.net/ns/promcode#> .

<>
  a promcode:WorkItem ;
  dcterms:identifier "3010" ;
  dcterms:title "Implement UI for making a reservation" ;
  promcode:plannedStartDate "2017-03-05T09:00:00Z" ;
  promcode:plannedEndDate "2017-03-31T18:00:00Z" ;
  promcode:requiredBy <http://example.com/pm/artifacts/2010> .
~~~~~

~~~~~{.example title="Response - creating a work item resource"}
HTTP/1.1 201 Created
Location: http://example.com/pm/workitems/3010
Link: <http://www.w3.org/ns/ldp#Resource>; rel="type"
Content-Length: 0 
~~~~~

    
14. The PROMCODE client adds scope item, work item, and artifact resources as collects property of plan PN1 so that supplier can retrieve all related information for PN1.   

15. The PROMCODE client submits an HTTP PUT request to update plan PN1.

~~~~~{.example title="Request - updating plan PN1"}
PUT /pm/plans/200 HTTP/1.1
Host: example.org
Link: <http://www.w3.org/ns/ldp#Resource>; rel="type"
Content-Type: text/turtle

@prefix dcterms: <http://purl.org/dc/terms/> .
@prefix promcode: <http://open-services.net/ns/promcode#> .

<http://example.com/pm/plans/200>
  a promcode:Plan ;
  dcterms:identifier "200" ;
  dcterms:title "PN1" ;
  promcode:belongsTo <http://example.com/pm/projects/100> ;
  promcode:collects <http://example.com/pm/scopeitems/1010>, <http://example.com/pm/scopeitems/1011>, 
  				<http://example.com/pm/artifacts/2010>, <http://example.com/pm/artifacts/2011>,
  				<http://example.com/pm/workitems/3010>, <http://example.com/pm/scopeitems/3011> .
~~~~~

~~~~~{.example title="Response - updating plan PN1"}
HTTP/1.1 204 No Content 
Link: <http://www.w3.org/ns/ldp#Resource>; rel="type" 
~~~~~

16.  The acquirer sends an e-mail to the supplier to notify URL of plan PN1 and ask
the supplier to review it.

#### Summary Sequence Diagram

The following sequence diagram summarizes Project Planning scenario:

<figure id="project-planning">
<img src="img/project-planning.png" style="width:auto"/>
<figcaption>Project planning with PROMCODE</figcaption>
</figure>


### Project Start

This scenario illustrates how OSLC PROMCODE 1.0 may be used in the
process of starting a project. 
The corresponding use case is described in [Project Start](#project-start).

Project start is the first phase in the lifecycle of a project.

#### Scenario

The first step of project start is to set the actual start date of project PJ1.

1.  The acquirer sets URL of project PJ1 to the PROMCODE client.

2.  The PROMCODE client submits an HTTP GET request to the PROMCODE server and retrieves project PJ1.

3.  The acquirer executes "Update a project" operation and sets the actual start date in the PROMCODE client.

4.  The PROMCODE client submits an HTTP PUT request to the PROMCODE server.

~~~~~{.example title="Request - updating project PJ1"}
PUT http://example.com/pm/projects/100 HTTP/1.1
Host: example.org
Link: <http://www.w3.org/ns/ldp#Resource>; rel="type"
Content-Type: text/turtle

@prefix dcterms: <http://purl.org/dc/terms/> .
@prefix promcode: <http://open-services.net/ns/promcode#> .

<http://example.com/pm/projects/100>
  a promcode:Project ;
  dcterms:identifier "100" ;
  dcterms:title "PJ1" ;
  promcode:plannedStartDate "2017-03-01T00:00:00Z" ;
  promcode:plannedEndDate "2017-12-31T00:00:00Z" ;
  promcode:actualStartDate "2017-03-01T00:00:00Z" ;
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

~~~~~{.example title="Response - updating project PJ1"}
HTTP/1.1 204 No Content 
Link: <http://www.w3.org/ns/ldp#Resource>; rel="type" 
~~~~~

5.  The acquirer sends an e-mail to the supplier.

When the supplier receives the notification from the acquirer, the supplier reviews
plan PN1 using PROMCODE client and starts execution.

6.  The supplier sets the URL of plan PN1 to PROMCODE client.

7.  The PROMCODE client submits an HTTP GET request to the PROMCODE server and retrieves plan PN1.

~~~~~{.example title="Request - retrieving plan PN1"}
GET /pm/plans/200 HTTP/1.1
Host: example.org
Accept: text/turtle
~~~~~

~~~~~{.example title="Response - retrieving plan PN1"}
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
  dcterms:title "PN1" ;
  promcode:belongsTo <http://example.com/pm/projects/100> ;
  promcode:collects <http://example.com/pm/scopeitems/1010>, <http://example.com/pm/scopeitems/1011>,
  				<http://example.com/pm/artifacts/2010>, <http://example.com/pm/artifacts/2011>,
  				<http://example.com/pm/workitems/3010>, <http://example.com/pm/scopeitems/3011> .
~~~~~

8.  The PROMCODE client submits an HTTP GET request to the PROMCODE server and retrieves scope item resources for plan PN1 and displays them.

~~~~~{.example title="Request - retrieving a scope item resource"}
GET /pm/scopeitems/1010 HTTP/1.1
Host: example.org
Accept: text/turtle
~~~~~

~~~~~{.example title="Response - retrieving a scope item resource"}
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
  dcterms:title "UI for making a reservation" ;
  promcode:plannedSize "20" .
~~~~~

9.  The supplier reviews the project plan on the PROMCODE client and starts execution.

#### Summary Sequence Diagram

The following sequence diagram summarizes Project Start scenario:

<figure id="project-start-with-promcode">
<img src="img/project-start-with-promcode.png" style="width:auto"/>
<figcaption>Project start with PROMCODE</figcaption>
</figure>


### Status Reporting

This scenario illustrates how OSLC PROMCODE 1.0 can be used in the
process of status reporting.
The corresponding use case  is described in [Status reporting](#status-reporting).

Status reporting is a middle phase during project execution.

#### Scenario

First, the acquirer gets plan PN1 and scope item, work item and artifact resources that are associated with PN1.

1. The acquirer inputs the URL of plan PN1 to the PROMCODE client.

2. The PROMCODE client submits an HTTP GET request to the PROMCODE server and retrieves plan PN1 and associated project PJ1.

3. The PROMCODE client parses plan PN1 and gets URLs of associated resources, such as scope item, work item and artifact resources.

4. The PROMCODE client then submits an GET request to the PROMCODE server and retrieves the scope item, work item, artifact and measurement resources.

5. The PROMCODE client parses the resources and displays them.

Next, the acquirer selects resources, and put them into a report resource.

6. The acquirer selects resources and executes "Create a report" operation on the PROMCODE client.

7. The PROMCODE client creates a content of new report resource with title "RP1" in RDF.

8. The PROMCODE client extracts the URL of report container resource from project PJ1, and submits an HTTP POST request with the content created in step 7 to the container.

~~~~~{.example title="Request - creating a report resource"}
POST /pm/projects/100/reportContainer HTTP/1.1
Host: example.org
Link: <http://www.w3.org/ns/ldp#Resource>; rel="type"
Content-Type: text/turtle

@prefix dcterms: <http://purl.org/dc/terms/> .
@prefix promcode: <http://open-services.net/ns/promcode#> .

<>
  a promcode:Report ;
  dcterms:title "reportX" ;
  dcterms:date "2017-03-15T18:00:00Z" ;
  promcode:belongsTo <http://example.com/pm/projects/100> ;
  promcode:collects <http://example.com/pm/scopeitems/1010>, <http://example.com/pm/scopeitems/1011>,
  				<http://example.com/pm/artifacts/2010>, <http://example.com/pm/artifacts/2011>,
  				<http://example.com/pm/workitems/3010>, <http://example.com/pm/scopeitems/3011> .
  
~~~~~

9. The PROMCODE server returns the URL of report RP1.

~~~~~{.example title="Response - creating a report resource"}
HTTP/1.1 201 Created
Location: http://example.com/pm/reports/300
Link: <http://www.w3.org/ns/ldp#Resource>; rel="type"
Content-Length: 0 
~~~~~

10. The acquirer gets the URL of report RP1.

11. The acquirer notifies the URL of report RP1 to the supplier.

Next, the supplier updates the scope item, work item, and artifact resources, and creates measurement and measure resources, based on the current status of the project.

12. The acquirer enters the URL of report RP1 to PROMCODE client.

13. The PROMCODE client submits an HTTP GET request to the PROMCODE server and retrieves report RP1 and associated project PJ1.

14. The PROMCODE client parses report RP1 and gets the list of associated resources, such as scope item, work item and artifact resources.

15. The PROMCODE client then submits an HTTP GET request to the PROMCODE server and retrieves the scope item, work item, artifact, and measurement resources.

16. The PROMCODE client displays the resources.

17. The supplier updates the resources on the PROMCODE client.

Next, the supplier publishes the updated resources to the PROMCODE server.

18. The supplier executes "Publish a report" operation on the PROMCODE client.

19. The PROMCODE client creates a content of new measurement resource in RDF with the updates by the supplier.
   The PROMCODE client also creates a content of measure resources as inline resource of the measurement resource in RDF.

20. The PROMCODE client extracts the URL of the measurement container resource for each artifact resource, and submits
   HTTP POST request with the content created in step 20 to the container.

~~~~~{.example title="Listing of an artifact resource"}
@prefix dcterms: <http://purl.org/dc/terms/> .
@prefix promcode: <http://open-services.net/ns/promcode#> .

<http://example.com/pm/artifacts/2010>
  a promcode:Artifact ;
  dcterms:title "UI for making a reservation Source Code" ;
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

~~~~~{.example title="Request - creating a measurement resource with measure resources for an artifact resource"}
POST /pm/artifacts/2010/measurementContainer HTTP/1.1
Host: example.org
Link: <http://www.w3.org/ns/ldp#Resource>; rel="type"
Content-Type: text/turtle

@prefix dcterms: <http://purl.org/dc/terms/> .
@prefix promcode: <http://open-services.net/ns/promcode#> .

<>
  a promcode:Measurement ;
  dcterms:date "2017-03-15T18:00:00Z" ;
  promcode:measures <http://example.com/pm/artifacts/2010> ;
  promcode:observes <#measure_1> .
  
<#measure_1>
  a promcode:Measure ;
  dcterms:title "Code size (kloc)" ;
  promcode:value "15" ;
  promcode:metricOfMeasure <http://open-services.net/ns/ems/metric#Sloc> ;
  promcode:unitOfMeasure <http://open-services.net/ns/ems/unit#Loc> .

~~~~~

~~~~~{.example title="Response - creating a measurement resource with measure resources for an artifact resource"}
HTTP/1.1 201 Created
Location: http://example.com/pm/measurements/5010
Link: <http://www.w3.org/ns/ldp#Resource>; rel="type"
Content-Length: 0 
~~~~~

21. The PROMCODE client submits an HTTP PUT request to the PROMCODE server to update resources in report RP1.

Listing of resources

~~~~~{.example title="scope item resource"}
@prefix dcterms: <http://purl.org/dc/terms/> .
@prefix promcode: <http://open-services.net/ns/promcode#> .

<http://example.com/pm/scopeitems/1010>
  a promcode:ScopeItem ;
  dcterms:identifier "1010" ;
  dcterms:title "Reservation System" ;
  promcode:plannedSize "20" ;
  promcode:actualSize "25" .
~~~~~

~~~~~{.example title="work item resource"}
@prefix dcterms: <http://purl.org/dc/terms/> .
@prefix promcode: <http://open-services.net/ns/promcode#> .

<http://example.com/pm/workitems/3010>
  a promcode:WorkItem ;
  dcterms:identifier "3010" ;
  dcterms:title "Implement Reservation System" ;
  promcode:plannedStartDate "2017-03-05T09:00:00Z" ;
  promcode:actualStartDate "2017-03-05T09:00:00Z" ;
  promcode:plannedEndDate "2017-03-31T18:00:00Z" ;
  promcode:requiredBy <http://example.com/pm/artifacts/2010> .
~~~~~


22. The supplier sends an e-mail which contains the URL of report RP1 to the acquirer.

Upon the notification, the acquirer starts review of the status of the project.

23. The acquirer gets the URL of report RP1, then set it to the PROMCODE client.

24. The PROMCODE client submits an HTTP GET request to the PROMCODE server and retrieves report RP1.

25. The PROMCODE client parses report RP1 and gets the list of associated resources, such as scope item, work item and artifact resources.

26. The PROMCODE client then submits an HTTP GET request to the PROMCODE server and retrieves the scope item, work item, artifact, and measurement resources.

27. The PROMCODE client displays the resources.

28. The acquirer reviews the resources.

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

First the acquirer evaluates report RP1 and finds possible risks.

1. The acquirer sets the URL of report RP1 to PROMCODE client

2. The PROMCODE client submits an HTTP GET request to the PROMCODE server to retrieve report RP1 and associated project PJ1.

3. The PROMCODE client parses report RP1 and gets the list of associated resources, such as scope item, work item, artifact, measurement and measure resources.

4. The PROMCODE client displays the resources.

5. The acquirer then reviews the resources and finds possible risks. 

Next, the acquirer registers a risk collection resource that is a placeholder of risks.

6. The acquirer starts "Create a risk collection" operation on the PROMCODE client.

7. The PROMCODE client extracts the risk collection container resource from project PJ1.

8. The PROMCODE client creates a content of new risk collection resource with title "RC1" in RDF, and submits an HTTP POST request 
   with the content to the container.

~~~~~{.example title="Request - creating a risk collection resource"}
POST /pm/projects/100/riskCollectionContainer HTTP/1.1
Host: example.org
Link: <http://www.w3.org/ns/ldp#Resource>; rel="type"
Content-Type: text/turtle

@prefix dcterms: <http://purl.org/dc/terms/> .
@prefix promcode: <http://open-services.net/ns/promcode#> .

<>
  a promcode:RiskCollection ;
  dcterms:title "RC1" ;
  promcode:belongsTo <http://example.com/pm/projects/100> .
~~~~~

9. The PROMCODE server returns the URL of risk collection RC1 to the PROMCODE client.

~~~~~{.example title="Response - creating a risk collection resource"}
HTTP/1.1 201 Created
Location:http://example.com/pm/riskcollections/800
Link: <http://www.w3.org/ns/ldp#Resource>; rel="type"
Content-Length: 0 
~~~~~

10. The PROMCODE client displays the URL of risk collection RC1.

The acquirer notifies the URL of risk collection RC1 to the supplier, and ask to register possible risks.

11. The acquirer sends an e-mail which contains the URL of risk collection RC1.

The supplier identifies possible risks during project execution, then the supplier registers risk resources for risk collection RC1.

12. The supplier sets the URL of risk collection RC1 to the PROMCODE client.

13. The supplier executes "Create a risk" operation on the PROMCODE client.

14. The PROMCODE client creates a content of new risk resource with title "RS1" in RDF.

15. The PROMCODE client extracts a risk container resource from project PJ1, and submits an HTTP POST request 
    with risk RS1 to the container.

~~~~~{.example title="Request - creating a risk resource"}
POST /pm/projects/100/riskContainer HTTP/1.1
Host: example.org
Link: <http://www.w3.org/ns/ldp#Resource>; rel="type"
Content-Type: text/turtle

@prefix dcterms: <http://purl.org/dc/terms/> .
@prefix promcode: <http://open-services.net/ns/promcode#> .

<>
  a promcode:Risk ;
  dcterms:title "RS1" ;
  dcterms:description "Work load for UI for making a reservation may exceed estimation" ;
  promcode:raisedDate "2017-03-15T20:00:00Z" ;
  promcode:identifiedFor <http://example.com/pm/scopeitem/1010> ;
  promcode:stateOfRisk <http://example.com/project/status#open> .
~~~~~

16. The PROMCODE server returns the URL of risk RS1 to the PROMCODE client.

~~~~~{.example title="Response - creating a risk resource"}
HTTP/1.1 201 Created
Location:http://example.com/pm/risks/8000
Link: <http://www.w3.org/ns/ldp#Resource>; rel="type"
Content-Length: 0 
~~~~~

17. The PROMCODE client submits an HTTP PUT request to the PROMCODE server to update risk collection RC1 to have risk RS1.

~~~~~{.example title="Request - updating a risk collection resource"}
PUT http://example.com/pm/riskcollections/800 HTTP/1.1
Host: example.org
Link: <http://www.w3.org/ns/ldp#Resource>; rel="type"
Content-Type: text/turtle

@prefix dcterms: <http://purl.org/dc/terms/> .
@prefix promcode: <http://open-services.net/ns/promcode#> .

<http://example.com/pm/riskcollections/800>
  a promcode:RiskCollection ;
  dcterms:identifier "800" ;
  dcterms:title "RC1" ;
  promcode:belongsTo <http://example.com/pm/projects/100> ;
  promcode:collects <http://example.com/pm/risks/8000> .
~~~~~

~~~~~{.example title="Response - updating a risk collection resource"}
HTTP/1.1 204 No Content 
Link: <http://www.w3.org/ns/ldp#Resource>; rel="type" 
~~~~~

18. The PROMCODE client displays the URL of risk RS1.

19. The supplier notifies the acquirer that risk collection RC1 is updated.

The acquirer reviews risks in the risk collection RC1 and creates a new issue for risk RS1.

20. The acquirer sets the URL of risk collection RC1 to the PROMCODE client.

21. The PROMCODE client submits an HTTP GET request to the PROMCODE server, and retrieves risk collection RC1.

22. The PROMCODE server returns risk collection RC1 to the PROMCODE client.

23. The PROMCODE client displays the risk collection RC1.

24. The acquirer selects risk RS1 on the PROMCODE client.

25. The PROMCODE client submits an HTTP GET request to the PROMCODE server, and retrieves risk RS1.

26. The PROMCODE server returns risk RS1 to the PROMCODE client.

27. The PROMCODE client displays risk RS1.

28. The acquire reviews risk RS1.

29. Go to Issue Management scenario to create a new issue if necessary.

The acquirer then closes risk RS1.

30. The acquirer executes "Close a risk" operation on the PROMCODE client, if risk RS1 is no longer needed.

31. The PROMCODE client submits an HTTP PUT request to the PROMCODE server to update the statusOfRisk property of risk RS1.

~~~~~{.example title="Listing of a risk resource"}
@prefix dcterms: <http://purl.org/dc/terms/> .
@prefix promcode: <http://open-services.net/ns/promcode#> .

<http://example.com/pm/risks/8000>
  a promcode:Risk ;
  dcterms:identifier "8000" ;
  dcterms:title "Work load for Make Reservation may exceed estimation" ;
  promcode:raisedDate "2017-03-15T20:00:00Z" ;
  promcode:identifiedFor <http://example.com/pm/scopeitem/1010> ;
  promcode:stateOfRisk <http://example.com/project/status#closed> .
~~~~~

28. The PROMCODE server returns the closed risk RS1 to the PROMCODE client.

29. The PROMCODE client displays the closed risk RS1.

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

First, the acquirer registers an issue collection resource that is a placeholder of issues.

1.  The acquirer executes "Create an issue collection" operation on the PROMCODE client.

2.  The PROMCODE client creates a content of new issue collection resource with title "IC1" in RDF.

3.  The PROMCODE client extracts the issue collection container resource from project PJ1, and 
    submits an HTTP POST request with the content created in step 2 to the container.

~~~~~{.example title="Request - creating an issue collection resource"}
POST /pm/projects/100/issueCollectionContainer HTTP/1.1
Host: example.org
Link: <http://www.w3.org/ns/ldp#Resource>; rel="type"
Content-Type: text/turtle

@prefix dcterms: <http://purl.org/dc/terms/> .
@prefix promcode: <http://open-services.net/ns/promcode#> .

<>
  a promcode:IssueCollection ;
  dcterms:title "IC1" ;
  promcode:belongsTo <http://example.com/pm/projects/100> .
~~~~~

4.  The PROMCODE server returns the URL of issue collection IC1 to the PROMCODE client.

~~~~~{.example title="Response - creating an issue collection resource"}
HTTP/1.1 201 Created
Location:http://example.com/pm/issuecollections/710
Link: <http://www.w3.org/ns/ldp#Resource>; rel="type"
Content-Length: 0 
~~~~~

5.  The PROMCODE client displays the URL of issue collection IC1.

The acquirer notifies the URL of issue collection IC1 to the supplier.

6.  The acquirer sends an e-mail which contains the URL of issue collection IC1.

The supplier already identifies possible issues during the project execution, then registers issue resources in issue collection IC1.

7.  The supplier sets the URL of issue collection IC1 to the PROMCODE client.

8.  The supplier executes "Create an issue" operation on the PROMCODE client.

9.  The PROMCODE client creates a content of new issue resource with title "IS1" in RDF.

10.  The PROMCODE client extracts an issue container resource from project PJ1, and submits an HTTP POST request 
    with the content created in step 9 to the container.

~~~~~{.example title="Request - creating an issue resource"}
POST /pm/projects/100/issueContainer HTTP/1.1
Host: example.org
Link: <http://www.w3.org/ns/ldp#Resource>; rel="type"
Content-Type: text/turtle

@prefix dcterms: <http://purl.org/dc/terms/> .
@prefix promcode: <http://open-services.net/ns/promcode#> .

<>
  a promcode:Issue ;
  dcterms:title "IS1" ;
  dcterms:description "Estimation for UI for making a reservation needs to be updated" ;
  promcode:raisedDate "2017-03-16T17:00:00Z" ;
  promcode:raisedFor <http://example.com/pm/scopeitem/1010> ;
  promcode:stateOfIssue <http://example.com/project/status#open> .
~~~~~

11.  The PROMCODE server returns the URL of issue IS1 to the PROMCODE client.

~~~~~{.example title="Response - creating an issue resource"}
HTTP/1.1 201 Created
Location:http://example.com/pm/issues/7010
Link: <http://www.w3.org/ns/ldp#Resource>; rel="type"
Content-Length: 0 
~~~~~

12.  The PROMCODE client submits an HTTP PUT request to the PROMCODE server to update issue collection IC1 to have the issue IS1.

~~~~~{.example title="Request - updating an issue collection resource"}
PUT http://example.com/pm/issuecollections/710 HTTP/1.1
Host: example.org
Link: <http://www.w3.org/ns/ldp#Resource>; rel="type"
Content-Type: text/turtle

@prefix dcterms: <http://purl.org/dc/terms/> .
@prefix promcode: <http://open-services.net/ns/promcode#> .

<http://example.com/pm/issuecollections/710>
  a promcode:IssueCollection ;
  dcterms:identifier "710" ;
  dcterms:title "IC1" ;
  promcode:belongsTo <http://example.com/pm/projects/100> ;
  promcode:collects <http://example.com/pm/issues/7010> .
~~~~~

~~~~~{.example title="Response - updating an issue collection resource"}
HTTP/1.1 204 No Content 
Link: <http://www.w3.org/ns/ldp#Resource>; rel="type" 
~~~~~

13.  The PROMCODE client displays the URL of issue IS1.

14.  The supplier notifies the acquirer that issue collection IC1 is updated.

The acquirer reviews issues in the issue collection IC1 and change plan.

15.  The acquirer sets the URL of issue collection IC1 to get the resource to the PROMCODE client.

16.  The PROMCODE client submits an HTTP GET request to the PROMCODE server, and retrieves issue collection IC1.

17.  The PROMCODE server returns issue collection IC1 to the PROMCODE client.

18.  The PROMCODE client displays issue collection IC1.

19.  The acquirer selects issue IS1 on the PROMCODE client.

20.  The PROMCODE client submits an HTTP GET request to the PROMCODE server, and retrieves issue IS1.

21.  The PROMCODE server returns issue IS1 to the PROMCODE client.

22.  The PROMCODE client displays issue IS1.

23.  The acquire reviews issue IS1.

24.  Go to Plan Change scenario to change the plan if necessary.

The acquirer then closes issue IS1

25.  The acquirer executes "Close an issue" operation on the PROMCODE client.

26.  The PROMCODE client changes the statusOfIssue property of issue IS1 to "Closed", and submits an HTTP PUT request to the PROMCODE server.

~~~~~{.example title="Listing of the issue resource"}
@prefix dcterms: <http://purl.org/dc/terms/> .
@prefix promcode: <http://open-services.net/ns/promcode#> .

<http://example.com/pm/issues/7010>
  a promcode:Issue ;
  dcterms:identifier "7010" ;
  dcterms:title "Estimation for UI for making a reservation needs to be updated" ;
  promcode:raisedDate "2017-03-16T17:00:00Z" ;
  promcode:raisedFor <http://example.com/pm/scopeitem/1010> ;
  promcode:stateOfIssue <http://example.com/project/status#closed> .
~~~~~

23.	The PROMCODE server returns the closed issue IS1 to the PROMCODE client.

24.	The PROMCODE client displays the closed issue IS1.

#### Summary Sequence Diagram

The following sequence diagram summarizes Issue Management scenario:

<figure id="issue-management">
<img src="img/issue-management.png" style="width:auto"/>
<figcaption>Issue Management</figcaption>
</figure>


### Plan Change

This scenario illustrates how OSLC PROMCODE 1.0 may be used in the process of plan change.
The corresponding use case is described in [Plan Change](#plan-change).

#### Scenario

First, the acquirer gets plan PN1 and associated scope item, work item and artifact resources.

1.  The acquirer inputs the URL of plan PN1 to PROMCODE client.

2.  The PROMCODE client submits an HTTP GET request to the PROMCODE server and retrieves plan PN1 and associated project PJ1.

3.  The PROMCODE client parses plan PN1 and gets the list of associated resources, such as scope item, work item and artifact resources.

4.  The PROMCODE client then submits an HTTP GET request to the PROMCODE server and retrieve the scope item, work item, artifact and measurement resources. 

5.  The PROMCODE client displays the resources.

Next, the acquirer updates the scope item, work item, artifact and measure resources for the changes of plan.

6.  The acquirer updates the resources on PROMCODE client

Next, the acquirer publishes the plan resource to the PROMCODE server.

7.  The acquirer executes "Update a plan" operation on the PROMCODE client.

8.  The PROMCODE client submits an HTTP PUT request to the PROMCODE server and updates scope item resources in plan PN1.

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

9.  The PROMCODE client creates a content of new measure resource in RDF as a sub-resource of the artifact resource.
10.  The PROMCODE client submit HTTP PUT request to the PROMCODE server to update the artifact resource with new target value of code size.

~~~~~{.example title="Request - updating a measure resource in the artifact resource"}
PUT /pm/artifacts/2010 HTTP/1.1
Host: example.org
Link: <http://www.w3.org/ns/ldp#Resource>; rel="type"
Content-Type: text/turtle

@prefix dcterms: <http://purl.org/dc/terms/> .
@prefix promcode: <http://open-services.net/ns/promcode#> .

<http://example.com/pm/artifacts/2010>
  a promcode:Artifact ;
  dcterms:identifier "2010" ;
  dcterms:title "UI for making a reservation Source Code" ;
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

~~~~~{.example title="Response - updating a measure resource in the artifact resource"}
HTTP/1.1 204 No Content 
Link: <http://www.w3.org/ns/ldp#Resource>; rel="type" 
~~~~~

11.  The PROMCODE client creates a content of new plan resource with title "PN2" in RDF.

12.  The PROMCODE client extracts the plan container resource from project PJ1, and submits an HTTP POST request with the content
     created in step 11 to the container.

~~~~~{.example title="Request - creating an updated plan resource"}
POST /pm/projects/100/planContainer HTTP/1.1
Host: example.org
Link: <http://www.w3.org/ns/ldp#Resource>; rel="type"
Content-Type: text/turtle

@prefix dcterms: <http://purl.org/dc/terms/> .
@prefix promcode: <http://open-services.net/ns/promcode#> .

<>
  a promcode:Plan ;
  dcterms:title "PN2" ;
  promcode:belongsTo <http://example.com/pm/projects/100> ;
  promcode:collects <http://example.com/pm/scopeitems/1010>, <http://example.com/pm/scopeitems/1011>, 
  				<http://example.com/pm/artifacts/2010>, <http://example.com/pm/artifacts/2011>,
  				<http://example.com/pm/workitems/3010>, <http://example.com/pm/scopeitems/3011> .
~~~~~


13.  The PROMCODE server returns the URL of plan PN2.

~~~~~{.example title="Response - creating an updated plan resource"}
HTTP/1.1 201 Created
Location: http://example.com/pm/plans/201
Link: <http://www.w3.org/ns/ldp#Resource>; rel="type"
Content-Length: 0 
~~~~~

14.  The PROMCODE client displays the URL of plan PN2 so that the acquirer can get the URL.

Now plan PN2 is created and it’s ready to review by the supplier. The acquirer notifies the URL of plan PN2 to the supplier.

15.  The acquirer sends an e-mail which contains the URL of plan PN2.

Upon the notification, the supplier starts review of the change of the plan.

16.  The supplier gets the URL of plan PN2 from the e-mail, then sets it to the PROMCODE client.

17.  The PROMCODE client submits an HTTP GET request to the PROMCODE server and retrieves plan PN2. 

18.  The PROMCODE client parses plan PN2 and gets the list of associated resources, such as scope item, work item and artifact resources.

19.  The PROMCODE client then submits an HTTP GET request to the PROMCODE server and retrieves the scope item, work item and artifact resources. 

20.  The PROMCODE client displays the resources.

21.  The supplier reviews the resources.

22.  The supplier notifies the result of review to the acquirer.

If necessary, the acquirer update the plan again by walking through the scenario again.

#### Summary Sequence Diagram

The following sequence diagram summarizes Plan Change scenario:

<figure id="plan-change">
<img src="img/plan-change.png" style="width:auto"/>
<figcaption>Plan Change</figcaption>
</figure>



#Change History{.informative .appendix}

Below is a summary of some of the changes in this draft.

 - 2017-12-08 Working Draft is newly created

#Acknowledgments{.informative .appendix}

The editor and authors would like to thank the members of the PROMCODE Consortium for their constructive discussions during the development of the specification.

