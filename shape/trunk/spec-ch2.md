# PROMCODE Architecture

PROMCODE is intended to provide a common interface to exchange the management data across the organizational boundaries. Figure 1 illustrates the a generic model of collaborative software development. A set of organizations, including A, B1, …, Bn, C11, …, C1m, …Cnm, are working together to deliver a software system. We assume two roles between any two organizations working together, that are, acquirer and supplier. The goal of PROMCODE specification is to provide an open standard interface to exchange the management data between acquirer and supplier. Therefore, we only use the role of acquirere and supplier throughout this specification. Here, we assume the schema of management data and its management tool of each organization is different. 

<figure id="fig-collaborative-software-development">
<img src="img/CollaborativeSoftwareDevelopment.png" width="80%"/>
<figcaption>Collaborative Software Development</figcaption>
</figure>

To enable to share the management  data through the PROMCODE specification, the PROMCODE specification consists of two layers: domain model and resource definitions as illustrated in Figure 2. The domain model is an abstract definition of the structure of the project management data. The resource definition defines the data schema of the domain model data in terms of RDF resources. The RDF resource description is based on the LDP (Linked Data Platform) [LDP ] and OSLC Core [].

<figure id="fig-solution-framework">
<img src="img/SolutionFramework.png" width="80%"/>
<figcaption>Solution Framework</figcaption>
</figure>
