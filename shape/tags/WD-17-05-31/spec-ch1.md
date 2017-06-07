<section id='abstract'>
Defines the overall approach to PROMCODE (PROject Management of Contracted Delivery) based on the Open Services for Lifecycle Collaboration (OSLC) Core 3.0 [[OSLCCore3]] and W3C Linked Data Platform [[LDP]] Specifications. 
PROMCODE specification constitutes the approach outlined in this document and interface definitions referenced in other documents.
</section>

<section id='sotd'></section>
<section id='toc'></section>

# Introduction{.informative}
## Background and Motivation

Global software delivery is commonplace today. 
With ever increasing competitiveness, such as faster delivery, competitive cost, and better quality, it is becoming common for software delivery to be done by collaboration of multiple organizations. 
Effective collaboration between the multiple organizations require activities to be managed and data to be shared across organizational boundaries. 
The management of software delivery can be highly challenging due to the diversity of the development process, method, tools and platforms used by organizations participating in the project [[SPMC]]. 
As a result, both the data to be shared and the management used are usually unique to each organization. 
Typically, manual operations are performed in exchanging proprietary management data and in coordinating activities; resulting in inefficient, error-prone and inflexible operations. 
As the number of organizations involved in a software delivery increases, the need for more systematic and open standards-based data sharing and coordination becomes critical. 
PROMCODE (PROject Management of Contracted Delivery) is an open specification for exchanging project management data across organizational boundaries [[PROMCODE13]]. 
PROMCODE leverages OSLC specifications [[OSLCCore3]] and defines a set of interface specifications as abstraction of data exchanged in many real projects [[PROMCODE14]]. 

## Goal and Solution Framework

The PROMCODE specification is intended to provide a common interface to exchange the management data across the organizational boundaries. 
Figure 1 illustrates a generic model of collaborative software development. 
A set of organizations, including A, B1, …, Bn, C11, …, C1m, …Cnm, are working together to deliver a software system. 
We assume two roles between any two organizations working together, that is, acquirer and supplier. 
The goal of PROMCODE specification is to provide an open standard interface to exchange the management data between acquirer and supplier. 
Therefore, we only use the role of acquirer and supplier throughout this specification. 
Here, we assume the schema of management data and its management tool of each organization is different. 

<figure id="fig-collaborative-software-development">
<img src="img/CollaborativeSoftwareDevelopment.png" width="60%"/>
<figcaption>Collaborative Software Development</figcaption>
</figure>

To meet the goal, the PROMCODE specification defines the solution framework of two layers as illustrated in Figure 2. It is a big picture how to use the PROMCODE Domain Model and Resource Definition in the exchange of project management data. 
The left hand column represents the project management space and right hand column does the corresponding OSLC Resource Definition in RDF. The upper layer is the PROMCODE specification and the lower layer is the concrete data for a specific project.
The PROMCODE Domain Model is an abstract definition of the structure of the project management data to be exchanged. The Domain Model is derived from common knowledge of project management [PMBOK5] and practice of contracted delivery of software and systems [PROMCODE13, PROMCODE14].
The PROMCODE Resource Definition defines the data schema of the Domain Model entity in terms of OSLC Resource Definition in RDF. 
For a specific project, the PROMCODE Domain Model is specialized to the project-specific data model, which extends the PROMCODE Domain Model, if necessary. Different team or organization may use different instances of the project-specific data model, such as spreadsheet and project-specific PM tool data.
Similarly, the PROMCODE Resource Definition is specialized to the project-specific resource definition for a specific project. The instance of the project-specific resource definition, project-specific resource instance, is transformed to/from multiple different project specific data instances. 
By this framework, different data in the different project management tools can be exchanged through the project-specific resource instance.

<figure id="fig-solution-framework">
<img src="img/PROMCODESolutionFramework.png" width="60%"/>
<figcaption>PROMCODE Solution Framework</figcaption>
</figure>

