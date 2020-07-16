

## PROMCODE Software Architecture

The PROMCODE software architecture is a typical software architecture that implements the specification.  Since the PROMCODE specification is based on the OSLC Core 3.0, the architecture assumes an implementation of OSLC Core 3.0 [[!OSLCCore3]] as an underlying platform. 
The goal of the PROMCODE software architecture is to enable exchanging  project management data through the PROMCODE specification between multiple organizations that may use different data models of project management with different tools and methods.


The architecture is illustrated in Figure 3. As the figure shows, the PROMCODE clients and servers coordinate mapping of the organization-specific data instances from and to the Project-Specific Resources that are the instances of the Project-Specific PROMCODE Resource Definition. The interaction between the clients and servers takes place in the Resource-Oriented manner [[ROA]] with HTTP operations[[!HTTP11]]. 
For example, supplier *B<sub>1</sub>* and supplier *B<sub>2</sub>* transform their respective *B<sub>1</sub>*-specific PM (Project Management) data and *B<sub>2</sub>*-Specific PM data, to the project-specific PROMCODE resources through their PROMCODE servers. Then, acquirer *A* can translate project-specific PROMCODE resources to *A*-specific PM data through either its PROMCODE client or its PROMCODE server. Note that the project management data of suppliers *B<sub>1</sub>* and *B<sub>2</sub>* may be defined as data of two separate data models, but it is possible to transform them to the data of a single model used by *A*.  In this way, the PROMCODE specification can avoid the combinatorial explosion of transforming data across different data models. 

<figure id="fig-PROMCODE-architecture">
<img src="img/PROMCODEArchitecture.png" width="80%"/>
<figcaption>PROMCODE Software Architecture for Project Management</figcaption>
</figure>

## RDF Namespaces

PROMCODE defines the namespace URI of `http://open-services.net/ns/promcode#` with a namespace prefix of `oslc_promcode`.

In addition, PROMCODE uses the following prefixes:



 <table > >
     <tr><th>Prefix</th><th>Namespace</th></tr>
     <tr><td>`dcterms `</td><td><a href="http://purl.org/dc/terms/" target="_blank">http://purl.org/dc/terms/</a></td></tr>
     <tr><td>`foaf`</td><td><a href="http://xmlns.com/foaf/0.1/" target="_blank">http://xmlns.com/foaf/0.1/</a></td></tr>
     <tr><td>`ldp`</td><td><a href="http://www.w3.org/ns/ldp#" target="_blank">http://www.w3.org/ns/ldp#</a></td></tr>
     <tr><td>`oslc`</td><td><a href="http://open-services.net/ns/core#" target=_blank>http://open-services.net/ns/core#</a></td></tr>
     <tr><td>`rdf`</td><td><a href="http://www.w3.org/1999/02/22-rdf-syntax-ns#" target="_blank">http://www.w3.org/1999/02/22-rdf-syntax-ns#</a></td></tr>
     <tr><td>`rdfs`</td><td><a href="http://www.w3.org/2000/01/rdf-schema#" target="_blank">http://www.w3.org/2000/01/rdf-schema#</a></td></tr>
     <tr><td>`xsd`</td><td><a href="http://www.w3.org/2001/XMLSchema#" target="_blank">http://www.w3.org/2001/XMLSchema#</a></td></tr>
</table>

## Typographical Conventions and Use of RFC Terms

<p>
The key words <em title="MUST" class="rfc2119">MUST</em>, <em title="MUST NOT" class="rfc2119">MUST NOT</em>, <em title="REQUIRED" class="rfc2119">REQUIRED</em>, <em title="SHOULD" class="rfc2119">SHOULD</em>, <em title="SHOULD NOT" class="rfc2119">SHOULD NOT</em>, <em title="RECOMMENDED" class="rfc2119">RECOMMENDED</em>, <em title="MAY" class="rfc2119">MAY</em>,
and <em title="OPTIONAL" class="rfc2119">OPTIONAL</em> in this specification are to be interpreted as described in [[!RFC2119]].
</p>


</section>
</section>

# Normative and Non-normative

As well as sections marked as non-normative, all authoring guidelines, diagrams, examples, 
and notes in this specification are non-normative. Everything else in this specification is normative. Specifically the following list indicates normative and non-normative sections in this specification.


*  1. Introduction: **non-normative**
*  2. Normative and Non-normative: **normative**
*  3. Terminology: **normative**
*  4. PROMCODE Domain Model Specification: **non-normative**
*  5. PROMCODE Service Specification: **normative**
*  6. PROMCODE Resource Definitions: **normative**
*  7. Use Cases and Scenarios: **non-normative**
*  8. Conformance: **normative** 
*  &nbsp;&nbsp;&nbsp;&nbsp;&nbsp; Appendix A. Systems and Data Flow for Scenarios: **non-normative**
*  &nbsp;&nbsp;&nbsp;&nbsp;&nbsp; Appendix B. Change History: **non-normative**
*  &nbsp;&nbsp;&nbsp;&nbsp;&nbsp; Appendix C. Acknowledgments: **non-normative**
*  &nbsp;&nbsp;&nbsp;&nbsp;&nbsp; Appendix D. References: **normative and non-normative**


# Terminology

Terminology is based on OSLC Core 3.0 [[!OSLCCore3]], W3C Linked Data Platform [[!LDP]], W3C's Architecture of the World Wide Web [[WEBARCH]] and Hyper-text Transfer Protocol [[!HTTP11]].

<dl class="glossary">
<dt>Acquirer</dt>
<dd>Acquirer is an entity to acquire software.</dd>

<dt>Supplier</dt>
<dd>Supplier is an entity to supply software to be delivered to an Acquirer.</dd>

<dt>Project</dt>
<dd>Project is a temporary endeavor undertaken to create unique software [[PMBOK5]].</dd>

<dt>Project Management</dt>
<dd>Project Management is an application of knowledge, skills, tools, techniques, to project activities to meet project requirements [[PMBOK5]].</dd>

<dt>PROMCODE Resource</dt>
<dd>PROMCODE Resource is an OSLC Resource [[!OSLCCore3]] to represent project management data.</dd>

<dt>PROMCODE Service</dt>
<dd>PROMCODE service is a service to exchange project management data defined by PROMCODE resources.</dd>

<dt>PROMCODE Server</dt>
<dd>PROMCODE Server is an OSLC Server [[!OSLCCore3]] that also supports the capabilities defined by the PROMCODE specification. See Server [[!OSLCCore3]].</dd>

<dt>PROMCODE Client</dt>
<dd>PROMCODE Client is an OSLC Client [[!OSLCCore3]]that also supports the capabilities defined by the PROMCODE specification. See Client [[!OSLCCore3]].</dd>

</dl>


 


