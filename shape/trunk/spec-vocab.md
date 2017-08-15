
##Vocabulary

###Vocabulary Details

<p>The namespace URI for this vocabulary is: <blockquote>
<code>
<verbatim>http://open-services.net/ns/promcode#</verbatim>
</code>
</blockquote>
</p><p>
<strong>Description:</strong>
<p>The OSLC PROMCODE vocabulary defines scope items, work items, artifacts, issues &#13;
and other related project management concepts that arise in contracted delivery projects.&#13;
In contracted delivery, an acquirer specifies work to be performed by a supplier.&#13;
This is a DRAFT vocabulary. It is under review by the OASIS OSLC PROMCODE Technical Committee.</p>
</p><div class="seeAlso">
<strong>See Also:</strong>
<ul>
<li>
<a href="https://www.oasis-open.org/apps/org/workgroup/oslc-promcode/">https://www.oasis-open.org/apps/org/workgroup/oslc-promcode/</a>
</li>
</ul>
</div>
					



				
###RDFS Classes in this namespace{#rdfs-classes-in-this-namespace}
<p>
<a href="#vocab_Artifact">Artifact</a>, <a href="#vocab_Issue">Issue</a>, <a href="#vocab_IssueCollection">IssueCollection</a>, <a href="#vocab_IssueCollectionContainer">IssueCollectionContainer</a>, <a href="#vocab_ManagedItem">ManagedItem</a>, <a href="#vocab_ManagedItemCollection">ManagedItemCollection</a>, <a href="#vocab_ManagedItemContainer">ManagedItemContainer</a>, <a href="#vocab_Measure">Measure</a>, <a href="#vocab_Measurement">Measurement</a>, <a href="#vocab_MeasurementContainer">MeasurementContainer</a>, <a href="#vocab_Plan">Plan</a>, <a href="#vocab_PlanContainer">PlanContainer</a>, <a href="#vocab_Project">Project</a>, <a href="#vocab_ProjectContainer">ProjectContainer</a>, <a href="#vocab_Report">Report</a>, <a href="#vocab_ReportContainer">ReportContainer</a>, <a href="#vocab_Risk">Risk</a>, <a href="#vocab_RiskCollection">RiskCollection</a>, <a href="#vocab_RiskCollectionContainer">RiskCollectionContainer</a>, <a href="#vocab_ScopeItem">ScopeItem</a>, <a href="#vocab_WorkItem">WorkItem</a>
</p>
								

###RDF Properties in this namespace{#rdf-properties-in-this-namespace}
<p>
<a href="#vocab_actualEndDate">actualEndDate</a>, <a href="#vocab_actualSize">actualSize</a>, <a href="#vocab_actualStartDate">actualStartDate</a>, <a href="#vocab_belongsTo">belongsTo</a>, <a href="#vocab_collects">collects</a>, <a href="#vocab_correspondsTo">correspondsTo</a>, <a href="#vocab_date">date</a>, <a href="#vocab_identifiedBy">identifiedBy</a>, <a href="#vocab_identifiedDate">identifiedDate</a>, <a href="#vocab_issueCollectionContainer">issueCollectionContainer</a>, <a href="#vocab_managedItemContainer">managedItemContainer</a>, <a href="#vocab_measurementContainer">measurementContainer</a>, <a href="#vocab_measures">measures</a>, <a href="#vocab_metric">metric</a>, <a href="#vocab_metricOfScopeItemSize">metricOfScopeItemSize</a>, <a href="#vocab_observes">observes</a>, <a href="#vocab_planContainer">planContainer</a>, <a href="#vocab_plannedEndDate">plannedEndDate</a>, <a href="#vocab_plannedSize">plannedSize</a>, <a href="#vocab_plannedStartDate">plannedStartDate</a>, <a href="#vocab_producedFor">producedFor</a>, <a href="#vocab_ProjectContainer">ProjectContainer</a>, <a href="#vocab_raisedBy">raisedBy</a>, <a href="#vocab_raisedDate">raisedDate</a>, <a href="#vocab_reportContainer">reportContainer</a>, <a href="#vocab_representedBy">representedBy</a>, <a href="#vocab_requiredBy">requiredBy</a>, <a href="#vocab_riskCollectionContainer">riskCollectionContainer</a>, <a href="#vocab_stateOfIssue">stateOfIssue</a>, <a href="#vocab_stateOfRisk">stateOfRisk</a>, <a href="#vocab_targets">targets</a>, <a href="#vocab_unitOfMeasure">unitOfMeasure</a>, <a href="#vocab_unitOfScopeItemSize">unitOfScopeItemSize</a>, <a href="#vocab_value">value</a>
</p>

###actualEndDate{#vocab_actualEndDate}
<p>
<a href="#vocab_actualEndDate">oslc_promcode:actualEndDate</a> is an RDF property.</p><p>actualEndDate is either a property of a WorkItem resource or a Project resource. It is the actual end date of the work described by the WorkItem resource or of the project described by the Project resource. Its value is a dateTime.</p><div class="has-domain">
<strong>Has domain:</strong>
<ul>
<li>
<a href="#vocab_Project">oslc_promcode:Project</a>
</li>
<li>
<a href="#vocab_WorkItem">oslc_promcode:WorkItem</a>
</li>
</ul>
</div>

###actualSize{#vocab_actualSize}
<p>
<a href="#vocab_actualSize">oslc_promcode:actualSize</a> is an RDF property.</p><p>actualSize is a property of actual development size of the scope described by a ScopeItem resource.</p><div class="has-domain">
<strong>Has domain:</strong>
<ul>
<li>
<a href="#vocab_ScopeItem">oslc_promcode:ScopeItem</a>
</li>
</ul>
</div>

