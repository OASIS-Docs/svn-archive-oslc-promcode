<br><dt class="loc-heading">Additional documents:</dt>

This specification is one component of a Work Product that also includes:

* OSLC PROMCODE Version 1.0. Part 1: Specification <a href="https://tools.oasis-open.org/version-control/browse/wsvn/oslc-promcode/shape/trunk/spec.html"> https://tools.oasis-open.org/version-control/browse/wsvn/oslc-promcode/shape/trunk/spec.html </a>
* OSLC PROMCODE Version 1.0. Part 2: Vocabulary (this document) <a href="https://tools.oasis-open.org/version-control/browse/wsvn/oslc-promcode/shape/trunk/vocab.html"> https://tools.oasis-open.org/version-control/browse/wsvn/oslc-promcode/shape/trunk/vocab.html </a>
* OSLC PROMCODE Version 1.0. Part 3: Constraints <a href="https://tools.oasis-open.org/version-control/browse/wsvn/oslc-promcode/shape/trunk/shape.html"> https://tools.oasis-open.org/version-control/browse/wsvn/oslc-promcode/shape/trunk/shape.html </a>
* OSLC PROMCODE Version 1.0. Part 4: Machine Readable Vocabulary Terms <a href="https://tools.oasis-open.org/version-control/browse/wsvn/oslc-promcode/shape/trunk/promcode-vocab.ttl"> https://tools.oasis-open.org/version-control/browse/wsvn/oslc-promcode/shape/trunk/promcode-vocab.ttl </a>
* OSLC PROMCODE Version 1.0. Part 5: Machine Readable Constraints <a href="https://tools.oasis-open.org/version-control/browse/wsvn/oslc-promcode/shape/trunk/promcode-shapes.ttl"> https://tools.oasis-open.org/version-control/browse/wsvn/oslc-promcode/shape/trunk/promcode-shapes.ttl </a>
 


<p> There is an informative document that shows how PROMCODE model can be used in a typical contract software delivery. The document describes typical project management activities using use cases and use case scenarios of the OASIS PROMCODE model. It also describes detailed flow of activities. The document is titled  "OSLC PROMCODE: Use case, Scenarios and System Flows of a Sample Implementation", and can be accessed at <a href=http://tools.oasis-open.org/version-control/browse/wsvn/oslc-promcode/shape/trunk/usecase.html>http://tools.oasis-open.org/version-control/browse/wsvn/oslc-promcode/shape/trunk/usecase.html</a>.
</p>


<section id='abstract'>
This document describes vocabulary terms of OSLC PROMCODE specification.
</section>

<section id='sotd'></section>
<section id='toc'></section>

# Introduction{.informative}

This specification describes the vocabulary of OSLC PROMCODE specification. Class as defined in [[!rdf-schema]] is used as a grouping of resources in PROMCODE.  Every PROMCODE resource is a member of some class defined in PROMCODE. Properties are instances of Class rdf:Property defined in [[!rdf-schema]]  and describe a relation between subject resources and object resources.  PROMCODE specification introduces fourteen classes and twenty nine properties. Among the fourteen classes, two classes are used as "abstract class" of other classes as "subclasses". More specifically, ManagedItem is an abstract class that has ScopeItem, WorkItem, Artifact, Issue and Risk classes as subclasses. Also, ManagedItemCollection is an abstract class with Plan, Report, RiskCollection and IssueCollection classes as subclasses.

# Terminology{.informative}
		
<p>Terminology is based on OSLC Core Overview [[!OSLCCore3]] , 
W3C Linked Data Platform [[!LDP]], 
W3C's Architecture of the World Wide Web [[!WEBARCH]],
Hyper-text Transfer Protocol [[!HTTP11]]. 
Terminology for this specification is defined in part 1 of the multi-part specification.</p>

# Vocabulary

<div title='RDF Vocabulary for Template'
 data-include='./promcode-vocab.ttl'
 data-oninclude='vocabToSpec'
 data-include-sync='true'
 data-include-replace='true'
 data-include-format='html'></div>
 
 
# Conformance
  <p>PROMCODE servers MUST follow the constraints defined here where required, and with the meanings defined here.</p>
  <p>PROMCODE servers MAY provide additional constraints for specific purposes.</p>
