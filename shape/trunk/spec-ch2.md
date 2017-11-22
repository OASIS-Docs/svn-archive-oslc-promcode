## PRMCODE Architecture

Figure 3 illustrates an abstract model of the PROMCODE architecture derived from the PROMCODE solution framework. The goal of PROMCODE architecture is to enable to exchange the project management data through the PROMCODE specification between multiple different data models of project management, which are used in multiple different organizations under different management models.

The PROMCODE architecture assumes OSLC Core 3.0 [[!OSLCCore3]] as the underlying platform. Therefore, the PROMCODE resource is defined based on the OSLC Core 3.0. In particular, the PROMCODE architecture follows the version compatibility described in the OASIS OSLC Core Version 3.0.

The PROMCODE client and server are adapters, which coordinate the transformation of the organization-specific data instances from and to the instance of the project-specific PROMCODE Resource Definition. The interaction between the clients and servers is based on the Resource-Oriented manner [[ROA]], or REST, with HTTP [[!HTTP11]]. 
For example, supplier B1 and B2 transform their PM data, B1-specific PM Data and B2-Specific PM Data, to the project-specific resource instance through their PROMCODE Servers. Then, acquirer A can translate the project-specific resource instance to the A-specific PM data through the PROMCODE Client, and collect the project management data of suppliers B1 and B2 which might be of different data models. Therefore, PROMCODE Specification can avoid the combinatorial complexity of transforming data across the different data models. With PROMCODE specification, acquirer can collect the project status in a timely manner [[PROMCODE13]].

<figure id="fig-PROMCODE-architecture">
<img src="img/PROMCODEArchitecture.png" width="60%"/>
<figcaption>PROMCODE Architecture</figcaption>
</figure>

## RDF Namespaces

OSLC PROMCODE defines the namespace URI of `http://open-services.net/ns/promcode#` with a namespace prefix of `oslc_promcode`.

In addition, OSLC PROMCODE uses the following prefixes:


 <table > >
     <tr><th>Prefix</th><th>Namespace</th></tr>
     <tr><td>`dcterms `</td><td><a href="http://purl.org/dc/terms/" target="_blank">http://purl.org/dc/terms/</a></td></tr>
     <tr><td>`foaf`</td><td><a href="http://xmlns.com/foaf/0.1/" target="_blank">http://xmlns.com/foaf/0.1/</a></td></tr>
     <tr><td>`ldp`</td><td><a href="http://www.w3.org/ns/ldp#" target="_blank">http://www.w3.org/ns/ldp#</a></td></tr>
     <tr><td>`oslc`</td><td><a href=“http://open-services.net/ns/core#” target=_blank>http://http://open-services.net/ns/core#</a></td></tr>
     <tr><td>`rdf`</td><td><a href="http://www.w3.org/1999/02/22-rdf-syntax-ns#" target="_blank">http://www.w3.org/1999/02/22-rdf-syntax-ns#</a></td></tr>
     <tr><td>`rdfs`</td><td><a href="http://www.w3.org/2000/01/rdf-schema#" target="_blank">http://www.w3.org/2000/01/rdf-schema#</a></td></tr>
     <tr><td>`xsd`</td><td><a href="http://www.w3.org/2001/XMLSchema#" target="_blank">http://www.w3.org/2001/XMLSchema#</a></td></tr>
</table>

## Typographical Conventions and Use of RFC Terms

As well as sections marked as non-normative, all authoring guidelines, diagrams, examples, and notes in this specification are non-normative. Everything else in this specification is normative.
The key words "MUST", "MUST NOT", "REQUIRED", "SHALL", "SHALL NOT", "SHOULD", "SHOULD NOT", "RECOMMENDED", "MAY", and "OPTIONAL" in this specification are to be interpreted as described in IETF RFC 2119 [[!RFC2119]].

</section>
</section>

#Normative and Non-normative

As well as sections marked as non-normative, all authoring guidelines, diagrams, examples, 
and notes in this specification are non-normative. Everything else in this specification is normative.


*  1. Introduction: **non-normative**
*  2. Normative and Non-normative: **normative**
*  3. Terminology: **normative**
*  4. PROMCODE Domain Model Specification: **non-normative**
*  5. PROMCODE Service Specification: **normative**
*  6. PROMCODE Resource Definitions: **normative**
*  7. Use Cases and Scenarios: **non-normative**
*  8. Conformance: **normative** 
*  A. Systems and Data Flow for Scenarios: **non-normative**
*  B. Change History: **non-normative**
*  C. Acknowledgments: **non-normative**
*  D. References: **normative and non-normative**


#Terminology

Terminology is based on OSLC Core 3.0 [[!OSLCCore3]], W3C Linked Data Platform [[!LDP]], W3C's Architecture of the World Wide Web [[WEBARCH]] and Hyper-text Transfer Protocol [[!HTTP11]].

<dl class="glossary">
<dt>Acquirer</dt>
<dd>Acquirer is an entity to acquire software and/or system(s).</dd>

<dt>Supplier</dt>
<dd>Supplier is an entity to supply software and/or system(s) to be delivered to an Acquirer.</dd>

<dt>Project</dt>
<dd>Project is a temporary endeavor undertaken to create unique software and/or system(s) [[PMBOK5]].</dd>

<dt>Project Management</dt>
<dd>Project Management is the application of knowledge, skills, tools, techniques, to project activities to meet project requirements [[PMBOK5]].</dd>

<dt>PROMCODE Resource</dt>
<dd>PROMCODE Resource is an OSLC Resource [[!OSLCCore3]] to represent project management data.</dd>

<dt>PROMCODE Service</dt>
<dd>PROMCODE service is a service to exchange project management data defined by the PROMCODE resource.</dd>

<dt>PROMCODE Server</dt>
<dd>PROMCODE Server is an OSLC Server [[!OSLCCore3]] that also supports the capabilities defined by the PROMCODE specification. See Server [[!OSLCCore3]].</dd>

<dt>PROMCODE Client</dt>
<dd>PROMCODE Client is an OSLC Client [[!OSLCCore3]]that also supports the capabilities defined by the PROMCODE specification. See Client [[!OSLCCore3]].</dd>

</dl>

<p>
The key words <em title="MUST" class="rfc2119">MUST</em>, <em title="MUST NOT" class="rfc2119">MUST NOT</em>, <em title="REQUIRED" class="rfc2119">REQUIRED</em>, <em title="SHOULD" class="rfc2119">SHOULD</em>, <em title="SHOULD NOT" class="rfc2119">SHOULD NOT</em>, <em title="RECOMMENDED" class="rfc2119">RECOMMENDED</em>, <em title="MAY" class="rfc2119">MAY</em>,
and <em title="OPTIONAL" class="rfc2119">OPTIONAL</em> in this specification are to be interpreted as described in [<cite><a href="#bib-RFC2119" class="bibref">RFC2119</a></cite>].
</p>