###actualStartDate{#vocab_actualStartDate}
<p>
<a href="#vocab_actualStartDate">oslc_promcode:actualStartDate</a> is an RDF property.</p><p>actualStartDate is  either a property of a WorkItem resource or a Project resource.&#13;
It is the actual start date of the work described by the WorkItem resource or of the project described by the Project resource.&#13;
Its value is a dateTtime.</p><div class="has-domain">
<strong>Has domain:</strong>
<ul>
<li>
<a href="#vocab_Project">oslc_promcode:Project</a>
</li>
<li>
<a href="#vocab_WorkItem">oslc_promcode:WorkItem</a>
</li>
</ul>
</div>

###Artifact{#vocab_Artifact}
<p>
<a href="#vocab_Artifact">oslc_promcode:Artifact</a> is an RDF class.</p><p>An Artifact resource is a work product that is produced in a project such as design documents, source code, test report, and so on.&#13;
</p><div class="is-subclass-of">
<strong>Is subclass of:</strong>
<ul>
<li>
<a href="#vocab_ManagedItem">oslc_promcode:ManagedItem</a>
</li>
</ul>
</div><div class="is-domain-of">
<strong>Is domain of:</strong>
<ul>
<li>
<a href="#vocab_measurementContainer">oslc_promcode:measurementContainer</a>
</li>
<li>
<a href="#vocab_producedFor">oslc_promcode:producedFor</a>
</li>
<li>
<a href="#vocab_targets">oslc_promcode:targets</a>
</li>
</ul>
</div><div class="is-range-of">
<strong>Is range of:</strong>
<ul>
<li>
<a href="#vocab_measures">oslc_promcode:measures</a>
</li>
<li>
<a href="#vocab_requiredBy">oslc_promcode:requiredBy</a>
</li>
</ul>
</div>

###belongsTo{#vocab_belongsTo}
<p>
<a href="#vocab_belongsTo">oslc_promcode:belongsTo</a> is an RDF property.</p><p>belongsTo is a relation between a ManagedItemCollection resource and a Project resource. &#13;
An acquirer and a supplier may operate several projects in parallel. &#13;
This relation is used to identify which collection belongs to which project. </p><div class="has-domain">
<strong>Has domain:</strong>
<ul>
<li>
<a href="#vocab_ManagedItemCollection">oslc_promcode:ManagedItemCollection</a>
</li>
</ul>
</div><div class="has-range">
<strong>Has range:</strong>
<ul>
<li>
<a href="#vocab_Project">oslc_promcode:Project</a>
</li>
</ul>
</div>

###collects{#vocab_collects}
<p>
<a href="#vocab_collects">oslc_promcode:collects</a> is an RDF property.</p><p>collects is a relation between a ManagedItemCollection resource and ManagedItem resources. &#13;
Subclass of ManagedItemCollection such as Plan or Report collects any combination of subclass such as ScopeItem, WorkItem and Artifact.&#13;
An IssueCollection resource collects only Issue resources and  a RiskCollection collects only Risk resources.</p><div class="has-domain">
<strong>Has domain:</strong>
<ul>
<li>
<a href="#vocab_ManagedItemCollection">oslc_promcode:ManagedItemCollection</a>
</li>
</ul>
</div><div class="has-range">
<strong>Has range:</strong>
<ul>
<li>
<a href="#vocab_ManagedItem">oslc_promcode:ManagedItem</a>
</li>
</ul>
</div>

###correspondsTo{#vocab_correspondsTo}
<p>
<a href="#vocab_correspondsTo">oslc_promcode:correspondsTo</a> is an RDF property.</p><p>correspondsTo is a relation between a Plan and a Report. &#13;
A Report resource has at most one correspondsTo relation to the corresponding a Plan resource. &#13;
If the Plan resource is changed, a Report resource is submitted to the new Plan resource.</p><div class="has-domain">
<strong>Has domain:</strong>
<ul>
<li>
<a href="#vocab_Report">oslc_promcode:Report</a>
</li>
</ul>
</div><div class="has-range">
<strong>Has range:</strong>
<ul>
<li>
<a href="#vocab_Plan">oslc_promcode:Plan</a>
</li>
</ul>
</div>

###date{#vocab_date}
<p>
<a href="#vocab_date">oslc_promcode:date</a> is an RDF property.</p><p>date is either a property of a Measurement resource or a ManagementItemCollection resource.&#13;
It is the date on which an Artifact resource is measured in case of a Measurement resource.&#13;
For MeasurementItemCollection, it is the date on which a ManagedItemCollection resource collects ManagedItem resources.</p><div class="has-domain">
<strong>Has domain:</strong>
<ul>
<li>
<a href="#vocab_ManagedItemCollection">oslc_promcode:ManagedItemCollection</a>
</li>
<li>
<a href="#vocab_Measurement">oslc_promcode:Measurement</a>
</li>
</ul>
</div>

###identifiedBy{#vocab_identifiedBy}
<p>
<a href="#vocab_identifiedBy">oslc_promcode:identifiedBy</a> is an RDF property.</p><p>identifiedBy is a relation between a Risk resource and ManagedItem resources.&#13;
A Risk resource may be identified by one or more ManagedItem resources.</p><div class="has-domain">
<strong>Has domain:</strong>
<ul>
<li>
<a href="#vocab_Risk">oslc_promcode:Risk</a>
</li>
</ul>
</div><div class="has-range">
<strong>Has range:</strong>
<ul>
<li>
<a href="#vocab_ManagedItem">oslc_promcode:ManagedItem</a>
</li>
</ul>
</div>

