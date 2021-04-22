 
# An Implementation of the PROMCODE specification with LDPC

This chapter describes one implementation that uses LDPC that accepts POST operations to create resources and that supports dynamic service discovery. Known existing implementations so far follow the implementation described here.

## Containers

The implementation introduces an LDP container for each PROMCODE resource type. Therefore, the following containers are implemented.

*ProjectContainer,  ScopeItemContainer,  WorkItemContainer, ArtifactContainer,  MeasureContainer,  MeasurementContainer, RiskContainer, IssueContainer, RiskCollectionContainer,   IssueCollectionContainer, PlanContainer*, and  *ReportContainer.* 

For class X, XContainer, the container for X, is defined with the following resource shape.


<div title='Shape of XContainer' 
 data-include='./Xcontainershape.ttl' 
 data-oninclude='shapeToSpec' 
 data-include-sync='true' 
 data-include-replace='true' 
 data-include-format='html'></div> 

A resource of X can be created by sending an `HTTP POST` request 
to the `XContainer` resource.

There is no container for *ManagedItem* and *ManagedItemCollection*, since they are abstract types that define common attributes and properties for their subclass resource types.



## Service Discovery

There are two approaches described in the OSLC Core Version 3.0 Discovery specification [[!OSLCCore3-Discovery]]. 

 <p class="conformance" strength="MUST"> 
Theimplementation supports the dynamic resource discovery, namely the dynamic incremental discovery as described in OSLC Core 3.0 [[!OSLCCore3]]. 

### Root Resource

<p class="conformance" strength="MUST"> 
The ProjectContainer resource serves as a root resource for the implementation. The ProjectContainer resource is an [LDP Container](http://www.w3.org/TR/ldp/#ldpc) for Project resources. 
</p>


### Links among containers and PROMCODE resources

 <p class="conformance" strength="MUST"> 
When the implementation uses the dynamic incremental discovery, it MUST provide a container resource for each PROMCODE resource it supports. 
</p>

The diagram below illustrates the containers and relationships with the PROMCODE resources.

<figure id="fig-containers">
<img src="img/containers.png" width="80%"/>
<figcaption>PROMCODE LDP Containers</figcaption>
</figure>

Black boxes are domain resources and orange boxes are the container resources.
To enable the relationships, a project resource needs to have a property to link it to the container for resources of type that is implemented in the project. For example, if an implementation of a project supports plan resources, the project resource has a property <code>planContainer</code> to link the resource to <code>PlanContainer</code> resource.

<!--
In addition to these resource shapes, there are two additional resource shape definitions: [ManagedItem](#manageditem) and [ManagedItemCollection](#manageditemcollection). These are used only as resource shapes that abstract common properties of other resource shapes.  Therefore, Fig. 7 does not contain these "abstract" resources.
-->


In the sample implementation, it is assumed that all containers are implemented as [LDP Basic Containers](http://www.w3.org/TR/ldp/#ldpbc).


### Discovery


Steps with dynamic incremental discovery proceed as follows. 
A PROMCODE client sends an HTTP request to a PROMCODE server to access the [ProjectContainer], the top-level resource the server manages. 
After getting a list of [Project] resources from the container, it can select the [Project] resource of interest. 
Then, the client can determine if there is a link from the [Project] resource to each of container resources as in <a href="#fig-containers"></a>. 
If a link to a container exists, resources created by the container are supported by the server. 
If not, the resources are not supported. 
Once the existence of each container is assured, the client can send an HTTP OPTIONS message to the container to get a list of all the services supported by the container. Similarly, once a domain resource is created, the client can send an HTTP OPTIONS message to the resource to get a list of all the services supported by the resource. In this way, a PROMCODE client communicates with a PROMCODE server to get the information on all the resource types the server supports and all the services supported for each of such resource types.

