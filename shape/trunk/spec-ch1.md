<section id='abstract'>
Defines the overall approach to PROMCODE (PROject Management of COntracted DElivery) based on the Open Services for Lifecycle Collaboration (OSLC) Core 3.0 [[!OSLCCore3]] Specification. 
PROMCODE specification constitutes the approach outlined in this document and interface definitions referenced in other documents.
</section>

<section id='sotd'></section>
<section id='toc'></section>

# Introduction{.informative}
## Background and Motivation

Global software delivery is commonplace today. 
With ever increasing competitiveness, such as faster delivery, competitive cost, and better quality, it is becoming common for software delivery to be done by collaboration of multiple organizations. 
Effective collaboration between the multiple organizations requires activities to be managed and data to be shared across organizational boundaries. 
The management of software delivery can be highly challenging due to the diversity of the development processes, methods, tools and platforms used by organizations participating in the project [[SPMC]]. 
As a result, both the data to be shared and the management used are usually unique to each organization. 
Typically, manual operations are performed in exchanging proprietary management data and in coordinating activities, resulting in inefficient, error-prone and inflexible operations. 
As the number of organizations involved in a software delivery increases, the need for more systematic and open standards-based data sharing and coordination becomes critical. 
PROMCODE (PROject Management of COntracted DElivery) is an open specification for exchanging project management data across organizational boundaries [[PROMCODE13]]. 
PROMCODE leverages OSLC Core specification [[OSLCCore3]] and defines a common interface specification as an abstraction of data exchanged in many real projects [[PROMCODE14]]. 

## Goal and Solution Framework

The PROMCODE specification is intended to provide a common interface to exchange the management data across the organizational boundaries. 
Figure 1 illustrates a generic model of collaborative software development. 
A set of organizations, including *A, B<sub>1</sub>, …, B<sub>n</sub>, C<sub>1,1</sub>, …, C<sub>1,m</sub>, …,C<sub>n,m</sub>,* are working together to deliver a software system. Each organization employs own management process, tools and data model. Therefore, we assume the schema of management data and its management tool of each organization is different.
As a generic collaboration model, two roles are assumed between any two organizations working together, that is, acquirer and supplier. 
The goal of PROMCODE specification is to provide an open standard interface to exchange the management data between an acquirer and a supplier. In many real situations, each organization uses its own management data schema and management tools.

<figure id="fig-collaborative-software-development">
<img src="img/CollaborativeSoftwareDevelopment.png" width="60%"/>
<figcaption>Collaborative Software Development</figcaption>
</figure>

To meet the goal, the PROMCODE specification defines a solution framework of two layers as illustrated in Figure 2. It is a big picture of how to use the PROMCODE Domain Model and PROMCODE Resource Definition in the exchange of project management data. 
The left-hand column represents the project management space and right-hand column does the corresponding OSLC Resource Definition in RDF [[!rdf11-concepts]]. The upper layer is the PROMCODE specification and the lower layer is the concrete data for a specific project.
The PROMCODE Domain Model is an abstract definition of the structure of the project management data to be exchanged. The Domain Model is derived from common knowledge of project management [[PMBOK5]] and practice of contracted delivery of software and systems [[PROMCODE13]],[[PROMCODE14]].
The PROMCODE Resource Definition is a representation of the PROMCODE Domain Model in terms of OSLC Resource Definition in RDF.
For a specific project, the PROMCODE Domain Model is specialized to the Project-Specific Data Model, which extends the PROMCODE Domain Model, if necessary. 	
Similarly, the PROMCODE Resource Definition is specialized to the Project-Specific Resource Definition for a specific project.
By this framework, different data in the different project management tools can be exchanged through the Project-Specific Resource Definition.

<figure id="fig-solution-framework">
<img src="img/PROMCODESolutionFramework.png" width="60%"/>
<figcaption>PROMCODE Solution Framework</figcaption>
</figure>