###identifiedDate{#vocab_identifiedDate}
<p>
<a href="#vocab_identifiedDate">oslc_promcode:identifiedDate</a> is an RDF property.</p><p>identifiedDate is an optional property of a Risk.&#13;
It is the identified date of the Risk resource.&#13;
Its value is a dateTime.</p><div class="has-domain">
<strong>Has domain:</strong>
<ul>
<li>
<a href="#vocab_Issue">oslc_promcode:Issue</a>
</li>
</ul>
</div>

###Issue{#vocab_Issue}
<p>
<a href="#vocab_Issue">oslc_promcode:Issue</a> is an RDF class.</p><p>An Issue resource represents a situation that must be resolved in order to meet the objectives&#13;
of a project. Issue resources shared between an acquirer and a supplier must be managed.&#13;
Internal issues which must be resolved by a supplier alone may not be shared.&#13;
Failure to resolve the situation may result in negative&#13;
consequences for the Project, such as a schedule delay.</p><div class="is-subclass-of">
<strong>Is subclass of:</strong>
<ul>
<li>
<a href="#vocab_ManagedItem">oslc_promcode:ManagedItem</a>
</li>
</ul>
</div><div class="is-domain-of">
<strong>Is domain of:</strong>
<ul>
<li>
<a href="#vocab_identifiedDate">oslc_promcode:identifiedDate</a>
</li>
<li>
<a href="#vocab_raisedBy">oslc_promcode:raisedBy</a>
</li>
<li>
<a href="#vocab_raisedDate">oslc_promcode:raisedDate</a>
</li>
<li>
<a href="#vocab_stateOfIssue">oslc_promcode:stateOfIssue</a>
</li>
<li>
<a href="#vocab_stateOfRisk">oslc_promcode:stateOfRisk</a>
</li>
</ul>
</div>

###IssueCollection{#vocab_IssueCollection}
<p>
<a href="#vocab_IssueCollection">oslc_promcode:IssueCollection</a> is an RDF class.</p><p>An IssueCollection resource is a collection of Issue resources shared between an acquirer and a supplier.&#13;
Once an Issue resource is collected, it continues to be included in the collection regardless of its state value.&#13;
A collection  may collect all Issues resources to be shared in the Project on a specific date, It also may collect certain Issues resources of some category, such as certain status, priority, those related to anScopeItem resource, and so on.</p><div class="is-subclass-of">
<strong>Is subclass of:</strong>
<ul>
<li>
<a href="#vocab_ManagedItemCollection">oslc_promcode:ManagedItemCollection</a>
</li>
</ul>
</div>

###IssueCollectionContainer{#vocab_IssueCollectionContainer}
<p>
<a href="#vocab_IssueCollectionContainer">oslc_promcode:IssueCollectionContainer</a> is an RDF class.</p><p>An IssueCollectionContainer resource is a container for an IssueCollection resources. &#13;
An IssueCollection resource can be created by sending an HTTP POST request to an IssueCollectionContainer resource.</p><div class="is-range-of">
<strong>Is range of:</strong>
<ul>
<li>
<a href="#vocab_issueCollectionContainer">oslc_promcode:issueCollectionContainer</a>
</li>
</ul>
</div>

###issueCollectionContainer{#vocab_issueCollectionContainer}
<p>
<a href="#vocab_issueCollectionContainer">oslc_promcode:issueCollectionContainer</a> is an RDF property.</p><p>issueCollectionContainer is a relation between a Project resource and an IssueCollectionContainer resource.</p><div class="has-domain">
<strong>Has domain:</strong>
<ul>
<li>
<a href="#vocab_Project">oslc_promcode:Project</a>
</li>
</ul>
</div><div class="has-range">
<strong>Has range:</strong>
<ul>
<li>
<a href="#vocab_IssueCollectionContainer">oslc_promcode:IssueCollectionContainer</a>
</li>
</ul>
</div>

###ManagedItem{#vocab_ManagedItem}
<p>
<a href="#vocab_ManagedItem">oslc_promcode:ManagedItem</a> is an RDF class.</p><p> ManageItem is a super class which abstracts its five concrete subclasses, that are, ScopeItem, WorkItem, Artifact, Issue, and Risk.</p><div class="has-subclass">
<strong>Has subclass:</strong>
<ul>
<li>
<a href="#vocab_Artifact">oslc_promcode:Artifact</a>
</li>
<li>
<a href="#vocab_Issue">oslc_promcode:Issue</a>
</li>
<li>
<a href="#vocab_Risk">oslc_promcode:Risk</a>
</li>
<li>
<a href="#vocab_ScopeItem">oslc_promcode:ScopeItem</a>
</li>
<li>
<a href="#vocab_WorkItem">oslc_promcode:WorkItem</a>
</li>
</ul>
</div><div class="is-range-of">
<strong>Is range of:</strong>
<ul>
<li>
<a href="#vocab_collects">oslc_promcode:collects</a>
</li>
<li>
<a href="#vocab_identifiedBy">oslc_promcode:identifiedBy</a>
</li>
<li>
<a href="#vocab_raisedBy">oslc_promcode:raisedBy</a>
</li>
</ul>
</div>

