 
# An Implementation of the PROMCODE specification with LDPC

This chapter describes one implementation that uses LDPC that accepts POST operations to create resources and that supports dynamic service discovery. Known existing implementations so far follow the implementation described here.

The implementation introduces an LDP container for each PROMCODE resource type. Therefore, the following containers are implemented.

*ProjectContainer,  ScopeItemContainer,  WorkItemContainer, ArtifactContainer,  MeasureContainer,  MeasurementContainer, RiskContainer, IssueContainer, RiskCollectionContainer,   IssueCollectionContainer, PlanContainer*, and  *ReportContainer.* 

There is no container for *ManagedItem* and *ManagedItemCollection*, since they are abstract types that define common attributes and properties for their subclass resource types.

ProjectContainer is defined with the following shape.

### ProjectContainer

A `ProjectContainer` resource is a container for a resource type `Project`
resources. A `Project` resource can be created by sending an `HTTP POST` request 
to a `ProjectContainer` resource.

<div title='Shape of ProjectContainer' 
 data-include='./projectcontainershape.ttl' 
 data-oninclude='shapeToSpec' 
 data-include-sync='true' 
 data-include-replace='true' 
 data-include-format='html'></div> 

All other containers are defined with the similar shape content. 


## Service Discovery

There are two approaches described in the OSLC Core Version 3.0 Discovery specification [[!OSLCCore3-Discovery]]. 

 <p class="conformance" strength="MUST"> 
Theimplementation supports the dynamic resource discovery, namely the dynamic incremental discovery as described in OSLC Core 3.0 [[!OSLCCore3]]. 

### Root Resource

 <p class="conformance" strength="MUST"> 
[ProjectContainer](#projectcontainer) resource as a root resource in the implementation. The [ProjectContainer] resource is the  [LDP Container](http://www.w3.org/TR/ldp/#ldpc) for [Project](#project-1) resources. 
</p>


### LDP Containers

 <p class="conformance" strength="MUST"> 
When the implementation uses the dynamic incremental discovery, it MUST provide a LDP container for each domain resource it supports. 
</p>

The diagram below illustrates the LDP containers and relationships with the PROMCODE resources.

<figure id="fig-containers">
<img src="img/containers.png" width="100%"/>
<figcaption>PROMCODE LDP Containers</figcaption>
</figure>

Black boxes are domain resources and orange boxes are LDP container resources.
To support this figure, ProjectContainer has additional properties. The implementation add a property such as <code>planContainer</code> to link to the container that supports the resources of that type such as <code>Plan</code> resource.

<!--
In addition to these resource shapes, there are two additional resource shape definitions: [ManagedItem](#manageditem) and [ManagedItemCollection](#manageditemcollection). These are used only as resource shapes that abstract common properties of other resource shapes.  Therefore, Fig. 7 does not contain these "abstract" resources.
-->


All PROMCODE LDP containers MUST be [LDP Basic Containers](http://www.w3.org/TR/ldp/#ldpbc).


### Discovery


Steps with dynamic incremental discovery proceed as follows. 
A PROMCODE client sends an HTTP request to a PROMCODE server to access the [ProjectContainer], the top-level resource the server manages. 
After getting a list of [Project] resources from the container, it can select the [Project] resource of interest. 
Then, the client can determine if there is a link from the [Project] resource to each of container resources as in <a href="#fig-containers"></a>. 
If a link to a container exists, resources created by the container are supported by the server. 
If not, the resources are not supported. 
Once the existence of each container is assured, the client can send an HTTP OPTIONS message to the container to get a list of all the services supported by the container. Similarly, once a domain resource is created, the client can send an HTTP OPTIONS message to the resource to get a list of all the services supported by the resource. In this way, a PROMCODE client communicates with a PROMCODE server to get the information on all the resource types the server supports and all the services supported for each of such resource types.

