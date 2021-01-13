<!--
# Conformance{#conformance}

## Conformance Targets
The PROMCODE specification is based on [[!OSLCCore3]], and therefore both PROMCODE servers and clients MUST conform to OSLC servers and clients defined in [[!OSLCCore3]].

## PROMCODE Server
Chapters 5 and 6 define resources that represent a comprehensive range of activities in project management. In practice, it is common that some subset of resources is used in project management. To address the situation, conformance level is introduced. 


A PROMCODE server is a *basic server* if it satisfies the following.

*   It conforms to OSLC Server as defined in [[OSLCCore3]].
*   The server supports Project resources.
*   If the server supports LDP containers, it implements ProjectContainer. 
*   It supports 'MUST'-level resource operations of all the resources implemented as described in Chapters 5 and 6. 


A PROMOCODE server is a *standard resource server*, or *standard server* for short, if it is a *basic server* that implements at least ScopeItem, WorkItem, Artifact, Plan, Report, Measure and Measurement resources. 


A PROMOCODE server is a *full server* if it is a *basic server* and implements all the domain resources and their 'MUST'-level operations defined in Chapters 5 and 6.  If the server supports LDP containers, it must also implement all the container resources and their operations in Chapters 5 and 6.


## PROMCODE Client
A PROMCODE client conforms this specification if it satisfies the following.

*   It conforms to OSLC Client as defined in [[OSLCCore3]].
*   It implements all of 'MUST'-level client side resource operations as defined in Chapter 6 for the resources used by the client. These operations are used for using resource operations of resources supported by a PROMCODE server.



## Conformance Clauses

The following table summarizes the conformance clauses.

-->


# Systems and Data Flow for Scenarios

This chapter describes detailed flows of activities including sequential diagrams among tools and users for each use case scenario described in Chapter 1 for the implementation described in Chapter 2.

## Tools

In this chapter, the following tools are used to illustrate the
systems and data flow sequences.