###ManagedItemCollection{#vocab_ManagedItemCollection}
<p>
<a href="#vocab_ManagedItemCollection">oslc_promcode:ManagedItemCollection</a> is an RDF class.</p><p>A ManagedItemCollection resource is a collection of ManagedItems of specific interest. &#13;
A resource in the collection can be of any subclass of ManagedItems, that is, ScopeItem, WorkItem, Artifact, Issue, or Risk.  &#13;
ManagedItemCollection has four concrete subclasses which are Plan, Report, IssueCollection, and RiskCollection. A ManagedItemCollection resource is linked to a Project resource it belongs to.</p><div class="has-subclass">
<strong>Has subclass:</strong>
<ul>
<li>
<a href="#vocab_IssueCollection">oslc_promcode:IssueCollection</a>
</li>
<li>
<a href="#vocab_Plan">oslc_promcode:Plan</a>
</li>
<li>
<a href="#vocab_Report">oslc_promcode:Report</a>
</li>
<li>
<a href="#vocab_RiskCollection">oslc_promcode:RiskCollection</a>
</li>
</ul>
</div><div class="is-domain-of">
<strong>Is domain of:</strong>
<ul>
<li>
<a href="#vocab_belongsTo">oslc_promcode:belongsTo</a>
</li>
<li>
<a href="#vocab_collects">oslc_promcode:collects</a>
</li>
<li>
<a href="#vocab_date">oslc_promcode:date</a>
</li>
</ul>
</div>

###ManagedItemContainer{#vocab_ManagedItemContainer}
<p>
<a href="#vocab_ManagedItemContainer">oslc_promcode:ManagedItemContainer</a> is an RDF class.</p><p>A ManagedItemContainer resource is a container for subclass of ManagedItem resources. &#13;
A resource of a subclass of ManagedItem, such as ScopeItem, WorkItem, Artifact, Issue or Risk, can be created by sending an HTTP POST request to a ManagedItemContainer resource.</p><div class="is-range-of">
<strong>Is range of:</strong>
<ul>
<li>
<a href="#vocab_managedItemContainer">oslc_promcode:managedItemContainer</a>
</li>
</ul>
</div>

###managedItemContainer{#vocab_managedItemContainer}
<p>
<a href="#vocab_managedItemContainer">oslc_promcode:managedItemContainer</a> is an RDF property.</p><p>managedItemContainer is a relation between a Project resource and a ManagedItemContainer resource.</p><div class="has-domain">
<strong>Has domain:</strong>
<ul>
<li>
<a href="#vocab_Project">oslc_promcode:Project</a>
</li>
</ul>
</div><div class="has-range">
<strong>Has range:</strong>
<ul>
<li>
<a href="#vocab_ManagedItemContainer">oslc_promcode:ManagedItemContainer</a>
</li>
</ul>
</div>

###Measure{#vocab_Measure}
<p>
<a href="#vocab_Measure">oslc_promcode:Measure</a> is an RDF class.</p><p>A Measure resource represents an observation of some measurable aspect of an Artifact resource. </p><div class="is-domain-of">
<strong>Is domain of:</strong>
<ul>
<li>
<a href="#vocab_metric">oslc_promcode:metric</a>
</li>
<li>
<a href="#vocab_unitOfMeasure">oslc_promcode:unitOfMeasure</a>
</li>
<li>
<a href="#vocab_value">oslc_promcode:value</a>
</li>
</ul>
</div><div class="is-range-of">
<strong>Is range of:</strong>
<ul>
<li>
<a href="#vocab_observes">oslc_promcode:observes</a>
</li>
</ul>
</div>

###Measurement{#vocab_Measurement}
<p>
<a href="#vocab_Measurement">oslc_promcode:Measurement</a> is an RDF class.</p><p>A Measurement resource links between an Artifact resource and its actual measures. It also has the date on which the measures are taken.</p><div class="is-domain-of">
<strong>Is domain of:</strong>
<ul>
<li>
<a href="#vocab_date">oslc_promcode:date</a>
</li>
<li>
<a href="#vocab_measures">oslc_promcode:measures</a>
</li>
<li>
<a href="#vocab_observes">oslc_promcode:observes</a>
</li>
</ul>
</div>

###MeasurementContainer{#vocab_MeasurementContainer}
<p>
<a href="#vocab_MeasurementContainer">oslc_promcode:MeasurementContainer</a> is an RDF class.</p><p>A MeasurementContainer resource is a container for Measurement resources. &#13;
A Measurement resource can be created by sending an HTTP POST request to a MeasurementContainer resource.</p><div class="is-range-of">
<strong>Is range of:</strong>
<ul>
<li>
<a href="#vocab_measurementContainer">oslc_promcode:measurementContainer</a>
</li>
</ul>
</div>

###measurementContainer{#vocab_measurementContainer}
<p>
<a href="#vocab_measurementContainer">oslc_promcode:measurementContainer</a> is an RDF property.</p><p>measurementContainer is a relation between an Artifact resource and a MeasurementContainer resource.</p><div class="has-domain">
<strong>Has domain:</strong>
<ul>
<li>
<a href="#vocab_Artifact">oslc_promcode:Artifact</a>
</li>
</ul>
</div><div class="has-range">
<strong>Has range:</strong>
<ul>
<li>
<a href="#vocab_MeasurementContainer">oslc_promcode:MeasurementContainer</a>
</li>
</ul>
</div>

