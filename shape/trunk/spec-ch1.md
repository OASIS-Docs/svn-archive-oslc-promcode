
 <br><dt class="loc-heading">Additional documents:</dt>

This specification is one component of a Work Product that also includes:

* OSLC PROMCODE Version 1.0. Part 1: Specification (this document)<a href="https://tools.oasis-open.org/version-control/browse/wsvn/oslc-promcode/shape/trunk/spec.html"> https://tools.oasis-open.org/version-control/browse/wsvn/oslc-promcode/shape/trunk/spec.html </a>
* OSLC PROMCODE Version 1.0. Part 2: Vocabulary <a href="https://tools.oasis-open.org/version-control/browse/wsvn/oslc-promcode/shape/trunk/vocab.html"> https://tools.oasis-open.org/version-control/browse/wsvn/oslc-promcode/shape/trunk/vocab.html </a>
* OSLC PROMCODE Version 1.0. Part 3: Constraints <a href="https://tools.oasis-open.org/version-control/browse/wsvn/oslc-promcode/shape/trunk/shape.html"> https://tools.oasis-open.org/version-control/browse/wsvn/oslc-promcode/shape/trunk/shape.html </a>
* OSLC PROMCODE Version 1.0. Part 4: Machine Readable Vocabulary Terms <a href="https://tools.oasis-open.org/version-control/browse/wsvn/oslc-promcode/shape/trunk/promcode-vocab.ttl"> https://tools.oasis-open.org/version-control/browse/wsvn/oslc-promcode/shape/trunk/promcode-vocab.ttl </a>
* OSLC PROMCODE Version 1.0. Part 5: Machine Readable Constraints <a href="https://tools.oasis-open.org/version-control/browse/wsvn/oslc-promcode/shape/trunk/promcode-shapes.ttl"> https://tools.oasis-open.org/version-control/browse/wsvn/oslc-promcode/shape/trunk/promcode-shapes.ttl </a>
 


<p> There is an informative document that shows how PROMCODE model can be used in a typical contract software delivery. The document describes typical project management activities using use cases and use case scenarios of the OASIS PROMCODE model. It also describes detailed flow of activities. The document is titled  "OSLC PROMCODE: Use case, Scenarios and System Flows of a Sample Implementation", and can be accessed at <a href=http://tools.oasis-open.org/version-control/browse/wsvn/oslc-promcode/shape/trunk/usecase.html>http://tools.oasis-open.org/version-control/browse/wsvn/oslc-promcode/shape/trunk/usecase.html</a>.
</p>


<section id='abstract'>
Defines the overall approach to PROMCODE (PROject Management of COntracted DElivery) based on the Open Services for Lifecycle Collaboration (OSLC) Core 3.0 [[!OSLCCore3]] Specification. 
PROMCODE specification constitutes the approach outlined in this document and interface definitions referenced in other documents.

</section>


<section id='sotd'></section>
<section id='toc'></section>

# Introduction{.informative}
## Background and Motivation

Global software delivery is commonplace today. 
With ever increasing pressure on the delivery of software projects for faster delivery, lower cost, and improved quality, it is becoming common for software delivery to be performed with collaboration of multiple organizations. 
Effective collaboration between multiple organizations requires activities to be managed and data to be shared across organizational boundaries. 
The management of software delivery can be highly challenging due to the diversity of the development processes, methods, tools and platforms used by organizations participating in a project [[SPMC]]. 
Management data and management practice are usually unique to each organization. 
Typically, manual operations are performed in exchanging proprietary management data and in coordinating activities, resulting in inefficient, error-prone and inflexible operations. 
As the number of organizations involved increases in a software delivery, the need for more systematic and standards-based data sharing and coordination becomes critical. 


To address the need of systematic sharing of project management information, the PROMCODE consortium was created in Japan with seven member organizations consisting of Nanzan University and six IT service companies which are IBM, Hitachi, Fujitsu, NEC, NRI, and NTT Data. The consortium worked on defining standard information for management of contracted software delivery and published a specification document in 2013 [[PROMCODE13]][[PROMCODE14]]. The work was built on the OSLC framework and the technical content was based on the OSLC Core specification at that time. As a center of OSLC activities moved to OASIS,  some of the core members of the consortium decided to bring its content to OASIS for global standard creation, and created the OASIS PROMCODE project. The main difference of the OASIS project from the work done by the consortium is an extended scope in OASIS and synchronization with the evolution of the OSLC Core specification [[OSLCCore3]]. The consortium work focused on minimal set of resources considered at that time. When each company implemented the specification, it was recognized that more resources were needed to reflect the general practice used in the industry. In particular, when two collaborating organizations do not share the management environment, one organization sends to another organization a status of all relevant project information as a report. This is a common practice and the consortium specification did not address that. The OASIS project decided to address that with addition of further resources needed.


## Goal and Solution

The PROMCODE specification is intended to provide a common interface to exchange project management (PM) data across organizational boundaries. 
Figure 1 illustrates a generic model of collaborative software development. 
A set of organizations, including *A, B<sub>1</sub>, …, B<sub>n</sub>, C<sub>1,1</sub>, …, C<sub>1,m</sub>, …,C<sub>n,m</sub>*, are working together to deliver a software system. Each organization employs own management process, tools and a model of management data. Therefore, we assume a model of management data and management tools used by each organization are different from those of other organizations.
As a generic collaboration model, the two roles are assumed between any two organizations working together, that is, acquirer and supplier. 
The goal of the PROMCODE specification is to provide an open standard interface to exchange the management data between an acquirer and a supplier. In many real situations, each organization uses its own management data schema and management tools.

<figure id="fig-collaborative-software-development">
<img src="img/CollaborativeSoftwareDevelopment.png" width="60%"/>
<figcaption>Collaborative Software Development</figcaption>
</figure>

To meet the goal, the PROMCODE specification defines a solution of two layers as illustrated in Fig. 2. 
The left-hand column represents the project management space and right-hand column does the corresponding OSLC Resource Definition in RDF [[!rdf11-concepts]]. The upper layer is the PROMCODE specification and the lower layer is the Project-Specific Definitions.
The PROMCODE Domain Model is an abstract definition of the structure of the project management data to be exchanged. The PROMCODE Domain Model is formulated for contracted delivery, derived from the project management knowledge [[PMBOK5]] and practices of contracted delivery of software [[PROMCODE13]], [[PROMCODE14]].
The PROMCODE Resource Definition is a representation of the PROMCODE Domain Model in terms of OSLC Resource Definition in RDF.
For a specific project, the PROMCODE Domain Model is specialized to the Project-Specific Model, which extends the PROMCODE Domain Model. 
Similarly, the PROMCODE Resource Definition is specialized to the Project-Specific Resource Definition for a specific project.
By this framework, different data in the different project management tools can be exchanged through the Project-Specific Resource Definition.

<figure id="fig-solution-framework">
<img src="img/PROMCODESolutionFramework.png" width="60%"/>
<figcaption>PROMCODE Solution</figcaption>
</figure>


