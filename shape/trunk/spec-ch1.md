<section id='abstract'>
Defines the overall approach to PROMCODE (PROject Management of Contracted Delivery) based on the Open Services for Lifecycle Collaboration (OSLC) Core 3.0 [[OSLCCore3]] and W3C Linked Data Platform [[LDP]] Specifications. 
PROMCODE specification constitutes the approach outlined in this document and interface definitions referenced in other documents.
</section>

<section id='sotd'></section>
<section id='toc'></section>

# Introduction{.informative}
## Background and Motivation

Global software delivery is commonplace today. 
With ever increasing competitiveness, such as faster delivery, competitive cost, and skill availability, it is becoming common for software delivery to be done by collaboration of multiple organizations. 
Effective collaboration between the multiple organizations require activities to be managed and data to be shared across organizational boundaries. 
The management of software delivery can be highly challenging due to the diversity of the development process, method, tools and platforms used by organizations participating in the project [[SPMC]]. 
As a result, both the information shared and the management used are usually unique to each organization. 
Typically, manual operations are performed in exchanging proprietary information and in coordinating activities; resulting in inefficient, error-prone and inflexible operations. 
As the number of organizations involved in software delivery increases, the need for more systematic and open standards-based information sharing and coordination becomes critical. 
PROMCODE (PROject Management of Contracted Delivery) is an open specification for exchanging project management data across organizational boundaries [[PROMCODE13]]. 
PROMCODE leverages OSLC specifications [[OSLCCore3]] and defines a set of interface specifications as abstraction of data exchanged in many real projects [[PROMCODE14]]. 

## Problem and Solution Framework

PROMCODE is intended to provide a common interface to exchange the management data across the organizational boundaries. 
Figure 1 illustrates a generic model of collaborative software development. 
A set of organizations, including A, B1, …, Bn, C11, …, C1m, …Cnm, are working together to deliver a software system. 
We assume two roles between any two organizations working together, that is, acquirer and supplier. 
The goal of PROMCODE specification is to provide an open standard interface to exchange the management data between acquirer and supplier. 
Therefore, we only use the role of acquirer and supplier throughout this specification. 
Here, we assume the schema of management data and its management tool of each organization is different. 

<figure id="fig-collaborative-software-development">
<img src="img/CollaborativeSoftwareDevelopment.png" width="80%"/>
<figcaption>Collaborative Software Development</figcaption>
</figure>