###measures{#vocab_measures}
<p>
<a href="#vocab_measures">oslc_promcode:measures</a> is an RDF property.</p><p>measures is a relation between a Measurement resource and an Artifact resource.&#13;
</p><div class="has-domain">
<strong>Has domain:</strong>
<ul>
<li>
<a href="#vocab_Measurement">oslc_promcode:Measurement</a>
</li>
</ul>
</div><div class="has-range">
<strong>Has range:</strong>
<ul>
<li>
<a href="#vocab_Artifact">oslc_promcode:Artifact</a>
</li>
</ul>
</div>

###metric{#vocab_metric}
<p>
<a href="#vocab_metric">oslc_promcode:metric</a> is an RDF property.</p><p>metric is a relation between a Measure resource and a Metric resource.&#13;
It defines type of size of the measure described by the Measure resource. </p><div class="has-domain">
<strong>Has domain:</strong>
<ul>
<li>
<a href="#vocab_Measure">oslc_promcode:Measure</a>
</li>
</ul>
</div>

###metricOfScopeItemSize{#vocab_metricOfScopeItemSize}
<p>
<a href="#vocab_metricOfScopeItemSize">oslc_promcode:metricOfScopeItemSize</a> is an RDF property.</p><p>metricOfScopeItemSize is a relation between a Project resource and a Metric resource.&#13;
It defines metric of size which all the ScopeItem resources in the project refer to. </p><div class="has-domain">
<strong>Has domain:</strong>
<ul>
<li>
<a href="#vocab_Project">oslc_promcode:Project</a>
</li>
</ul>
</div>

###observes{#vocab_observes}
<p>
<a href="#vocab_observes">oslc_promcode:observes</a> is an RDF property.</p><p>observes is a relation between a Measurement resource and a Measure resource.&#13;
One Measurement resource observes zero or many Measure resources.</p><div class="has-domain">
<strong>Has domain:</strong>
<ul>
<li>
<a href="#vocab_Measurement">oslc_promcode:Measurement</a>
</li>
</ul>
</div><div class="has-range">
<strong>Has range:</strong>
<ul>
<li>
<a href="#vocab_Measure">oslc_promcode:Measure</a>
</li>
</ul>
</div>

###Plan{#vocab_Plan}
<p>
<a href="#vocab_Plan">oslc_promcode:Plan</a> is an RDF class.</p><p>A Plan resource is a collection of ScopeItem resources, WorkItem resources and Artifact resources with associated Measure resources that is agreed on between the acquirer and suppliers at project initiation. &#13;
</p><div class="is-subclass-of">
<strong>Is subclass of:</strong>
<ul>
<li>
<a href="#vocab_ManagedItemCollection">oslc_promcode:ManagedItemCollection</a>
</li>
</ul>
</div><div class="is-range-of">
<strong>Is range of:</strong>
<ul>
<li>
<a href="#vocab_correspondsTo">oslc_promcode:correspondsTo</a>
</li>
</ul>
</div>

###PlanContainer{#vocab_PlanContainer}
<p>
<a href="#vocab_PlanContainer">oslc_promcode:PlanContainer</a> is an RDF class.</p><p>A PlanContainer resource is a container for Plan resources. &#13;
A Plan resource can be created by sending an HTTP POST request to a PlanContainer resource.</p><div class="is-range-of">
<strong>Is range of:</strong>
<ul>
<li>
<a href="#vocab_planContainer">oslc_promcode:planContainer</a>
</li>
</ul>
</div>

###planContainer{#vocab_planContainer}
<p>
<a href="#vocab_planContainer">oslc_promcode:planContainer</a> is an RDF property.</p><p>planContainer is a relation between a Project resource and a PlanContainer resource.</p><div class="has-domain">
<strong>Has domain:</strong>
<ul>
<li>
<a href="#vocab_Project">oslc_promcode:Project</a>
</li>
</ul>
</div><div class="has-range">
<strong>Has range:</strong>
<ul>
<li>
<a href="#vocab_PlanContainer">oslc_promcode:PlanContainer</a>
</li>
</ul>
</div>

###plannedEndDate{#vocab_plannedEndDate}
<p>
<a href="#vocab_plannedEndDate">oslc_promcode:plannedEndDate</a> is an RDF property.</p><p>plannedEndDate is  either a property of a WorkItem resource or a Project resource.&#13;
It is the planned end date of the work described by the WorkItem resource or of the project described by the Project resource.&#13;
Its value is a date-time.</p><div class="has-domain">
<strong>Has domain:</strong>
<ul>
<li>
<a href="#vocab_WorkItem">oslc_promcode:WorkItem</a>
</li>
</ul>
</div>

###plannedSize{#vocab_plannedSize}
<p>
<a href="#vocab_plannedSize">oslc_promcode:plannedSize</a> is an RDF property.</p><p>plannedSize is a property on the estimated development size of the scope described by a ScopeItem resource.</p><div class="has-domain">
<strong>Has domain:</strong>
<ul>
<li>
<a href="#vocab_ScopeItem">oslc_promcode:ScopeItem</a>
</li>
</ul>
</div>

###plannedStartDate{#vocab_plannedStartDate}
<p>
<a href="#vocab_plannedStartDate">oslc_promcode:plannedStartDate</a> is an RDF property.</p><p>plannedStartDate is either a property of a WorkItem resource or a Project resource.&#13;
It is the planned start date of the work defined by the WorkItem resource or of the project defined by the Project resource.&#13;
Its value is a date-time.</p><div class="has-domain">
<strong>Has domain:</strong>
<ul>
<li>
<a href="#vocab_WorkItem">oslc_promcode:WorkItem</a>
</li>
</ul>
</div>

