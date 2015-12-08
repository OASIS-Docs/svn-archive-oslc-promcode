## PRMCODE Architecture

Figure 2 illustrates an abstract model of the PROMCODE Architecture. The goal of PROMCODE Architecture is to enable to exchange the project management data through the PROMCODE specification between multiple different data models of project management, which are used in multiple different organizations under different management models.

To meet the goal, the PROMCODE specification consists of two layers: PROMCODE Domain Model and PROMCODE Resource as illustrated in Figure 2. The PROMCODE Domain Model is an abstract definition of the structure of the project management data to be exchanged. The Domain Model is derived from common knowledge of project management [[PMBOK5]] and practice of contracted delivery of software and systems [[PROMCODE13]], [[PROMCODE14]].

The PROMCODE Resource defines the data schema of the Domain Model data in terms of RDF resources. The PROMCODE Architecture assumes OSLC Core 3.0 [[OSLCCore3]] and W3C LDP (Linked Data Platform) [[LDP]] as the underlying platform. Therefore, the PROMCODE resource is defined based on the OSLC Core 3.0 and W3C LDP.

The PROMCODE client and server are adapters to coordinate the mapping of the organization-specific data model from and to PROMCODE resource, respectively. The interaction between the clients and servers is based on Resource-Oriented manner [[ROA]] with HTTP [[HTTP11]].

For example, Supplier B1 and B2 map their project management data in B1-specific PM Data and B2-Specific PM Data to PROMCODE Resource through their PROMCODE Servers. Acquirer A can collect the project management data of Suppliers B1 and B2 by mapping the PROMCODE Resource of B1 and B2 to A-Specific PM Data. Therefore, PROMCODE Specification can avoid combinatorial complexity of converting data across the different data models. With PROMCODE specification, Acquirer can collect the project status in real-time with high degree of traceability [[PROMCODE13]].

<figure id="fig-PROMCODE-architecture">
<img src="img/PROMCODEArchitecture.png" width="80%"/>
<figcaption>PROMCODE Architecture</figcaption>
</figure>

#Conformance
As well as sections marked as non-normative, all authoring guidelines, diagrams, examples, and notes in this specification are non-normative. Everything else in this specification is normative.
The key words "MUST", "MUST NOT", "REQUIRED", "SHALL", "SHALL NOT", "SHOULD", "SHOULD 12 NOT", "RECOMMENDED", "MAY", and "OPTIONAL" in this specification are to be interpreted as 13 described in IETF RFC 2119 [[RFC2119]].

#Terminology

Terminology is based on OSLC Core 3.0 [[OSLCCore3]], W3C Linked Data Platform [[LDP]], W3C's Architecture of the World Wide Web [[WEBARCH]] and Hyper-text Transfer Protocol [[HTTP11]].

<dl class="glossary">
<dt>Acquirer</dt>
<dd>An Acquirer is an entity to acquire software and/or system(s).</dd>

<dt>Supplier</dt>
<dd>A Supplier is an entity to supply software and/or system(s) to be delivered to an Acquirer.</dd>

<dt>Project</dt>
<dd>A Project is a temporary endeavor undertaken to create unique software and/or system(s) [[PMBOK5]].</dd>

<dt>Project Management</dt>
<dd>Project Management is the application of knowledge, skills, tools, techniques, to project activities to meet project requirements [[PMBOK5]].</dd>

<dt>PROMCODE Resource</dt>
<dd>A PROMCODE Resource is an LDP Resource [[LDP]] to represent project management data.</dd>

<dt>PROMCODE Service</dt>
<dd>A PROMCODE service is a service to exchange project management data defined by the PROMCODE resource.</dd>

<dt>PROMCODE Server</dt>
<dd>A PROMCODE Server is an OSLC Server [[OSLCCore3]], which complies with the LDP Server that also supports the capabilities defined by the PROMCODE specification. See Server [[HTTP11]] and LDP Server [[LDP]].</dd>

<dt>PROMCODE Client</dt>
<dd>A PROMCODE Client is an OSLC Client [[OSLCCore3]], which complies with the LDP Client that uses the capabilities defined by the PROMCODE specification. See Client [[HTTP11]] and LDP Client [[LDP]].</dd>

</dl>