PROMCODE server
: A PROMCODE full server that supports OSLC PROMCODE services defined in the PROMCODE Specification. In addition to being a full server, the server also supports the POST and PUT methods to create and update PROMCODE resources as explained in [](#environment-for-use-cases). For creation of resources, the server supports LDP containers. The LDP container of the Project resource can be retrieved by getting /pm URL of the server. LDP containers for other PROMCODE resources can be retrieved from the Project resource. For example:

~~~~~{.example title="Example of a Project resource which contains LDP containers of PROMCODE Resources"}
<http://example.com/pm/projects/100>
  a oslc_promcode:Project ;
  dcterms:identifier "100" ;
  dcterms:title "PJ1" ;
  oslc_promcode:plannedStartDate "2017-03-01T00:00:00Z" ;
  oslc_promcode:plannedEndDate "2017-12-31T00:00:00Z" ;
  oslc_promcode:metricOfScopeItemSize <http://example.com/ns/metric#FunctionSize> ;
  oslc_promcode:unitOfScopeItemSize <http://example.com/ns/unit#FunctionPoint> ;
  example:planContainer <http://example.com/pm/projects/100/planContainer> ;
  example:reportContainer <http://example.com/pm/projects/100/reportContainer> ;
  example:scopeItemContainer <http://example.com/pm/projects/100/scopeItemContainer> ;
  example:workItemContainer <http://example.com/pm/projects/100/workItemContainer> ;
  example:artifactContainer <http://example.com/pm/projects/100/artifactContainer> ;
  example:measurementContainer <http://example.com/pm/projects/100/measurementContainer> ;
  example:measureContainer <http://example.com/pm/projects/100/measureContainer> ;
  example:riskContainer <http://example.com/pm/projects/100/riskContainer> ;
  example:issueContainer <http://example.com/pm/projects/100/issueContainer> ;
  example:riskCollectionContainer <http://example.com/pm/projects/100/riskCollectionContainer> ;
  example:issueCollectionContainer <http://example.com/pm/projects/100/issueCollectionContainer> .

~~~~~

Both the acquirer and the supplier have an access to the common PROMCODE server. <br> <br>


PROMCODE client
: A PROMCODE client that provides the user with the capability of invoking the following operations. The acquirer and the supplier must install a PROMCODE client in each environment:

-   Create a project and a plan
-   Update a project
-   Update a plan
-   Create a report
-   Update a report
-   List projects
-   List plans of a project
-   Create a risk collection
-   Create a risk
-   Close a risk
-   Create an issue collection
-   Create an issue
-   Close an issue

## Assumption (Precondition)

-   Initial `ScopeItem`, `WorkItem` and `Artifact` have already been defined
    as a result of prior agreement between the acquirer and the supplier.
-   `Metric` and `Unit` for `metricOfScopeItemSize` and `unitOfScopeItemSize`   	of the project have been defined as in the following example.
-    `Metric` and `Unit` for `Measure` of each `Artifact` have been defined as in the following examples. 

~~~~~{.example title="ScopeItemSize"}
Metric: http://example.com/ns/metric#FunctionSize
Unit: http://example.com/ns/unit#FunctionPoint
~~~~~

~~~~~{.example title="Measure for Source Code artifact"}
Metric: http://example.com/ns/metric#Sloc
Unit: http://example.com/ns/unit#Loc
~~~~~

~~~~~{.example title="Measure for Test Case artifact"}
Metric: http://example.com/ns/metric#Defects
Unit: http://example.com/ns/unit#Defect
~~~~~

-   Status values for `Issue` and `Risk` resources have been defined as in the following example.

~~~~~{.example title="Status for Issue and Risk"}
Status Value: http://example.com/ns/status#open
Status Value: http://example.com/ns/status#inprogress
Status Value: http://example.com/ns/status#closed
~~~~~



## Scenarios

### Project Planning

This scenario illustrates how the PROMCODE services can be used in the
process of project planning. 
The corresponding use case scenario is described in [](#project-planning).

Project planning is the first phase in the lifecycle of a project.

#### Scenario

The first step of project planning is to create a `Project` resource and a
`Plan` resource on the PROMCODE server through the PROMCODE client.

1.  The acquirer executes "Create a project and a plan" operation and enters the following information into the PROMCDE client.

    -   Project name : "PJ1"

    -   Plan name : "PN1"

    -   Planned start date : "2017/3/1"

    -   Planned end date: "2017/12/31"

    -   Metric and Unit linked from the project : "Function Size" and "1 Function Point".

2.  The PROMCODE client submits an HTTP GET request to the PROMCODE Sever and retrieves the `ProjectContainer` resource. A `ProjectContainer` resource has already been created in the beginning by default.

~~~~~{.example title="Request - retrieving a LDP container for the Project resource"}
GET /pm/ HTTP/1.1
Host: example.com
Accept: text/turtle
~~~~~

~~~~~{.example title="Response - retrieving a LDP container for the Project resource"}
HTTP/1.1 200 OK 
Content-Type: text/turtle; charset=UTF-8
Link: <http://www.w3.org/ns/ldp#BasicContainer>; rel="type", <http://www.w3.org/ns/ldp#Resource>; rel="type"
Allow: OPTIONS,HEAD,GET,POST,PUT,PATCH
Accept-Post: text/turtle, application/ld+json
Content-Length: 250
ETag: W/'123456780'

@prefix dcterms: <http://purl.org/dc/terms/> .
@prefix ldp: <http://www.w3.org/ns/ldp#> .
@prefix oslc_promcode: <http://open-services.net/ns/promcode#> .
@prefix example: <http://example.com/ns/> .
	
<http://example.com/pm/> a example:ProjectContainer .
~~~~~

1.  The PROMCODE client creates the content of the new `Project` resource to be created with title "PJ1" in RDF (e.g. Turtle format) with the information set in step 1.

2.  The PROMCODE client submits an HTTP POST request with the content created in step 3 to the LDP container URL for the Project resource. 

~~~~~{.example title="Request - creating a Project resource"}
POST /pm/ HTTP/1.1
Host: example.com
Link: <http://www.w3.org/ns/ldp#Resource>; rel="type"
Content-Type: text/turtle

@prefix dcterms: <http://purl.org/dc/terms/> .
@prefix oslc_promcode: <http://open-services.net/ns/promcode#> .

<>
  a oslc_promcode:Project ;
  dcterms:title "PJ1" ;
  oslc_promcode:plannedStartDate "2017-03-01T00:00:00Z" ;
  oslc_promcode:plannedEndDate "2017-12-31T00:00:00Z" ;
  oslc_promcode:metricOfScopeItemSize <http://example.com/ns/metric#FunctionSize> ;
  oslc_promcode:unitOfScopeItemSize <http://example.com/ns/unit#FunctionPoint> .
~~~~~

5.  The PROMCODE server creates `Project` resource PJ1 and returns the URL to the PROMCODE client.

~~~~~{.example title="Response - creating a Project resource"}
HTTP/1.1 201 Created
Location: http://example.com/pm/projects/100
Link: <http://www.w3.org/ns/ldp#Resource>; rel="type"
Content-Length: 0 
~~~~~


6.  The PROMCODE client submits an HTTP GET request to the PROMCODE server, retrieves PJ1, and
    extracts containers.
    
~~~~~{.example title="Request - container retrieval after resource created"}
GET /pm/projects/100 HTTP/1.1
Host: example.com
Accept: text/turtle
~~~~~

~~~~~{.example title="Response - container retrieval after resource created"}
HTTP/1.1 200 OK 
Content-Type: text/turtle; charset=UTF-8
Link: <http://www.w3.org/ns/ldp#Resource>; rel="type"
Allow: OPTIONS,HEAD,GET,PUT,PATCH,DELETE
Accept-Post: text/turtle, application/ld+json
Content-Length: 250
ETag: W/'123456781'

@prefix dcterms: <http://purl.org/dc/terms/> .
@prefix oslc_promcode: <http://open-services.net/ns/promcode#> .
@prefix example: <http://example.com/ns/> .

<http://example.com/pm/projects/100>
  a oslc_promcode:Project ;
  dcterms:identifier "100" ;
  dcterms:title "PJ1" ;
  oslc_promcode:plannedStartDate "2017-03-01T00:00:00Z" ;
  oslc_promcode:plannedEndDate "2017-12-31T00:00:00Z" ;
  oslc_promcode:metricOfScopeItemSize <http://example.com/ns/metric#FunctionSize> ;
  oslc_promcode:unitOfScopeItemSize <http://example.com/ns/unit#FunctionPoint> ;
  example:planContainer <http://example.com/pm/projects/100/planContainer> ;
  example:reportContainer <http://example.com/pm/projects/100/reportContainer> ;
  example:scopeItemContainer <http://example.com/pm/projects/100/scopeItemContainer> ;
  example:workItemContainer <http://example.com/pm/projects/100/workItemContainer> ;
  example:artifactContainer <http://example.com/pm/projects/100/artifactContainer> ;
  example:measurementContainer <http://example.com/pm/projects/100/measurementContainer> ;
  example:measureContainer <http://example.com/pm/projects/100/measureContainer> ;
  example:riskContainer <http://example.com/pm/projects/100/riskContainer> ;
  example:issueContainer <http://example.com/pm/projects/100/issueContainer> ;
  example:riskCollectionContainer <http://example.com/pm/projects/100/riskCollectionContainer> ;
  example:issueCollectionContainer <http://example.com/pm/projects/100/issueCollectionContainer> .

~~~~~

1.  The PROMCODE client creates the content of the new `Plan` resource with title "PN1" in RDF with the information set in step 1.

2.  The PROMCODE client submits an HTTP POST request with the content created in step 7 
    to the LDP container URL for the Project resource.

~~~~~{.example title="Request - creating a Plan resource"}
POST /pm/projects/100/planContainer HTTP/1.1
Host: example.com
Link: <http://www.w3.org/ns/ldp#Resource>; rel="type"
Content-Type: text/turtle

@prefix dcterms: <http://purl.org/dc/terms/> .
@prefix oslc_promcode: <http://open-services.net/ns/promcode#> .

<>
  a oslc_promcode:Plan ;
  dcterms:title "PN1" ;
  oslc_promcode:belongsTo <http://example.com/pm/projects/100> .
~~~~~

9.  The PROMCODE server creates `Plan` PN1,
    and returns its URL to the acquirer.

~~~~~{.example title="Response - creating a Plan resource"}
HTTP/1.1 201 Created
Location: http://example.com/pm/plans/200
Link: <http://www.w3.org/ns/ldp#Resource>; rel="type"
Content-Length: 0 
~~~~~

The next step is to create `ScopeItem` resources, `WorkItem` resources, and `Artifact` resources for the `Plan` resource PN1.

10.  The acquirer creates all `ScopeItem` resources, `WorkItem` resources, and `Artifact` resources for PN1. In many cases, information on these resources and their relationships is summarized with spreadsheet like the following. <br>
A color in the heading rows indicates the type of resources described by each column; green for `ScopeItem` resources, orange for `Artifact` resources and blue for `WorkItem` resources. In this sample spreadsheet, a very simple case is considered in which a single `Artifact` is produced for each `ScopeItem`, i.e., there is a single `Artifact` resource that is linked to each `ScopeItem` resource with `producedFor` link. Similarly, for each `ScopeItem` resource and therefore for each `Artifact` resource,  it is assumed that there is a single coding `WorkItem` resource and also a single testing `WorkItem` resource, respectively. Then, an entire row that has a `ScopeItem` resource also contains the `Artifact` resource that are linked to the `ScopeItem` resource, and two `WorkItem` resources that are linked to the `Artifact` resource, i.e., the `WorkItem` resource for testing and the `WorkItem` resource for unit test.

<figure id="fig-data-xls">
<img src="img/data-xls.png" style="width:100%"/>
<figcaption>Data in the PROMCODE client</figcaption>
</figure>

11.  The PROMCODE client submits an HTTP GET request to the PROMCODE server to retrieve PN1 and the associated `Project` resource PJ1. PROMCODE client then extracts URLs to the containers stored in PJ1.

~~~~~{.example title="Request - retrieving Plan resource PN1"}
GET /pm/plans/200 HTTP/1.1
Host: example.com
Accept: text/turtle
~~~~~

~~~~~{.example title="Response - retrieving Plan resource PN1"}
HTTP/1.1 200 OK 
Content-Type: text/turtle; charset=UTF-8
Link: <http://www.w3.org/ns/ldp#Resource>; rel="type"
Allow: OPTIONS,HEAD,GET,PUT,PATCH,DELETE
Accept-Post: text/turtle, application/ld+json
Content-Length: 250
ETag: W/'123456782'

@prefix dcterms: <http://purl.org/dc/terms/> .
@prefix oslc_promcode: <http://open-services.net/ns/promcode#> .

<http://example.com/pm/plans/200>
  a oslc_promcode:Plan ;
  dcterms:identifier "200" ;
  dcterms:title "PN1" ;
  oslc_promcode:belongsTo <http://example.com/pm/projects/100> .
~~~~~

~~~~~{.example title="Request - retrieving project PJ1"}
GET /pm/projects/100 HTTP/1.1
Host: example.com
Accept: text/turtle
~~~~~

~~~~~{.example title="Response - retrieving project PJ1"}
HTTP/1.1 200 OK 
Content-Type: text/turtle; charset=UTF-8
Link: <http://www.w3.org/ns/ldp#Resource>; rel="type"
Allow: OPTIONS,HEAD,GET,PUT,PATCH,DELETE
Accept-Post: text/turtle, application/ld+json
Content-Length: 250
ETag: W/'123456781'

@prefix dcterms: <http://purl.org/dc/terms/> .
@prefix oslc_promcode: <http://open-services.net/ns/promcode#> .
@prefix example: <http://example.com/ns/> .

<http://example.com/pm/projects/100>
  a oslc_promcode:Project ;
  dcterms:identifier "100" ;
  dcterms:title "PJ1" ;
  oslc_promcode:plannedStartDate "2017-03-01T00:00:00Z" ;
  oslc_promcode:plannedEndDate "2017-12-31T00:00:00Z" ;
  oslc_promcode:metricOfScopeItemSize <http://example.com/ns/metric#FunctionSize> ;
  oslc_promcode:unitOfScopeItemSize <http://example.com/ns/unit#FunctionPoint> ;
  example:planContainer <http://example.com/pm/projects/100/planContainer> ;
  example:reportContainer <http://example.com/pm/projects/100/reportContainer> ;
  example:scopeItemContainer <http://example.com/pm/projects/100/scopeItemContainer> ;
  example:workItemContainer <http://example.com/pm/projects/100/workItemContainer> ;
  example:artifactContainer <http://example.com/pm/projects/100/artifactContainer> ;
  example:measurementContainer <http://example.com/pm/projects/100/measurementContainer> ;
  example:measureContainer <http://example.com/pm/projects/100/measureContainer> ;
  example:riskContainer <http://example.com/pm/projects/100/riskContainer> ;
  example:issueContainer <http://example.com/pm/projects/100/issueContainer> ;
  example:riskCollectionContainer <http://example.com/pm/projects/100/riskCollectionContainer> ;
  example:issueCollectionContainer <http://example.com/pm/projects/100/issueCollectionContainer> .

~~~~~

1.   The PROMCODE client converts the contents to `ScopeItem` resources, `WorkItem` resources, and `Artifact` resources in RDF.
     The PROMCODE client also creates the contents of `Measure` resources in RDF that will be linked from each `Artifact` resource by its `targets` property with inline representation. 

2.   The PROMCODE client submits a set of HTTP POST requests to containers to create `ScopeItem` resources, `WorkItem` resources, and `Artifact` resources. 
     The PROMCODE server creates these `ScopeItem` resources, `WorkItem` resources, and `Artifact` resources, and returns the URLs to the PROMCODE client.
    

The following code shows an example for each resource type. 

~~~~~{.example title="Request - creating a ScopeItem resource"}
POST /pm/projects/100/scopeItemContainer HTTP/1.1
Host: example.com
Link: <http://www.w3.org/ns/ldp#Resource>; rel="type"
Content-Type: text/turtle

@prefix dcterms: <http://purl.org/dc/terms/> .
@prefix oslc_promcode: <http://open-services.net/ns/promcode#> .

<>
  a oslc_promcode:ScopeItem ;
  dcterms:title "SI1" ;
  dcterms:description "UI for making a reservation" ;
  oslc_promcode:plannedSize "20" .
~~~~~

~~~~~{.example title="Response - creating a ScopeItem resource"}
HTTP/1.1 201 Created
Location: http://example.com/pm/scopeitems/1010
Link: <http://www.w3.org/ns/ldp#Resource>; rel="type"
Content-Length: 0 
~~~~~

~~~~~{.example title="Request - creating a Measure resource"}
POST /pm/projects/100/measureContainer HTTP/1.1
Host: example.com
Link: <http://www.w3.org/ns/ldp#Resource>; rel="type"
Content-Type: text/turtle

@prefix dcterms: <http://purl.org/dc/terms/> .
@prefix oslc_promcode: <http://open-services.net/ns/promcode#> .

<>
  a oslc_promcode:Measure ;
  dcterms:title "ME1" ;
  dcterms:description "Code size (kloc)" ;
  oslc_promcode:valueOfMeasure "10" ;
  oslc_promcode:metricOfMeasure <http://example.com/ns/metric#Sloc> ;
  oslc_promcode:unitOfMeasure <http://example.com/ns/unit#Loc> .
~~~~~

~~~~~{.example title="Response - creating a Measure resource"}
HTTP/1.1 201 Created
Location: http://example.com/pm/measures/6010
Link: <http://www.w3.org/ns/ldp#Resource>; rel="type"
Content-Length: 0 
~~~~~


~~~~~{.example title="Request - creating an Artifact resource"}
POST /pm/projects/100/artifactContainer HTTP/1.1
Host: example.com
Link: <http://www.w3.org/ns/ldp#Resource>; rel="type"
Content-Type: text/turtle

@prefix dcterms: <http://purl.org/dc/terms/> .
@prefix oslc_promcode: <http://open-services.net/ns/promcode#> .

<>
  a oslc_promcode:Artifact ;
  dcterms:title "AR1" ;
  dcterms:description "Source Code for UI for making a reservation" ;
  oslc_promcode:producedFor <http://example.com/pm/scopeitem/1010> ;
  oslc_promcode:targets <http://example.com/pm/measures/6010>, <http://example.com/pm/measures/6011> .
~~~~~

~~~~~{.example title="Response - creating an Artifact resource"}
HTTP/1.1 201 Created
Location: http://example.com/pm/artifacts/2010
Link: <http://www.w3.org/ns/ldp#Resource>; rel="type"
Content-Length: 0 
~~~~~

    
~~~~~{.example title="Request - creating a WorkItem resource"}
POST /pm/projects/100/workItemContainer HTTP/1.1
Host: example.com
Link: <http://www.w3.org/ns/ldp#Resource>; rel="type"
Content-Type: text/turtle

@prefix dcterms: <http://purl.org/dc/terms/> .
@prefix oslc_promcode: <http://open-services.net/ns/promcode#> .

<>
  a oslc_promcode:WorkItem ;
  dcterms:title "WI1" ;
  dcterms:description "Implement UI for making a reservation" ;
  oslc_promcode:plannedStartDate "2017-03-05T09:00:00Z" ;
  oslc_promcode:plannedEndDate "2017-03-31T18:00:00Z" ;
  oslc_promcode:requiredBy <http://example.com/pm/artifacts/2010> .
~~~~~

~~~~~{.example title="Response - creating a WorkItem resource"}
HTTP/1.1 201 Created
Location: http://example.com/pm/workitems/3010
Link: <http://www.w3.org/ns/ldp#Resource>; rel="type"
Content-Length: 0 
~~~~~

    
1.  The PROMCODE client adds `ScopeItem` resources, `WorkItem` resources, and `Artifact` resources as the values of `collects` property of `Plan` resource PN1 so that the supplier can retrieve the information on these resources from PN1.  

2.  The PROMCODE client submits an HTTP PUT request to update PN1.

~~~~~{.example title="Request - updating Plan resource PN1"}
PUT /pm/plans/200 HTTP/1.1
Host: example.com
Link: <http://www.w3.org/ns/ldp#Resource>; rel="type"
Content-Type: text/turtle
If-Match: W/'123456782'

@prefix dcterms: <http://purl.org/dc/terms/> .
@prefix oslc_promcode: <http://open-services.net/ns/promcode#> .

<http://example.com/pm/plans/200>
  a oslc_promcode:Plan ;
  dcterms:identifier "200" ;
  dcterms:title "PN1" ;
  oslc_promcode:belongsTo <http://example.com/pm/projects/100> ;
  oslc_promcode:collects <http://example.com/pm/scopeitems/1010>, <http://example.com/pm/scopeitems/1011>, 
  				<http://example.com/pm/artifacts/2010>, <http://example.com/pm/artifacts/2011>,
  				<http://example.com/pm/workitems/3010>, <http://example.com/pm/workitems/3011>,
  				<http://example.com/pm/workitems/3012>, <http://example.com/pm/workitems/3013> .
~~~~~

~~~~~{.example title="Response - updating Plan resource PN1"}
HTTP/1.1 204 No Content 
Link: <http://www.w3.org/ns/ldp#Resource>; rel="type" 
ETag: W/'123456783'
~~~~~

16. The acquirer notifies the supplier of the URL of PN1 for a review by the supplier.

#### Summary Sequence Diagram

The following sequence diagram summarizes Project Planning scenario:

<figure id="fig-project-planning">
<img src="img/project-planning-with-promcode.png" style="width:90%"/>
<figcaption>Project Planning</figcaption>
</figure>


### Project Start

This scenario illustrates how the PROMCODE services can be used for starting a project. 
The corresponding use case scenario is described in [](#project-start).

Project start is the first phase of the project execution and control use case.

#### Scenario

The first step of project start is to set the actual start date of `Project` resource PJ1.

1.  The acquirer sets the URL of PJ1 to the PROMCODE client.

2.  The PROMCODE client submits an HTTP GET request to the PROMCODE server and retrieves PJ1.

3.  The acquirer executes "Update a project" operation and sets the actual start date with the PROMCODE client.

4.  The PROMCODE client submits an HTTP PUT request to the PROMCODE server.

~~~~~{.example title="Request - updating Project resource PJ1"}
PUT http://example.com/pm/projects/100 HTTP/1.1
Host: example.com
Link: <http://www.w3.org/ns/ldp#Resource>; rel="type"
Content-Type: text/turtle
If-Match: W/'123456781'

@prefix dcterms: <http://purl.org/dc/terms/> .
@prefix oslc_promcode: <http://open-services.net/ns/promcode#> .
@prefix example: <http://example.com/ns/> .

<http://example.com/pm/projects/100>
  a oslc_promcode:Project ;
  dcterms:identifier "100" ;
  dcterms:title "PJ1" ;
  oslc_promcode:plannedStartDate "2017-03-01T00:00:00Z" ;
  oslc_promcode:plannedEndDate "2017-12-31T00:00:00Z" ;
  oslc_promcode:actualStartDate "2017-03-01T00:00:00Z" ;
  oslc_promcode:metricOfScopeItemSize <http://example.com/ns/metric#FunctionSize> ;
  oslc_promcode:unitOfScopeItemSize <http://example.com/ns/unit#FunctionPoint> ;
  example:planContainer <http://example.com/pm/projects/100/planContainer> ;
  example:reportContainer <http://example.com/pm/projects/100/reportContainer> ;
  example:scopeItemContainer <http://example.com/pm/projects/100/scopeItemContainer> ;
  example:workItemContainer <http://example.com/pm/projects/100/workItemContainer> ;
  example:artifactContainer <http://example.com/pm/projects/100/artifactContainer> ;
  example:measurementContainer <http://example.com/pm/projects/100/measurementContainer> ;
  example:measureContainer <http://example.com/pm/projects/100/measureContainer> ;
  example:riskContainer <http://example.com/pm/projects/100/riskContainer> ;
  example:issueContainer <http://example.com/pm/projects/100/issueContainer> ;
  example:riskCollectionContainer <http://example.com/pm/projects/100/riskCollectionContainer> ;
  example:issueCollectionContainer <http://example.com/pm/projects/100/issueCollectionContainer> .
~~~~~

~~~~~{.example title="Response - updating Project resource PJ1"}
HTTP/1.1 204 No Content 
Link: <http://www.w3.org/ns/ldp#Resource>; rel="type" 
ETag: W/'123456784'
~~~~~

5.  The acquirer notifies the supplier of the URL of PN1 to review it.

When the supplier receives the notification from the acquirer, the supplier reviews
`Plan` resource PN1 using PROMCODE client and starts its execution.

6.  The supplier sets the URL of PN1 to the PROMCODE client.

7.  The PROMCODE client submits an HTTP GET request to the PROMCODE server and retrieves PN1.

~~~~~{.example title="Request - retrieving Plan resource PN1"}
GET /pm/plans/200 HTTP/1.1
Host: example.com
Accept: text/turtle
~~~~~

~~~~~{.example title="Response - retrieving Plan resource PN1"}
HTTP/1.1 200 OK 
Content-Type: text/turtle; charset=UTF-8
Link: <http://www.w3.org/ns/ldp#Resource>; rel="type"
Allow: OPTIONS,HEAD,GET,PUT,PATCH,DELETE
Accept-Post: text/turtle, application/ld+json
Content-Length: 250
ETag: W/'123456783'

@prefix dcterms: <http://purl.org/dc/terms/> .
@prefix oslc_promcode: <http://open-services.net/ns/promcode#> .

<http://example.com/pm/plans/200>
  a oslc_promcode:Plan ;
  dcterms:identifier "200" ;
  dcterms:title "PN1" ;
  oslc_promcode:belongsTo <http://example.com/pm/projects/100> ;
  oslc_promcode:collects <http://example.com/pm/scopeitems/1010>, <http://example.com/pm/scopeitems/1011>,
  				<http://example.com/pm/artifacts/2010>, <http://example.com/pm/artifacts/2011>,
  				<http://example.com/pm/workitems/3010>, <http://example.com/pm/workitems/3011>,
  				<http://example.com/pm/workitems/3012>, <http://example.com/pm/workitems/3013> .
~~~~~

8.  The PROMCODE client submits an HTTP GET request to the PROMCODE server and retrieves `ScopeItem` resources for `Plan` resource PN1.

~~~~~{.example title="Request - retrieving a ScopeItem resource"}
GET /pm/scopeitems/1010 HTTP/1.1
Host: example.com
Accept: text/turtle
~~~~~

~~~~~{.example title="Response - retrieving a ScopeItem resource"}
HTTP/1.1 200 OK 
Content-Type: text/turtle; charset=UTF-8
Link: <http://www.w3.org/ns/ldp#Resource>; rel="type"
Allow: OPTIONS,HEAD,GET,PUT,PATCH,DELETE
Accept-Post: text/turtle, application/ld+json
Content-Length: 250
ETag: W/'123456785'

@prefix dcterms: <http://purl.org/dc/terms/> .
@prefix oslc_promcode: <http://open-services.net/ns/promcode#> .

<http://example.com/pm/scopeitems/1010>
  a oslc_promcode:ScopeItem ;
  dcterms:title "SI1" ;
  dcterms:description "UI for making a reservation" ;
  oslc_promcode:plannedSize "20" .
~~~~~

9.  The supplier reviews the plan PN1 and starts its execution.

#### Summary Sequence Diagram

The following sequence diagram summarizes Project Start scenario:

<figure id="fig-project-start">
<img src="img/project-start-with-promcode.png" style="width:90%"/>
<figcaption>Project Start</figcaption>
</figure>


### Status Reporting

This scenario illustrates how the PROMCODE services can be used in the
process of status reporting.
The corresponding use case scenario is described in [](#status-reporting).

#### Scenario

First, the supplier retrieves `Plan` resource PN1 and `ScopeItem` resources, `WorkItem` resources and `Artifact` resources that are collected in PN1.

1. The supplier inputs the URL of PN1 to the PROMCODE client.

2. The PROMCODE client submits an HTTP GET request to the PROMCODE server and retrieves PN1 and associated `Project` resource PJ1.

3. The PROMCODE client parses PN1 and obtains URLs of resources collected in PN1, i.e.,  `ScopeItem` resources, `WorkItem` resources and `Artifact` resources and `Measure`.

4. The PROMCODE client then submits a GET request to the PROMCODE server and retrieves the `ScopeItem` resources, `WorkItem`, resources, `Artifact` resources. 

5. The PROMCODE client parses the resources and displays them.

Next, the supplier selects resources, and collects them into a `Report` resource.

6. The supplier selects resources and executes "Create a report" operation on the PROMCODE client.

7. The PROMCODE client creates a content of the new `Report` resource with title "RP1" in RDF.

8. The PROMCODE client extracts the LDP container URL for the `Report` resource from PJ1, and submits an HTTP POST request to the container with the content created in step 7.

~~~~~{.example title="Request - creating a Report resource"}
POST /pm/projects/100/reportContainer HTTP/1.1
Host: example.com
Link: <http://www.w3.org/ns/ldp#Resource>; rel="type"
Content-Type: text/turtle

@prefix dcterms: <http://purl.org/dc/terms/> .
@prefix oslc_promcode: <http://open-services.net/ns/promcode#> .

<>
  a oslc_promcode:Report ;
  dcterms:title "RP1" ;
  dcterms:date "2017-03-15T18:00:00Z" ;
  oslc_promcode:belongsTo <http://example.com/pm/projects/100> ;
  oslc_promcode:collects <http://example.com/pm/scopeitems/1010>, <http://example.com/pm/scopeitems/1011>,
  				<http://example.com/pm/artifacts/2010>, <http://example.com/pm/artifacts/2011>,
  				<http://example.com/pm/workitems/3010>, <http://example.com/pm/workitems/3011>,
  				<http://example.com/pm/workitems/3012>, <http://example.com/pm/workitems/3013> .  
~~~~~

9. The PROMCODE server returns the URL of `Report` resource RP1.

~~~~~{.example title="Response - creating a Report resource"}
HTTP/1.1 201 Created
Location: http://example.com/pm/reports/300
Link: <http://www.w3.org/ns/ldp#Resource>; rel="type"
Content-Length: 0 
~~~~~

Next, the supplier updates `Report` resource RP1.

10. The supplier executes "Update a report" operation with the PROMCODE client.

11. The supplier updates the `ScopeItem` resources, `WorkItem` resources, and `Artifact` resources, and creates `Measurement` resources and `Measure` resources, based on the current status of the project.

12. The PROMCODE client creates a content of the new `Measure` resource in RDF with the update by the supplier.

13. The PROMCODE client extracts the LDP container URL for the `Measure` resource from `Project` resource PJ1, and submits
   HTTP POST request to the container with the content created in step 12.

~~~~~{.example title="Request - creating a Measure resource"}
POST /pm/projects/100/measureContainer HTTP/1.1
Host: example.com
Link: <http://www.w3.org/ns/ldp#Resource>; rel="type"
Content-Type: text/turtle

@prefix dcterms: <http://purl.org/dc/terms/> .
@prefix oslc_promcode: <http://open-services.net/ns/promcode#> .

<>
  a oslc_promcode:Measure ;
  dcterms:title "ME3" ;
  dcterms:description "Code size (kloc)" ;
  oslc_promcode:valueOfMeasure "15" ;
  oslc_promcode:metricOfMeasure <http://example.com/ns/metric#Sloc> ;
  oslc_promcode:unitOfMeasure <http://example.com/ns/unit#Loc> .
~~~~~

~~~~~{.example title="Response - creating a Measure resource"}
HTTP/1.1 201 Created
Location: http://example.com/pm/measures/6012
Link: <http://www.w3.org/ns/ldp#Resource>; rel="type"
Content-Length: 0 
~~~~~

14. The PROMCODE client creates a content of the new `Measurement` resource in RDF.

15. The PROMCODE client extracts the LDP container URL for the `Measurement` resource from `Project` resource PJ1, and submits
   HTTP POST request to the container with the content created in step 12.


~~~~~{.example title="Request - creating a Measurement resource"}
POST /pm/projects/100/measurementContainer HTTP/1.1
Host: example.com
Link: <http://www.w3.org/ns/ldp#Resource>; rel="type"
Content-Type: text/turtle

@prefix dcterms: <http://purl.org/dc/terms/> .
@prefix oslc_promcode: <http://open-services.net/ns/promcode#> .

<>
  a oslc_promcode:Measurement ;
  dcterms:date "2017-03-15T18:00:00Z" ;
  oslc_promcode:measures <http://example.com/pm/artifacts/2010> ;
  oslc_promcode:observes <http://example.com/pm/measures/6012> .
~~~~~

~~~~~{.example title="Response - creating a Measurement resource with Measure resources"}
HTTP/1.1 201 Created
Location: http://example.com/pm/measurements/5010
Link: <http://www.w3.org/ns/ldp#Resource>; rel="type"
Content-Length: 0 
~~~~~

16. The PROMCODE client submits an HTTP PUT request to the PROMCODE server to update `Report` resource RP1 to include the `Measurement` resource as well as to update other resources in the report. 


~~~~~{.example title="Report resource"}
@prefix dcterms: <http://purl.org/dc/terms/> .
@prefix oslc_promcode: <http://open-services.net/ns/promcode#> .

<http://example.com/pm/reports/300>
  a oslc_promcode:Report ;
  dcterms:identifier "300" ;
  dcterms:title "RP1" ;
  dcterms:date "2017-03-15T18:00:00Z" ;
  oslc_promcode:belongsTo <http://example.com/pm/projects/100> ;
  oslc_promcode:collects <http://example.com/pm/scopeitems/1010>, <http://example.com/pm/scopeitems/1011>,
  				<http://example.com/pm/artifacts/2010>, <http://example.com/pm/artifacts/2011>,
  				<http://example.com/pm/workitems/3010>, <http://example.com/pm/workitems/3011>,
  				<http://example.com/pm/workitems/3012>, <http://example.com/pm/workitems/3013> ;
  oslc_promcode:includes <http://example.com/pm/measurements/5010> .
  
~~~~~

~~~~~{.example title="ScopeItem resource"}
@prefix dcterms: <http://purl.org/dc/terms/> .
@prefix oslc_promcode: <http://open-services.net/ns/promcode#> .

<http://example.com/pm/scopeitems/1010>
  a oslc_promcode:ScopeItem ;
  dcterms:identifier "1010" ;
  dcterms:title "SI1" ;
  dcterms:description "UI for making a reservation" ;
  oslc_promcode:plannedSize "20" .
~~~~~

~~~~~{.example title="WorkItem resource"}
@prefix dcterms: <http://purl.org/dc/terms/> .
@prefix oslc_promcode: <http://open-services.net/ns/promcode#> .

<http://example.com/pm/workitems/3010>
  a oslc_promcode:WorkItem ;
  dcterms:identifier "3010" ;
  dcterms:title "WI1" ;
  dcterms:description "Implement UI for making a reservation" ;
  oslc_promcode:plannedStartDate "2017-03-05T09:00:00Z" ;
  oslc_promcode:actualStartDate "2017-03-05T09:00:00Z" ;
  oslc_promcode:plannedEndDate "2017-03-31T18:00:00Z" ;
  oslc_promcode:requiredBy <http://example.com/pm/artifacts/2010> .
~~~~~

17. The supplier notifies the acquirer of the URL of RP1.

Upon the notification, the acquirer starts reviewing the status of the project.

18. The acquirer gets the URL of RP1, then set it to the PROMCODE client.

19. The PROMCODE client submits an HTTP GET request to the PROMCODE server and retrieves RP1.

20. The PROMCODE client parses RP1 and gets the list of collected resources, i.e., `ScopeItem` resources, `WorkItem` resources and `Artifact` resources.

21. The PROMCODE client then submits an HTTP GET request to the PROMCODE server and retrieves the `ScopeItem` resources, `WorkItem` resources, `Artifact` resources, and `Measurement` resources.

22. The acquirer reviews the resources.

#### Summary Sequence Diagram

The following sequence diagram summarizes Status Reporting scenario:

<figure id="fig-status-reporting">
<img src="img/revised-status-reporting.png" style="width:90%; Height:auto"/>
<figcaption>Status Reporting</figcaption>
</figure>


###  Review and Actions for Scope Items

The corresponding use case scenario is described in [](#review-and-actions-for-scope-items).
This scenario doesn't have any interaction with systems. 


###  Review and Actions for Schedule Problems

The corresponding use case scenario is described in [](#review-and-actions-for-schedule-problems).
This scenario doesn't have any interaction with systems. 


### Review and Actions for Quality Problems

The corresponding use case scenario is described in [](#review-and-actions-for-quality-problems)
This scenario doesn't have any interaction with systems. 

### Risk Management

This scenario illustrates how the PROMCODE services can be used in the process of risk management.
The corresponding use case scenario is described in [](#risk-management)

#### Scenario

First the acquirer evaluates `Report` resource RP1 and finds possible risks.

1. The acquirer sets the URL of RP1 to PROMCODE client

2. The PROMCODE client submits an HTTP GET request to the PROMCODE server to retrieve RP1 and linked resources including `Project` resource PJ1, and `Plan` resource PN1.

3. The PROMCODE client parses RP1 and obtains the list of collected resources, i.e., `ScopeItem` resources, `WorkItem` resources and `Artifact` resources, `Measurement` resources included in RP1 and `Measure` resources linked from those resources.

4. The acquirer then reviews the resources and identifies risks. 

Next, the acquirer creates and registers a `RiskCollection` resource RC1 if it is not created yet.

5. The acquirer starts "Create a risk collection" operation on the PROMCODE client.

6. The PROMCODE client extracts the LDP container URL for the `RiskCollection` resource from PJ1.

7. The PROMCODE client creates the content of the new `RiskCollection` resource with title "RC1" in RDF, and submits an HTTP POST request 
   with the content to the container.

~~~~~{.example title="Request - creating a RiskCollection resource"}
POST /pm/projects/100/riskCollectionContainer HTTP/1.1
Host: example.com
Link: <http://www.w3.org/ns/ldp#Resource>; rel="type"
Content-Type: text/turtle

@prefix dcterms: <http://purl.org/dc/terms/> .
@prefix oslc_promcode: <http://open-services.net/ns/promcode#> .

<>
  a oslc_promcode:RiskCollection ;
  dcterms:title "RC1" ;
  oslc_promcode:belongsTo <http://example.com/pm/projects/100> .
~~~~~

8. The PROMCODE server returns the URL of `RiskCollection` RC1 to the PROMCODE client.

~~~~~{.example title="Response - creating a RiskCollection resource"}
HTTP/1.1 201 Created
Location:http://example.com/pm/riskcollections/800
Link: <http://www.w3.org/ns/ldp#Resource>; rel="type"
Content-Length: 0 
~~~~~

9. The PROMCODE client displays the URL of `RiskCollection` RC1.

The acquirer notifies the supplier of the URL of `RiskCollection` resource RC1, and asks the supplier to register the risks.

10. The acquirer notifies the supplier of the URL of RC1.

The supplier obtains the risks and then creates `Risk` resources and registers them into `RiskCollection` resource RC1.

11. The supplier sets the URL of RC1 to the PROMCODE client.

12. The supplier executes "Create a risk" operation on the PROMCODE client.

13. The PROMCODE client creates a content of the new `Risk` resource with title "RS1" in RDF.

14. The PROMCODE client extracts the LDP container URL for the `Risk` resource from `Project` resource PJ1, and submits an HTTP POST request 
    with RS1 to the container.

~~~~~{.example title="Request - creating a Risk resource"}
POST /pm/projects/100/riskContainer HTTP/1.1
Host: example.com
Link: <http://www.w3.org/ns/ldp#Resource>; rel="type"
Content-Type: text/turtle

@prefix dcterms: <http://purl.org/dc/terms/> .
@prefix oslc_promcode: <http://open-services.net/ns/promcode#> .

<>
  a oslc_promcode:Risk ;
  dcterms:title "RS1" ;
  dcterms:description "Work load for UI for making a reservation may exceed estimation" ;
  oslc_promcode:raisedDate "2017-03-15T20:00:00Z" ;
  oslc_promcode:identifiedFor <http://example.com/pm/scopeitem/1010> ;
  oslc_promcode:stateOfRisk <http://example.com/ns/status#open> .
~~~~~

15. The PROMCODE server returns the URL of RS1 to the PROMCODE client.

~~~~~{.example title="Response - creating a Risk resource"}
HTTP/1.1 201 Created
Location:http://example.com/pm/risks/8000
Link: <http://www.w3.org/ns/ldp#Resource>; rel="type"
Content-Length: 0 
~~~~~

16. The PROMCODE client submits an HTTP PUT request to the PROMCODE server to update `RiskCollection` resource RC1 to include `Risk` resource RS1.

~~~~~{.example title="Request - updating a RiskCollection resource"}
PUT http://example.com/pm/riskcollections/800 HTTP/1.1
Host: example.com
Link: <http://www.w3.org/ns/ldp#Resource>; rel="type"
Content-Type: text/turtle
If-Match: W/'123456786'

@prefix dcterms: <http://purl.org/dc/terms/> .
@prefix oslc_promcode: <http://open-services.net/ns/promcode#> .

<http://example.com/pm/riskcollections/800>
  a oslc_promcode:RiskCollection ;
  dcterms:identifier "800" ;
  dcterms:title "RC1" ;
  oslc_promcode:belongsTo <http://example.com/pm/projects/100> ;
  oslc_promcode:collects <http://example.com/pm/risks/8000> .
~~~~~

~~~~~{.example title="Response - updating a RiskCollection resource"}
HTTP/1.1 204 No Content 
Link: <http://www.w3.org/ns/ldp#Resource>; rel="type" 
ETag: W/'123456787'
~~~~~

17. The supplier repeats the steps from 11 to 16 for each risk identified. When all `Risk` resources are created and registered to RC1, the supplier notifies the acquirer that RC1 is updated.

The acquirer reviews `Risk` resources in the `RiskCollection` resource RC1 and creates a new `Issue` resource if necessary.

18. The acquirer sets the URL of RC1 to the PROMCODE client.

19. The PROMCODE client submits an HTTP GET request to the PROMCODE server, and retrieves RC1.

20. The PROMCODE server returns RC1 to the PROMCODE client.

21. The acquirer selects RS1 on the PROMCODE client.

22. The PROMCODE client submits an HTTP GET request to the PROMCODE server, and retrieves RS1.

23. The PROMCODE server returns RS1 to the PROMCODE client.

24. The acquire reviews RS1 and creates a risk mitigation plan.

25. One of the actions of the plan can be to raise an issue. In that case, the acquirer can create a new `Issue` resource by following the steps of Issue Management scenario.

26. If the risk is resolved and no longer needed, the acquirer closes `Risk` RS1 by executing "Close a risk" operation on the PROMCODE client.

27. In that case, the PROMCODE client submits an HTTP PUT request to the PROMCODE server to update the `stateOfRisk` property of RS1.

~~~~~{.example title="The content of Risk resource RS1"}
@prefix dcterms: <http://purl.org/dc/terms/> .
@prefix oslc_promcode: <http://open-services.net/ns/promcode#> .

<http://example.com/pm/risks/8000>
  a oslc_promcode:Risk ;
  dcterms:identifier "8000" ;
  dcterms:title "RS1" ;
  dcterms:description "Work load for UI for making a reservation may exceed estimation" ;
  oslc_promcode:raisedDate "2017-03-15T20:00:00Z" ;
  oslc_promcode:identifiedFor <http://example.com/pm/scopeitem/1010> ;
  oslc_promcode:stateOfRisk <http://example.com/ns/status#closed> .
~~~~~

28. The PROMCODE server returns the closed RS1 to the PROMCODE client.

29. Repeat steps from 21 to 28 for each `Risk` resource RSi.

#### Summary Sequence Diagram

The following sequence diagram summarizes Risk Management scenario:

<figure id="fig-risk-management">
<img src="img/risk-management.png" style="width:90%"/>
<figcaption>Risk Management</figcaption>
</figure>

### Issue Management

This scenario illustrates how the PROMCODE services can be used in the process of issue management.
The corresponding use case scenario is described in [](#issue-management)

#### Scenario

First, the acquirer registers an `IssueCollection` resource.

1.  The acquirer executes "Create an issue collection" operation on the PROMCODE client if the `IssueCollection` resource has not been created yet.

2.  The PROMCODE client creates a content of the new `IssueCollection` resource with title "IC1" in RDF.

3.  The PROMCODE client extracts the LDP container URL for the `IssueCollection` resource from `Project` resource PJ1, and 
    submits an HTTP POST request with the content created in step 2 to the container.

~~~~~{.example title="Request - creating an IssueCollection resource"}
POST /pm/projects/100/issueCollectionContainer HTTP/1.1
Host: example.com
Link: <http://www.w3.org/ns/ldp#Resource>; rel="type"
Content-Type: text/turtle

@prefix dcterms: <http://purl.org/dc/terms/> .
@prefix oslc_promcode: <http://open-services.net/ns/promcode#> .

<>
  a oslc_promcode:IssueCollection ;
  dcterms:title "IC1" ;
  oslc_promcode:belongsTo <http://example.com/pm/projects/100> .
~~~~~

4.  The PROMCODE server returns the URL of `IssueCollection` resource IC1 to the PROMCODE client.

~~~~~{.example title="Response - creating an IssueCollection resource"}
HTTP/1.1 201 Created
Location:http://example.com/pm/issuecollections/710
Link: <http://www.w3.org/ns/ldp#Resource>; rel="type"
Content-Length: 0 
~~~~~

5.  The PROMCODE client displays the URL of IC1.

6.  The acquirer notifies the supplier of the URL of IC1.

If the supplier already identified issues during the project execution, then registers `Issue` resources in `IssueCollection` resource IC1.

7.  The supplier sets the URL of IC1 to the PROMCODE client.

8.  The supplier executes "Create an issue" operation for each identified issue on the PROMCODE client.

9.  The PROMCODE client creates a content of the new `Issue` resource with title "IS1" in RDF.

10.  The PROMCODE client extracts the LDP container URL for the `Issue` resource from `Project` resource PJ1, and submits an HTTP POST request  to the container with the content created in step 9.

~~~~~{.example title="Request - creating an Issue resource"}
POST /pm/projects/100/issueContainer HTTP/1.1
Host: example.com
Link: <http://www.w3.org/ns/ldp#Resource>; rel="type"
Content-Type: text/turtle

@prefix dcterms: <http://purl.org/dc/terms/> .
@prefix oslc_promcode: <http://open-services.net/ns/promcode#> .

<>
  a oslc_promcode:Issue ;
  dcterms:title "IS1" ;
  dcterms:description "Estimation for UI for making a reservation needs to be updated" ;
  oslc_promcode:raisedDate "2017-03-16T17:00:00Z" ;
  oslc_promcode:raisedBy <http://example.com/pm/scopeitem/1010> ;
  oslc_promcode:stateOfIssue <http://example.com/ns/status#open> .
~~~~~

1.   The PROMCODE server returns the URL of `Issue` resource IS1 to the PROMCODE client.

~~~~~{.example title="Response - creating an Issue resource"}
HTTP/1.1 201 Created
Location:http://example.com/pm/issues/7010
Link: <http://www.w3.org/ns/ldp#Resource>; rel="type"
Content-Length: 0 
~~~~~

1.   The PROMCODE client submits an HTTP PUT request to the PROMCODE server to update `IssueCollection` resource IC1 to include the `Issue` resource IS1.

~~~~~{.example title="Request - updating an IssueCollection resource"}
PUT http://example.com/pm/issuecollections/710 HTTP/1.1
Host: example.com
Link: <http://www.w3.org/ns/ldp#Resource>; rel="type"
Content-Type: text/turtle
If-Match: W/'123456788'

@prefix dcterms: <http://purl.org/dc/terms/> .
@prefix oslc_promcode: <http://open-services.net/ns/promcode#> .

<http://example.com/pm/issuecollections/710>
  a oslc_promcode:IssueCollection ;
  dcterms:identifier "710" ;
  dcterms:title "IC1" ;
  oslc_promcode:belongsTo <http://example.com/pm/projects/100> ;
  oslc_promcode:collects <http://example.com/pm/issues/7010> .
~~~~~

~~~~~{.example title="Response - updating an IssueCollection resource"}
HTTP/1.1 204 No Content 
Link: <http://www.w3.org/ns/ldp#Resource>; rel="type" 
ETag: W/'123456789'
~~~~~

1.   The supplier repeats steps from 8 to 12 for each newly identified issue to create `Issue` resource and register it into IC1. When all new issues are handled, the supplier notifies the acquirer that IC1 is updated.

The acquirer reviews `Issue` resources in the `IssueCollection` resource IC1. If it determines that a plan change is needed, the plan change scenario is triggered. 

1.   The acquirer sets the URL of IC1 to get the resource to the PROMCODE client.

2.   The PROMCODE client submits an HTTP GET request to the PROMCODE server, and retrieves IC1.

3.   The PROMCODE server returns IC1 to the PROMCODE client.

4.   The PROMCODE client displays IC1.

5.   The acquirer selects `Issue` resource IS1 on the PROMCODE client.

6.   The PROMCODE client submits an HTTP GET request to the PROMCODE server, and retrieves IS1.

7.   The PROMCODE server returns IS1 to the PROMCODE client.

8.   The acquire reviews IS1.

9.   The acquire creates an issue management plan to address IS1. In some cases, it may result in the plan change, triggering the execution of the Plan Change scenario. 

10.  If IS1 is resolved and is no longer necessary to keep it in the issue management process, the acquirer can execute "Close an issue" operation on the PROMCODE client.

11.  In that case, the PROMCODE client changes the `stateOfIssue` property of IS1 to "Closed", and submits an HTTP PUT request to the PROMCODE server.

~~~~~{.example title="The content of Issue resource IS1"}
@prefix dcterms: <http://purl.org/dc/terms/> .
@prefix oslc_promcode: <http://open-services.net/ns/promcode#> .

<http://example.com/pm/issues/7010>
  a oslc_promcode:Issue ;
  dcterms:identifier "7010" ;
  dcterms:title "IS1" ;
  dcterms:description "Estimation for UI for making a reservation needs to be updated" ;
  oslc_promcode:raisedDate "2017-03-16T17:00:00Z" ;
  oslc_promcode:raisedBy <http://example.com/pm/scopeitem/1010> ;
  oslc_promcode:stateOfIssue <http://example.com/ns/status#closed> .
~~~~~

25.	The PROMCODE server returns the closed `Issue` resource IS1 to the PROMCODE client.

1.    The acquirer repeats the steps from 18 to 25 for each `Issue` resource ISi.

#### Summary Sequence Diagram

The following sequence diagram summarizes Issue Management scenario:

<figure id="fig-issue-management">
<img src="img/issue-management.png" style="width:90%"/>
<figcaption>Issue Management</figcaption>
</figure>


### Plan Change

This scenario illustrates how the PROMCODE services can be used in the process of the plan change.
The corresponding use case scenario is described in [](#plan-change).

The PROMCODE specification does not specify how changes on resources are implemented. However, implementation on how changes on resources are made is needed to understand the details of the sequence of steps. Therefore, the following rules are used in the appendix. 

1.  When there is a change on the content of a resource for any resource except a `Plan` resource and a `Measure` resource, the content of the original resource is replaced with a new content. When this is done, the description property of the resource is updated to include the information on the change such as what property is changed, the old value and the new value with the change, and the date and time of the change.

2. When there is a need to do plan change, a new Plan resource is created with its description property containing the information on the details of the plan change from a current Plan resource to the new Plan resource. 
Therefore, the content of a current Plan resource is never modified. 
A change of a plan may involve a change on the content of resources that are linked from the current `Plan` resource. In that case, a new `Plan` resource should include the information on the change in its description property.  The reason for treating `Plan` resources uniquely is because it is easier to keep all the plans managed this way with capability of recovering the content of an old plan. For `Measure` resources, the Appendix decided to treat them similarly to Decimal resources.


Alternatively, changes of resources can be modeled more systematically using [[OSLC-ConfigM]]. In the Appendix, however, a simple and tactical implementation is used as described above to avoid adding complexity of the systematic framework to the description of the scenario .


#### Scenario

First, the acquirer obtains `Plan` resource PN1 and collected resources, i.e.,  `ScopeItem`, `WorkItem` and `Artifact` resources.

1.  The acquirer inputs the URL of PN1 to PROMCODE client.

2.  The PROMCODE client submits an HTTP GET request to the PROMCODE server and retrieves PN1 and associated `Project` resource PJ1.

3.  The PROMCODE client parses PN1 and gets the list of collected resources, i.e., `ScopeItem` resources, `WorkItem` resources and `Artifact` resources.

4.  The PROMCODE client then submits an HTTP GET request to the PROMCODE server and retrieve the `ScopeItem` resources, the `WorkItem` resources, and the `Artifact` resources.  

Next, the acquirer updates the `ScopeItem` resources, `WorkItem` resources, `Artifact` resources and `Measure` resources for the change of plan. In some cases, it may need to change some properties of the project PJ1 such as `plannedEndDate`. In the example to follow, a simple case is considered where the change is only on `target` property of an `Artifact` resource.

5.  The acquirer updates the resources on PROMCODE client.

Next, the acquirer publishes the `Plan` resource to the PROMCODE server.

6.  The acquirer executes "Update a plan" operation on the PROMCODE client.

7.  The PROMCODE client submits an HTTP POST request to the PROMCODE server to create a `Measure` resource with new target value of code size. 

~~~~~{.example title="The content of the Measure resource"}
@prefix dcterms: <http://purl.org/dc/terms/> .
@prefix oslc_promcode: <http://open-services.net/ns/promcode#> .

<>
  a oslc_promcode:Measure ;
  dcterms:title "ME10" ;
  dcterms:description "Code size (kloc)" ;
  oslc_promcode:valueOfMeasure "15" ;
  oslc_promcode:metricOfMeasure <http://example.com/ns/metric#Sloc> ;
  oslc_promcode:unitOfMeasure <http://example.com/ns/unit#Loc> .
~~~~~

~~~~~{.example title="Response - creating a Measure resource"}
HTTP/1.1 201 Created 
Location: http://example.com/pm/measures/6013
Link: <http://www.w3.org/ns/ldp#Resource>; rel="type"
Content-Length: 0 
~~~~~

8.  The PROMCODE client submits an HTTP PUT request to the PROMCODE server to update an `Artifact` resource with new target value of code size. 

~~~~~{.example title="The content of the Artifact resource"}
@prefix dcterms: <http://purl.org/dc/terms/> .
@prefix oslc_promcode: <http://open-services.net/ns/promcode#> .

<http://example.com/pm/artifacts/2010>
  a oslc_promcode:Artifact ;
  dcterms:title "AR1" ;
  dcterms:description "Source Code for UI for making a reservation. Updated one of targets from http://example.com/pm/measures/6010 
to http://example.com/pm/measures/6013 on XX/XX/XX" ;
  oslc_promcode:producedFor <http://example.com/pm/scopeitem/1010> ;
  oslc_promcode:targets <http://example.com/pm/measures/6013>, <http://example.com/pm/measures/6011> .
~~~~~

~~~~~{.example title="Response - updating an Artifact resource"}
HTTP/1.1 204 No Content 
Link: <http://www.w3.org/ns/ldp#Resource>; rel="type" 
ETag: W/'123456791'
~~~~~

9.  The PROMCODE client creates a content of the new `Plan` resource with title "PN2" in RDF.

10.  The PROMCODE client extracts the LDP container URL for the `Plan` resource from `Project` resource PJ1, and submits an HTTP POST request with the content
     created in step 9 to the container.

~~~~~{.example title="Request - creating an updated Plan resource"}
POST /pm/projects/100/planContainer HTTP/1.1
Host: example.com
Link: <http://www.w3.org/ns/ldp#Resource>; rel="type"
Content-Type: text/turtle

@prefix dcterms: <http://purl.org/dc/terms/> .
@prefix oslc_promcode: <http://open-services.net/ns/promcode#> .

<>
  a oslc_promcode:Plan ;
  dcterms:title "PN2" ;
  dcterms:description "Plan PN2 is a revised plan of http://example/pm/plans/200 with the change of one of targets of Artifact http://example.com/pm/artifacts/2010
 from http://example.com/pm/measures/6010 to http://example.com/pm/measures/6013 on XX/XX/XX" ;
  oslc_promcode:belongsTo <http://example.com/pm/projects/100> ;
  oslc_promcode:collects <http://example.com/pm/scopeitems/1010>, <http://example.com/pm/scopeitems/1011>, 
  				<http://example.com/pm/artifacts/2010>, <http://example.com/pm/artifacts/2011>,
  				<http://example.com/pm/workitems/3010>, <http://example.com/pm/workitems/3011>,
  				<http://example.com/pm/workitems/3012>, <http://example.com/pm/workitems/3013> .
~~~~~


11.  The PROMCODE server returns the URL of `Plan` resource PN2.

~~~~~{.example title="Response - creating an updated Plan resource"}
HTTP/1.1 201 Created
Location: http://example.com/pm/plans/201
Link: <http://www.w3.org/ns/ldp#Resource>; rel="type"
Content-Length: 0 
~~~~~

12.  The PROMCODE client displays the URL of `Plan` resource PN2 so that the acquirer can get the URL.

13.  Now a new `Plan` resource PN2 is created and is ready for review by the supplier. The acquirer notifies the supplier of the URL of PN2.

Upon the notification, the supplier starts reviewing the change of the plan.

14.  The supplier sets the URL of PN2 to the PROMCODE client.

15.  The PROMCODE client submits an HTTP GET request to the PROMCODE server and retrieves PN2. 

16.  The PROMCODE client parses PN2 and gets the list of collected resources, i.e., `ScopeItem` resources, `WorkItem` resources and `Artifact` resources.

17.  The PROMCODE client then submits an HTTP GET request to the PROMCODE server and retrieves the `ScopeItem` resources, the `WorkItem` resources and the `Artifact` resources. 

18.  The supplier reviews the resources.

19.  The supplier notifies the acquirer of the result of the review.

If necessary, the acquirer further updates the plan by going through the scenario again.

#### Summary Sequence Diagram

The following sequence diagram summarizes Plan Change scenario:

<figure id="fig-plan-change">
<img src="img/plan-change-with-promcode.png" style="width:90%"/>
<figcaption>Plan Change</figcaption>
</figure>

###  Project Closing

This scenario illustrates how the PROMCODE 1services can be used in the process of project closing.
The corresponding use case is described in [](#project-closing).

#### Scenario

1.  The supplier sets URL of `Project` resource PJ1 to the PROMCODE client.

2.  The PROMCODE client submits an HTTP GET request to the PROMCODE server and retrieves PJ1.

3.  The supplier executes "Update a project" operation and sets the actual end date and the actual size of the project with the PROMCODE client.

4.  The PROMCODE client submits an HTTP PUT request to the PROMCODE server.

5.  The supplier notifies the acquirer of the URL of PJ1.

6.  The acquirer sets the URL of PJ1 to PROMCODE client.

7.  The PROMCODE client submits an HTTP GET request to the PROMCODE server and retrieves PJ1.

8.  The acquirer confirms the actual end date and the actual size.

#Change History{.informative .appendix}

Below is a summary of some of the changes in this draft.

 - 2017-12-08 Working Draft was newly created

#Acknowledgments{.informative .appendix}

The PROMCODE TC would like to thank the members of the PROMCODE Consortium for their constructive discussions during the development of the specification. Thanks also go to Arthur Ryman and Kazuhiko Funakoshi who helped in creating technical content at an early stage of the project. 