###producedFor{#vocab_producedFor}
<p>
<a href="#vocab_producedFor">oslc_promcode:producedFor</a> is an RDF property.</p><p>producedFor is a relation between an Artifact resource and a ScopeItem resource or WorkItem resources.&#13;
Artifact resources are produced as deliverables of the scope defined by a ScopeItem resource or the result of implementing the work described by a WorkItem resource. </p><div class="has-domain">
<strong>Has domain:</strong>
<ul>
<li>
<a href="#vocab_Artifact">oslc_promcode:Artifact</a>
</li>
</ul>
</div><div class="has-range">
<strong>Has range:</strong>
<ul>
<li>
<a href="#vocab_ScopeItem">oslc_promcode:ScopeItem</a>
</li>
<li>
<a href="#vocab_WorkItem">oslc_promcode:WorkItem</a>
</li>
</ul>
</div>

###Project{#vocab_Project}
<p>
<a href="#vocab_Project">oslc_promcode:Project</a> is an RDF class.</p><p>A Project resource represents the information of the project including the name of the project, the descriptions of the project, and progress of the project. &#13;
A Project resource also specifies the metric and the unit type of size of ScopeItems because they should be unique in a project.</p><div class="is-domain-of">
<strong>Is domain of:</strong>
<ul>
<li>
<a href="#vocab_actualEndDate">oslc_promcode:actualEndDate</a>
</li>
<li>
<a href="#vocab_actualStartDate">oslc_promcode:actualStartDate</a>
</li>
<li>
<a href="#vocab_issueCollectionContainer">oslc_promcode:issueCollectionContainer</a>
</li>
<li>
<a href="#vocab_managedItemContainer">oslc_promcode:managedItemContainer</a>
</li>
<li>
<a href="#vocab_metricOfScopeItemSize">oslc_promcode:metricOfScopeItemSize</a>
</li>
<li>
<a href="#vocab_planContainer">oslc_promcode:planContainer</a>
</li>
<li>
<a href="#vocab_reportContainer">oslc_promcode:reportContainer</a>
</li>
<li>
<a href="#vocab_riskCollectionContainer">oslc_promcode:riskCollectionContainer</a>
</li>
<li>
<a href="#vocab_unitOfScopeItemSize">oslc_promcode:unitOfScopeItemSize</a>
</li>
</ul>
</div><div class="is-range-of">
<strong>Is range of:</strong>
<ul>
<li>
<a href="#vocab_belongsTo">oslc_promcode:belongsTo</a>
</li>
</ul>
</div>

###ProjectContainer{#vocab_ProjectContainer}
<p>
<a href="#vocab_ProjectContainer">oslc_promcode:ProjectContainer</a> is an RDF class.</p><p>A ProjectContainer resource is a container for Project resources. &#13;
A Project resource can be created by sending an HTTP POST request to a ProjectContainer resource.</p>

###raisedBy{#vocab_raisedBy}
<p>
<a href="#vocab_raisedBy">oslc_promcode:raisedBy</a> is an RDF property.</p><p>raisedBy is a relation between an Issue resource and ManagedItem resources.&#13;
An Issue resource may be raised by one or more ManagedItem resources.</p><div class="has-domain">
<strong>Has domain:</strong>
<ul>
<li>
<a href="#vocab_Issue">oslc_promcode:Issue</a>
</li>
</ul>
</div><div class="has-range">
<strong>Has range:</strong>
<ul>
<li>
<a href="#vocab_ManagedItem">oslc_promcode:ManagedItem</a>
</li>
</ul>
</div>

###raisedDate{#vocab_raisedDate}
<p>
<a href="#vocab_raisedDate">oslc_promcode:raisedDate</a> is an RDF property.</p><p>raisedDate is an optional property of an Issue resource.&#13;
It is the raised date of the Issue resource.&#13;
Its value is a dateTime.</p><div class="has-domain">
<strong>Has domain:</strong>
<ul>
<li>
<a href="#vocab_Issue">oslc_promcode:Issue</a>
</li>
</ul>
</div>

###Report{#vocab_Report}
<p>
<a href="#vocab_Report">oslc_promcode:Report</a> is an RDF class.</p><p>A Report resource is a collection, or a snapshot, of ManagedItems which is submitted by a supplier for project report. &#13;
A Report resource is a ManagedItemCollection resource which collects ScopeItem resources, WorkItem resources, and Artifact resources together with associated Measurements and Measures. &#13;
It represents the status of the project on a given date as a collection of the resources selected with the latest content.</p><div class="is-subclass-of">
<strong>Is subclass of:</strong>
<ul>
<li>
<a href="#vocab_ManagedItemCollection">oslc_promcode:ManagedItemCollection</a>
</li>
</ul>
</div><div class="is-domain-of">
<strong>Is domain of:</strong>
<ul>
<li>
<a href="#vocab_correspondsTo">oslc_promcode:correspondsTo</a>
</li>
</ul>
</div>

###ReportContainer{#vocab_ReportContainer}
<p>
<a href="#vocab_ReportContainer">oslc_promcode:ReportContainer</a> is an RDF class.</p><p>A ReportContainer resource is a container for Report resources. &#13;
A Report resource can be created by sending an HTTP POST request to a ReportContainer resource.</p><div class="is-range-of">
<strong>Is range of:</strong>
<ul>
<li>
<a href="#vocab_reportContainer">oslc_promcode:reportContainer</a>
</li>
</ul>
</div>

