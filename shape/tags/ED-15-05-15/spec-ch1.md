<section id='abstract'>
Abstract here
</section>

<section id='sotd'></section>
<section id='toc'></section>

# Introduction
## Background and Motivation

Global software delivery is commonplace today. With ever increasing pressure, such as faster delivery, competitive cost, and skill availability, it is becoming common for software delivery to be done by collaboration of multiple organizations. Effective collaboration between the multiple organization requires activities to be managed and data to be shared across organizational boundaries. The management of software delivery can be highly challenging due to the diversity of the development process, method, tools and platforms used by organizations participating in the project. As a result, both the information shared and the management used are usually unique to each organization. Typically, manual operations are performed in exchanging proprietary information and in coordinating activities; resulting in inefficient, error-prone and inflexible operations. As the number of organizations involved in software delivery increases, the need for more systematic and open standards based information sharing and coordination becomes critical. PROMCODE (PROject Management of Contracted Delivery) is a set of open specifications for exchanging project management data across organizational boundaries [PROMCODE]. PROMCODE leverages OSLC specifications [2, 3, 4] and defines a set of resources and links as abstraction of data used in many real projects. 

## Problem and Solution Framework

PROMCODE is intended to provide a common interface to exchange the management data across the organizational boundaries. Figure 1 illustrates the a generic model of collaborative software development. A set of organizations, including A, B1, …, Bn, C11, …, C1m, …Cnm, are working together to deliver a software system. We assume two roles between any two organizations working together, that are, acquirer and supplier. The goal of PROMCODE specification is to provide an open standard interface to exchange the management data between acquirer and supplier. Therefore, we only use the role of acquirere and supplier throughout this specification. Here, we assume the schema of management data and its management tool of each organization is different. 

<figure id="fig-collaborative-software-development">
<img src="img/CollaborativeSoftwareDevelopment.png" width="80%"/>
<figcaption>Collaborative Software Development</figcaption>
</figure>


## Terminology
## Normative References
## Non-Normative References

[LDP]
Steve Speicher; John Arwe; Ashok Malhotra. Linked Data Platform 1.0. 26 February 2015. W3C Recommendation. URL: http://www.w3.org/TR/ldp/ 

[PROMCODE]
PROMCODE Consortium. URL: http://www.promcode.org/

[rdf11-concepts]
Richard Cyganiak; David Wood; Markus Lanthaler. RDF 1.1 Concepts and Abstract Syntax. 25 February 2014. W3C Recommendation. URL: http://www.w3.org/TR/rdf11-concepts/ 