###reportContainer{#vocab_reportContainer}
<p>
<a href="#vocab_reportContainer">oslc_promcode:reportContainer</a> is an RDF property.</p><p>reportContainer is a relation between a Project resource and a ReportContainer resource.</p><div class="has-domain">
<strong>Has domain:</strong>
<ul>
<li>
<a href="#vocab_Project">oslc_promcode:Project</a>
</li>
</ul>
</div><div class="has-range">
<strong>Has range:</strong>
<ul>
<li>
<a href="#vocab_ReportContainer">oslc_promcode:ReportContainer</a>
</li>
</ul>
</div>

###representedBy{#vocab_representedBy}
<p>
<a href="#vocab_representedBy">oslc_promcode:representedBy</a> is an RDF property.</p><p>representedBy is a relation between a WorkItem and a person in charge.&#13;
A work item may be represented by a person who acts as the contact for the WorkItem resource.&#13;
The person is responsible for the progress of the WorkItem resource.&#13;
The person may or may not actually do the required work.</p><div class="has-domain">
<strong>Has domain:</strong>
<ul>
<li>
<a href="#vocab_WorkItem">oslc_promcode:WorkItem</a>
</li>
</ul>
</div><div class="has-range">
<strong>Has range:</strong>
<ul>
<li>
<a href="http://xmlns.com/foaf/0.1/Person">foaf:Person</a>
</li>
</ul>
</div>

###requiredBy{#vocab_requiredBy}
<p>
<a href="#vocab_requiredBy">oslc_promcode:requiredBy</a> is an RDF property.</p><p>requiredBy is a relation either between a WorkItem resource and an Artifact resource, or between a WorkItem resource and a ScopeItem resource.&#13;
A WorkItem resource, such as reviewing design, is required by producing an Artifact resource such as a review record.&#13;
A WorkItem resource may also be required to implement the scope described by a ScopeItem resource.&#13;
</p><div class="has-domain">
<strong>Has domain:</strong>
<ul>
<li>
<a href="#vocab_WorkItem">oslc_promcode:WorkItem</a>
</li>
</ul>
</div><div class="has-range">
<strong>Has range:</strong>
<ul>
<li>
<a href="#vocab_Artifact">oslc_promcode:Artifact</a>
</li>
<li>
<a href="#vocab_ScopeItem">oslc_promcode:ScopeItem</a>
</li>
</ul>
</div>

###Risk{#vocab_Risk}
<p>
<a href="#vocab_Risk">oslc_promcode:Risk</a> is an RDF class.</p><p>A Risk resource represents a potential problem that must be controlled in order to meet the objectives&#13;
of a project. &#13;
Shared risks between an acquirer and a supplier must be managed.&#13;
Internal risks which must be resolved by a supplier alone may not be shared.&#13;
Failure to control the situation may result in negative&#13;
consequences for the project, such as a schedule delay.</p><div class="is-subclass-of">
<strong>Is subclass of:</strong>
<ul>
<li>
<a href="#vocab_ManagedItem">oslc_promcode:ManagedItem</a>
</li>
</ul>
</div><div class="is-domain-of">
<strong>Is domain of:</strong>
<ul>
<li>
<a href="#vocab_identifiedBy">oslc_promcode:identifiedBy</a>
</li>
</ul>
</div>

###RiskCollection{#vocab_RiskCollection}
<p>
<a href="#vocab_RiskCollection">oslc_promcode:RiskCollection</a> is an RDF class.</p><p>A RiskCollection resource is a collection of shared risks.&#13;
Shared risks of resolved status continue to be included in the collection.&#13;
Only risk resources can be collected in a RiskCollection resource.&#13;
It may collect all Risks of the Project on a specific date, however, it also may collect Risk resources of some category, such as certain status, certain priority, those related to a specific ScopeItem resource, and so on.</p><div class="is-subclass-of">
<strong>Is subclass of:</strong>
<ul>
<li>
<a href="#vocab_ManagedItemCollection">oslc_promcode:ManagedItemCollection</a>
</li>
</ul>
</div>

###RiskCollectionContainer{#vocab_RiskCollectionContainer}
<p>
<a href="#vocab_RiskCollectionContainer">oslc_promcode:RiskCollectionContainer</a> is an RDF class.</p><p>A RiskCollectionContainer resource is a container for RiskCollection resources. &#13;
A RiskCollection resource can be created by sending an HTTP POST request to a RiskCollectionContainer resource.</p><div class="is-range-of">
<strong>Is range of:</strong>
<ul>
<li>
<a href="#vocab_riskCollectionContainer">oslc_promcode:riskCollectionContainer</a>
</li>
</ul>
</div>

###riskCollectionContainer{#vocab_riskCollectionContainer}
<p>
<a href="#vocab_riskCollectionContainer">oslc_promcode:riskCollectionContainer</a> is an RDF property.</p><p>riskCollectionContainer is a relation between a Project resource and a RiskCollectionContainer resource.</p><div class="has-domain">
<strong>Has domain:</strong>
<ul>
<li>
<a href="#vocab_Project">oslc_promcode:Project</a>
</li>
</ul>
</div><div class="has-range">
<strong>Has range:</strong>
<ul>
<li>
<a href="#vocab_RiskCollectionContainer">oslc_promcode:RiskCollectionContainer</a>
</li>
</ul>
</div>

###ScopeItem{#vocab_ScopeItem}
<p>
<a href="#vocab_ScopeItem">oslc_promcode:ScopeItem</a> is an RDF class.</p><p>A ScopeItem resource defines the scope of the work to be included in or excluded in a project. &#13;
It defines the binding between an acquirer and a supplier for the project.</p><div class="is-subclass-of">
<strong>Is subclass of:</strong>
<ul>
<li>
<a href="#vocab_ManagedItem">oslc_promcode:ManagedItem</a>
</li>
</ul>
</div><div class="is-domain-of">
<strong>Is domain of:</strong>
<ul>
<li>
<a href="#vocab_actualSize">oslc_promcode:actualSize</a>
</li>
<li>
<a href="#vocab_plannedSize">oslc_promcode:plannedSize</a>
</li>
</ul>
</div><div class="is-range-of">
<strong>Is range of:</strong>
<ul>
<li>
<a href="#vocab_producedFor">oslc_promcode:producedFor</a>
</li>
<li>
<a href="#vocab_requiredBy">oslc_promcode:requiredBy</a>
</li>
</ul>
</div>

###stateOfIssue{#vocab_stateOfIssue}
<p>
<a href="#vocab_stateOfIssue">oslc_promcode:stateOfIssue</a> is an RDF property.</p><p>stateOfIssue is a relation between an Issue and a State.&#13;
A State resource describes a set of values which represent state of the Issue resource.</p><div class="has-domain">
<strong>Has domain:</strong>
<ul>
<li>
<a href="#vocab_Issue">oslc_promcode:Issue</a>
</li>
</ul>
</div>

###stateOfRisk{#vocab_stateOfRisk}
<p>
<a href="#vocab_stateOfRisk">oslc_promcode:stateOfRisk</a> is an RDF property.</p><p>stateOfRisk is a relation between a Risk and a State.&#13;
A State resource describes a set of values which represent state of the Risk resource.</p><div class="has-domain">
<strong>Has domain:</strong>
<ul>
<li>
<a href="#vocab_Issue">oslc_promcode:Issue</a>
</li>
</ul>
</div>

###targets{#vocab_targets}
<p>
<a href="#vocab_targets">oslc_promcode:targets</a> is an RDF property.</p><p>targets is a relation between an Artifact resource and a Measure resource. The Measure resource is an inline resource of the Artifact resource.</p><div class="has-domain">
<strong>Has domain:</strong>
<ul>
<li>
<a href="#vocab_Artifact">oslc_promcode:Artifact</a>
</li>
</ul>
</div>

###unitOfMeasure{#vocab_unitOfMeasure}
<p>
<a href="#vocab_unitOfMeasure">oslc_promcode:unitOfMeasure</a> is an RDF property.</p><p>unitOfMeasure is a relation between a Measure and a UnitOfMeasure. &#13;
It is unit of volume. &#13;
If an acquirer sums up same type of measures in a report, the value should be converted according to the unit.</p><div class="has-domain">
<strong>Has domain:</strong>
<ul>
<li>
<a href="#vocab_Measure">oslc_promcode:Measure</a>
</li>
</ul>
</div>

###unitOfScopeItemSize{#vocab_unitOfScopeItemSize}
<p>
<a href="#vocab_unitOfScopeItemSize">oslc_promcode:unitOfScopeItemSize</a> is an RDF property.</p><p>unitOfScopeItemSize is a relation between a Project resource and a UnitOfMeasure resource. &#13;
It is the unit of volume. &#13;
It defines volume of size which all the ScopeItem resources in the project refer to. </p><div class="has-domain">
<strong>Has domain:</strong>
<ul>
<li>
<a href="#vocab_Project">oslc_promcode:Project</a>
</li>
</ul>
</div>

###value{#vocab_value}
<p>
<a href="#vocab_value">oslc_promcode:value</a> is an RDF property.</p><p>value is a property of a Measure resource.&#13;
It is either the actual value of a Measurement resource or criteria value of an Artifact resource.</p><div class="has-domain">
<strong>Has domain:</strong>
<ul>
<li>
<a href="#vocab_Measure">oslc_promcode:Measure</a>
</li>
</ul>
</div>

###WorkItem{#vocab_WorkItem}
<p>
<a href="#vocab_WorkItem">oslc_promcode:WorkItem</a> is an RDF class.</p><p>A WorkItem resource describes the work to be performed in a contract. &#13;
It adds details to the description of work that is described by a ScopeItem resource.&#13;
These details typically include cost, schedule, and resource requirements.&#13;
The set of all WorkItem resources in a project may form a work breakdown structure.</p><div class="is-subclass-of">
<strong>Is subclass of:</strong>
<ul>
<li>
<a href="#vocab_ManagedItem">oslc_promcode:ManagedItem</a>
</li>
</ul>
</div><div class="is-domain-of">
<strong>Is domain of:</strong>
<ul>
<li>
<a href="#vocab_actualEndDate">oslc_promcode:actualEndDate</a>
</li>
<li>
<a href="#vocab_actualStartDate">oslc_promcode:actualStartDate</a>
</li>
<li>
<a href="#vocab_plannedEndDate">oslc_promcode:plannedEndDate</a>
</li>
<li>
<a href="#vocab_plannedStartDate">oslc_promcode:plannedStartDate</a>
</li>
<li>
<a href="#vocab_representedBy">oslc_promcode:representedBy</a>
</li>
<li>
<a href="#vocab_requiredBy">oslc_promcode:requiredBy</a>
</li>
</ul>
</div><div class="is-range-of">
<strong>Is range of:</strong>
<ul>
<li>
<a href="#vocab_producedFor">oslc_promcode:producedFor</a>
</li>
</ul>
</div>
