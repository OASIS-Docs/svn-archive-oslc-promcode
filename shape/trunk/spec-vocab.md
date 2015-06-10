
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
<a href="#Artifact">Artifact</a>, <a href="#Issue">Issue</a>, <a href="#IssueCollection">IssueCollection</a>, <a href="#IssueCollectionContainer">IssueCollectionContainer</a>, <a href="#ManagedItem">ManagedItem</a>, <a href="#ManagedItemCollection">ManagedItemCollection</a>, <a href="#ManagedItemContainer">ManagedItemContainer</a>, <a href="#Measure">Measure</a>, <a href="#Measurement">Measurement</a>, <a href="#MeasurementContainer">MeasurementContainer</a>, <a href="#Plan">Plan</a>, <a href="#PlanContainer">PlanContainer</a>, <a href="#Project">Project</a>, <a href="#ProjectContainer">ProjectContainer</a>, <a href="#Report">Report</a>, <a href="#ReportContainer">ReportContainer</a>, <a href="#Risk">Risk</a>, <a href="#RiskCollection">RiskCollection</a>, <a href="#RiskCollectionContainer">RiskCollectionContainer</a>, <a href="#ScopeItem">ScopeItem</a>, <a href="#Target">Target</a>, <a href="#WorkItem">WorkItem</a>
</p>
								

###RDF Properties in this namespace{#rdf-properties-in-this-namespace}
<p>
<a href="#actualEndDate">actualEndDate</a>, <a href="#actualSize">actualSize</a>, <a href="#actualStartDate">actualStartDate</a>, <a href="#belongsTo">belongsTo</a>, <a href="#collects">collects</a>, <a href="#correspondsTo">correspondsTo</a>, <a href="#date">date</a>, <a href="#definedFor">definedFor</a>, <a href="#determines">determines</a>, <a href="#identifiedBy">identifiedBy</a>, <a href="#identifiedDate">identifiedDate</a>, <a href="#issueCollectionContainer">issueCollectionContainer</a>, <a href="#managedItemContainer">managedItemContainer</a>, <a href="#measurementContainer">measurementContainer</a>, <a href="#measures">measures</a>, <a href="#metric">metric</a>, <a href="#metricOfScopeItemSize">metricOfScopeItemSize</a>, <a href="#observes">observes</a>, <a href="#planContainer">planContainer</a>, <a href="#plannedEndDate">plannedEndDate</a>, <a href="#plannedSize">plannedSize</a>, <a href="#plannedStartDate">plannedStartDate</a>, <a href="#producedFor">producedFor</a>, <a href="#raisedBy">raisedBy</a>, <a href="#raisedDate">raisedDate</a>, <a href="#reportContainer">reportContainer</a>, <a href="#representedBy">representedBy</a>, <a href="#requiredBy">requiredBy</a>, <a href="#riskCollectionContainer">riskCollectionContainer</a>, <a href="#stateOfIssue">stateOfIssue</a>, <a href="#stateOfRisk">stateOfRisk</a>, <a href="#unitOfMeasure">unitOfMeasure</a>, <a href="#unitOfScopeItemSize">unitOfScopeItemSize</a>, <a href="#value">value</a>
</p>

###actualEndDate{#actualEndDate}
<p>
<a href="#actualEndDate">oslc_promcode:actualEndDate</a> is an RDF property.</p><p>actualEndDate is either a property of a WorkItem or a Project. It is the actual end date of the work item or the project. Its value is a date-time.</p><div class="has-domain">
<strong>Has domain:</strong>
<ul>
<li>
<a href="#Project">oslc_promcode:Project</a>
</li>
<li>
<a href="#WorkItem">oslc_promcode:WorkItem</a>
</li>
</ul>
</div>

###actualSize{#actualSize}
<p>
<a href="#actualSize">oslc_promcode:actualSize</a> is an RDF property.</p><p>actualSize is a property actual development scale for a ScopItem.</p><div class="has-domain">
<strong>Has domain:</strong>
<ul>
<li>
<a href="#ScopeItem">oslc_promcode:ScopeItem</a>
</li>
</ul>
</div>

###actualStartDate{#actualStartDate}
<p>
<a href="#actualStartDate">oslc_promcode:actualStartDate</a> is an RDF property.</p><p>actualStartDate is  either a property of a WorkItem or a Project.&#13;
It is the actual start date of the work item or the project.&#13;
Its value is a date-time.</p><div class="has-domain">
<strong>Has domain:</strong>
<ul>
<li>
<a href="#Project">oslc_promcode:Project</a>
</li>
<li>
<a href="#WorkItem">oslc_promcode:WorkItem</a>
</li>
</ul>
</div>

###Artifact{#Artifact}
<p>
<a href="#Artifact">oslc_promcode:Artifact</a> is an RDF class.</p><p>An Artifact resource is a work product that is produced in a Project such as design documents, source code, test report, and so on.&#13;
An artifact may be physical or digital.</p><div class="is-subclass-of">
<strong>Is subclass of:</strong>
<ul>
<li>
<a href="#ManagedItem">oslc_promcode:ManagedItem</a>
</li>
</ul>
</div><div class="is-domain-of">
<strong>Is domain of:</strong>
<ul>
<li>
<a href="#measurementContainer">oslc_promcode:measurementContainer</a>
</li>
<li>
<a href="#producedFor">oslc_promcode:producedFor</a>
</li>
</ul>
</div><div class="is-range-of">
<strong>Is range of:</strong>
<ul>
<li>
<a href="#definedFor">oslc_promcode:definedFor</a>
</li>
<li>
<a href="#measures">oslc_promcode:measures</a>
</li>
<li>
<a href="#requiredBy">oslc_promcode:requiredBy</a>
</li>
</ul>
</div>

###belongsTo{#belongsTo}
<p>
<a href="#belongsTo">oslc_promcode:belongsTo</a> is an RDF property.</p><p>belongsTo is a relation between ManagedItemCollections and a Project. &#13;
A project has several snapshots until completion. &#13;
Sometimes a supplier or an acquirer operates several projects in parallel. &#13;
The supplier or the acquirer identifies which snapshot should belong to a Project. </p><div class="has-domain">
<strong>Has domain:</strong>
<ul>
<li>
<a href="#ManagedItemCollection">oslc_promcode:ManagedItemCollection</a>
</li>
</ul>
</div><div class="has-range">
<strong>Has range:</strong>
<ul>
<li>
<a href="#Project">oslc_promcode:Project</a>
</li>
</ul>
</div>

###collects{#collects}
<p>
<a href="#collects">oslc_promcode:collects</a> is an RDF property.</p><p>collects is a relation between a ManagedItemCollection and ManagedItems. &#13;
Subclass of ManagedItemCollection such as Plan or Report collects any combination of subclass such as ScopeItem, WorkItem or Artifact.&#13;
On the other hand, IssueCollection collecs only Issues. RiskCollection collects only Risks.</p><div class="has-domain">
<strong>Has domain:</strong>
<ul>
<li>
<a href="#ManagedItemCollection">oslc_promcode:ManagedItemCollection</a>
</li>
</ul>
</div><div class="has-range">
<strong>Has range:</strong>
<ul>
<li>
<a href="#ManagedItem">oslc_promcode:ManagedItem</a>
</li>
</ul>
</div>

###correspondsTo{#correspondsTo}
<p>
<a href="#correspondsTo">oslc_promcode:correspondsTo</a> is an RDF property.</p><p>correspondsTo is a relation between a Plan and a Report. &#13;
A Report has at most one correspondsTo relation to the corresponding Plan. &#13;
If the Plan is changed, a Report is submitted to the new Plan</p><div class="has-domain">
<strong>Has domain:</strong>
<ul>
<li>
<a href="#Report">oslc_promcode:Report</a>
</li>
</ul>
</div><div class="has-range">
<strong>Has range:</strong>
<ul>
<li>
<a href="#Plan">oslc_promcode:Plan</a>
</li>
</ul>
</div>

###date{#date}
<p>
<a href="#date">oslc_promcode:date</a> is an RDF property.</p><p>date is either a property of Measurements or ManagementItemCollection.&#13;
It is the date on which an Artifact is measured in case of Measurements.&#13;
It is the date on which ManagedItemCollection collects ManagedItems.</p><div class="has-domain">
<strong>Has domain:</strong>
<ul>
<li>
<a href="#ManagedItemCollection">oslc_promcode:ManagedItemCollection</a>
</li>
<li>
<a href="#Measurement">oslc_promcode:Measurement</a>
</li>
</ul>
</div>

###definedFor{#definedFor}
<p>
<a href="#definedFor">oslc_promcode:definedFor</a> is an RDF property.</p><p>definedFor is a relation between a Target and an Artifact. &#13;
Before project execution, an acquirer and a supplier define a criterion for an artifact. &#13;
The criterion may relate quality assurance. &#13;
The supplier makes effort to achieve the criteria until project completion. &#13;
Some artifacts may have no criterion. </p><div class="has-domain">
<strong>Has domain:</strong>
<ul>
<li>
<a href="#Target">oslc_promcode:Target</a>
</li>
</ul>
</div><div class="has-range">
<strong>Has range:</strong>
<ul>
<li>
<a href="#Artifact">oslc_promcode:Artifact</a>
</li>
</ul>
</div>

###determines{#determines}
<p>
<a href="#determines">oslc_promcode:determines</a> is an RDF property.</p><p>determins is a relation between a Target and Measures. &#13;
Before project execution, an acquirer and a supplier determine what type of measure should be used for each target artifact. &#13;
Once selected, these measures are traced until project completion.</p><div class="has-domain">
<strong>Has domain:</strong>
<ul>
<li>
<a href="#Target">oslc_promcode:Target</a>
</li>
</ul>
</div><div class="has-range">
<strong>Has range:</strong>
<ul>
<li>
<a href="#Measure">oslc_promcode:Measure</a>
</li>
</ul>
</div>

###identifiedBy{#identifiedBy}
<p>
<a href="#identifiedBy">oslc_promcode:identifiedBy</a> is an RDF property.</p><p>identifiedBy is a relation between a Risk and ManagedItems.&#13;
A Risk may be identified by one or more ManagedItems.</p><div class="has-domain">
<strong>Has domain:</strong>
<ul>
<li>
<a href="#Risk">oslc_promcode:Risk</a>
</li>
</ul>
</div><div class="has-range">
<strong>Has range:</strong>
<ul>
<li>
<a href="#ManagedItem">oslc_promcode:ManagedItem</a>
</li>
</ul>
</div>

###identifiedDate{#identifiedDate}
<p>
<a href="#identifiedDate">oslc_promcode:identifiedDate</a> is an RDF property.</p><p>identifiedDate is an optional property of a Risk.&#13;
It is the identified date of the Risk.&#13;
Its value is a date-time.</p><div class="has-domain">
<strong>Has domain:</strong>
<ul>
<li>
<a href="#Issue">oslc_promcode:Issue</a>
</li>
</ul>
</div>

###Issue{#Issue}
<p>
<a href="#Issue">oslc_promcode:Issue</a> is an RDF class.</p><p>An Issue resource is a situation that must be resolved in order to meet the objectives&#13;
of a project. Shared issues between an acquirer and a supplier must be managed.&#13;
Internal issues which can be resolved only by supplier may not be shared.&#13;
Failure to resolve the situation may result in negative&#13;
consequences for the Project, such as a schedule delay.</p><div class="is-subclass-of">
<strong>Is subclass of:</strong>
<ul>
<li>
<a href="#ManagedItem">oslc_promcode:ManagedItem</a>
</li>
</ul>
</div><div class="is-domain-of">
<strong>Is domain of:</strong>
<ul>
<li>
<a href="#identifiedDate">oslc_promcode:identifiedDate</a>
</li>
<li>
<a href="#raisedBy">oslc_promcode:raisedBy</a>
</li>
<li>
<a href="#raisedDate">oslc_promcode:raisedDate</a>
</li>
<li>
<a href="#stateOfIssue">oslc_promcode:stateOfIssue</a>
</li>
<li>
<a href="#stateOfRisk">oslc_promcode:stateOfRisk</a>
</li>
</ul>
</div>

###IssueCollection{#IssueCollection}
<p>
<a href="#IssueCollection">oslc_promcode:IssueCollection</a> is an RDF class.</p><p>An IssueCollection resource is a collection of shared issues.&#13;
Shared issues of resolved status continue to be included in the collection.&#13;
Only issue resources can be hold in an IssueCollection as a snapshot.&#13;
It may collects all Issues of the Project on a specific date, however, it also may collect Issues of some category, such as status, priority, related ScopeItem, and so on.</p><div class="is-subclass-of">
<strong>Is subclass of:</strong>
<ul>
<li>
<a href="#ManagedItemCollection">oslc_promcode:ManagedItemCollection</a>
</li>
</ul>
</div>

###IssueCollectionContainer{#IssueCollectionContainer}
<p>
<a href="#IssueCollectionContainer">oslc_promcode:IssueCollectionContainer</a> is an RDF class.</p><p>An IssueCollectionContainer resource is a container for an IssueCollection resources. &#13;
An IssueCollection resource can be created by sending an HTTP POST request to an IssueCollectionContainer resource.</p><div class="is-range-of">
<strong>Is range of:</strong>
<ul>
<li>
<a href="#issueCollectionContainer">oslc_promcode:issueCollectionContainer</a>
</li>
</ul>
</div>

###issueCollectionContainer{#issueCollectionContainer}
<p>
<a href="#issueCollectionContainer">oslc_promcode:issueCollectionContainer</a> is an RDF property.</p><p>issueCollectionContainer is a relation between a Project and an IssueCollectionContainer.</p><div class="has-domain">
<strong>Has domain:</strong>
<ul>
<li>
<a href="#Project">oslc_promcode:Project</a>
</li>
</ul>
</div><div class="has-range">
<strong>Has range:</strong>
<ul>
<li>
<a href="#IssueCollectionContainer">oslc_promcode:IssueCollectionContainer</a>
</li>
</ul>
</div>

###ManagedItem{#ManagedItem}
<p>
<a href="#ManagedItem">oslc_promcode:ManagedItem</a> is an RDF class.</p><p>A ManageItem resource is a super class which abstracts five kinds of managed entities, that is, ScopeItem, WorkItem, Artifact, Issue, and Risk.</p><div class="has-subclass">
<strong>Has subclass:</strong>
<ul>
<li>
<a href="#Artifact">oslc_promcode:Artifact</a>
</li>
<li>
<a href="#Issue">oslc_promcode:Issue</a>
</li>
<li>
<a href="#Risk">oslc_promcode:Risk</a>
</li>
<li>
<a href="#ScopeItem">oslc_promcode:ScopeItem</a>
</li>
<li>
<a href="#WorkItem">oslc_promcode:WorkItem</a>
</li>
</ul>
</div><div class="is-range-of">
<strong>Is range of:</strong>
<ul>
<li>
<a href="#collects">oslc_promcode:collects</a>
</li>
<li>
<a href="#identifiedBy">oslc_promcode:identifiedBy</a>
</li>
<li>
<a href="#raisedBy">oslc_promcode:raisedBy</a>
</li>
</ul>
</div>

###ManagedItemCollection{#ManagedItemCollection}
<p>
<a href="#ManagedItemCollection">oslc_promcode:ManagedItemCollection</a> is an RDF class.</p><p>A ManagedItemCollection resource is a collection of ManagedItems with a specific concern. &#13;
Any type of ManagedItems, that is, ScopeItems, WorkItems, Artifacts, Issues, or Risks can be collected in a ManagedItemCollection as a snapshot on a specified date. &#13;
ManagedItemCollection has four concrete subclasses such as Plan, Report, IssueCollection, and RiskCollection. A ManagedItemCollection must belong to a Project.</p><div class="has-subclass">
<strong>Has subclass:</strong>
<ul>
<li>
<a href="#IssueCollection">oslc_promcode:IssueCollection</a>
</li>
<li>
<a href="#Plan">oslc_promcode:Plan</a>
</li>
<li>
<a href="#Report">oslc_promcode:Report</a>
</li>
<li>
<a href="#RiskCollection">oslc_promcode:RiskCollection</a>
</li>
</ul>
</div><div class="is-domain-of">
<strong>Is domain of:</strong>
<ul>
<li>
<a href="#belongsTo">oslc_promcode:belongsTo</a>
</li>
<li>
<a href="#collects">oslc_promcode:collects</a>
</li>
<li>
<a href="#date">oslc_promcode:date</a>
</li>
</ul>
</div>

###ManagedItemContainer{#ManagedItemContainer}
<p>
<a href="#ManagedItemContainer">oslc_promcode:ManagedItemContainer</a> is an RDF class.</p><p>A ManagedItemContainer resource is a container for subclass of ManagedItem resources. &#13;
A subclass of ManagedItem resource, such as ScopeItem, WorkItem, Artifact, Issue or Risk, can be created by sending an HTTP POST request to a ManagedItemContainer resource.</p><div class="is-range-of">
<strong>Is range of:</strong>
<ul>
<li>
<a href="#managedItemContainer">oslc_promcode:managedItemContainer</a>
</li>
</ul>
</div>

###managedItemContainer{#managedItemContainer}
<p>
<a href="#managedItemContainer">oslc_promcode:managedItemContainer</a> is an RDF property.</p><p>managedItemContainer is a relation between a Project and a ManagedItemContainer.</p><div class="has-domain">
<strong>Has domain:</strong>
<ul>
<li>
<a href="#Project">oslc_promcode:Project</a>
</li>
</ul>
</div><div class="has-range">
<strong>Has range:</strong>
<ul>
<li>
<a href="#ManagedItemContainer">oslc_promcode:ManagedItemContainer</a>
</li>
</ul>
</div>

###Measure{#Measure}
<p>
<a href="#Measure">oslc_promcode:Measure</a> is an RDF class.</p><p>A Measure resource is an observation of some measurable aspect of an Artifact. </p><div class="is-domain-of">
<strong>Is domain of:</strong>
<ul>
<li>
<a href="#metric">oslc_promcode:metric</a>
</li>
<li>
<a href="#unitOfMeasure">oslc_promcode:unitOfMeasure</a>
</li>
<li>
<a href="#value">oslc_promcode:value</a>
</li>
</ul>
</div><div class="is-range-of">
<strong>Is range of:</strong>
<ul>
<li>
<a href="#determines">oslc_promcode:determines</a>
</li>
<li>
<a href="#observes">oslc_promcode:observes</a>
</li>
</ul>
</div>

###Measurement{#Measurement}
<p>
<a href="#Measurement">oslc_promcode:Measurement</a> is an RDF class.</p><p>A Measurement resource links between an Artifact and actual measures of it. It also represents the date on which the measures are measured.</p><div class="is-domain-of">
<strong>Is domain of:</strong>
<ul>
<li>
<a href="#date">oslc_promcode:date</a>
</li>
<li>
<a href="#measures">oslc_promcode:measures</a>
</li>
<li>
<a href="#observes">oslc_promcode:observes</a>
</li>
</ul>
</div>

###MeasurementContainer{#MeasurementContainer}
<p>
<a href="#MeasurementContainer">oslc_promcode:MeasurementContainer</a> is an RDF class.</p><p>A MeasurementContainer resource is a container for Measurement resources. &#13;
A Measurement resource can be created by sending an HTTP POST request to a MeasurementContainer resource.</p><div class="is-range-of">
<strong>Is range of:</strong>
<ul>
<li>
<a href="#measurementContainer">oslc_promcode:measurementContainer</a>
</li>
</ul>
</div>

###measurementContainer{#measurementContainer}
<p>
<a href="#measurementContainer">oslc_promcode:measurementContainer</a> is an RDF property.</p><p>measurementContainer is a relation between an Artifact and a MeasurementContainer.</p><div class="has-domain">
<strong>Has domain:</strong>
<ul>
<li>
<a href="#Artifact">oslc_promcode:Artifact</a>
</li>
</ul>
</div><div class="has-range">
<strong>Has range:</strong>
<ul>
<li>
<a href="#MeasurementContainer">oslc_promcode:MeasurementContainer</a>
</li>
</ul>
</div>

###measures{#measures}
<p>
<a href="#measures">oslc_promcode:measures</a> is an RDF property.</p><p>measures is a relation between a Measurements and an Artifact.&#13;
A Measurement measures an Artifact.</p><div class="has-domain">
<strong>Has domain:</strong>
<ul>
<li>
<a href="#Measurement">oslc_promcode:Measurement</a>
</li>
</ul>
</div><div class="has-range">
<strong>Has range:</strong>
<ul>
<li>
<a href="#Artifact">oslc_promcode:Artifact</a>
</li>
</ul>
</div>

###metric{#metric}
<p>
<a href="#metric">oslc_promcode:metric</a> is an RDF property.</p><p>metric is a relation between a Measure and a Metric.&#13;
It defines type of size of Measure. </p><div class="has-domain">
<strong>Has domain:</strong>
<ul>
<li>
<a href="#Measure">oslc_promcode:Measure</a>
</li>
</ul>
</div>

###metricOfScopeItemSize{#metricOfScopeItemSize}
<p>
<a href="#metricOfScopeItemSize">oslc_promcode:metricOfScopeItemSize</a> is an RDF property.</p><p>metricOfScopeItemSize is a relation between a Project and a Metric.&#13;
It defines metric of size which all the ScopeItems in the project refer to. </p><div class="has-domain">
<strong>Has domain:</strong>
<ul>
<li>
<a href="#Project">oslc_promcode:Project</a>
</li>
</ul>
</div>

###observes{#observes}
<p>
<a href="#observes">oslc_promcode:observes</a> is an RDF property.</p><p>observes is a relation bewteen a Measurement and a Measure.&#13;
One Measurement observes zero or many Measures.</p><div class="has-domain">
<strong>Has domain:</strong>
<ul>
<li>
<a href="#Measurement">oslc_promcode:Measurement</a>
</li>
</ul>
</div><div class="has-range">
<strong>Has range:</strong>
<ul>
<li>
<a href="#Measure">oslc_promcode:Measure</a>
</li>
</ul>
</div>

###Plan{#Plan}
<p>
<a href="#Plan">oslc_promcode:Plan</a> is an RDF class.</p><p>A Plan resource is a collection, or a snapshot, of ManagedItems which is agreed between the acquirer and suppliers at project initiation. &#13;
A Plan is a ManagedItemCollection which is typically a collection of planned ScopeItems, WorkItems, and Artifacts together with associated Targets and Measures. &#13;
However, a Plan may collect any type of ManagedItems.</p><div class="is-subclass-of">
<strong>Is subclass of:</strong>
<ul>
<li>
<a href="#ManagedItemCollection">oslc_promcode:ManagedItemCollection</a>
</li>
</ul>
</div><div class="is-range-of">
<strong>Is range of:</strong>
<ul>
<li>
<a href="#correspondsTo">oslc_promcode:correspondsTo</a>
</li>
</ul>
</div>

###PlanContainer{#PlanContainer}
<p>
<a href="#PlanContainer">oslc_promcode:PlanContainer</a> is an RDF class.</p><p>A PlanContainer resource is a container for Plan resources. &#13;
A Plan resource can be created by sending an HTTP POST request to a PlanContainer resource.</p><div class="is-range-of">
<strong>Is range of:</strong>
<ul>
<li>
<a href="#planContainer">oslc_promcode:planContainer</a>
</li>
</ul>
</div>

###planContainer{#planContainer}
<p>
<a href="#planContainer">oslc_promcode:planContainer</a> is an RDF property.</p><p>planContainer is a relation between a Project and a PlanContainer.</p><div class="has-domain">
<strong>Has domain:</strong>
<ul>
<li>
<a href="#Project">oslc_promcode:Project</a>
</li>
</ul>
</div><div class="has-range">
<strong>Has range:</strong>
<ul>
<li>
<a href="#PlanContainer">oslc_promcode:PlanContainer</a>
</li>
</ul>
</div>

###plannedEndDate{#plannedEndDate}
<p>
<a href="#plannedEndDate">oslc_promcode:plannedEndDate</a> is an RDF property.</p><p>plannedEndDate is  either a property of a WorkItem or a Project.&#13;
It is the planned end date of the work item or the project.&#13;
Its value is a date-time.</p><div class="has-domain">
<strong>Has domain:</strong>
<ul>
<li>
<a href="#WorkItem">oslc_promcode:WorkItem</a>
</li>
</ul>
</div>

###plannedSize{#plannedSize}
<p>
<a href="#plannedSize">oslc_promcode:plannedSize</a> is an RDF property.</p><p>plannedSize is a property stands for estimated development scale for a ScopItem.</p><div class="has-domain">
<strong>Has domain:</strong>
<ul>
<li>
<a href="#ScopeItem">oslc_promcode:ScopeItem</a>
</li>
</ul>
</div>

###plannedStartDate{#plannedStartDate}
<p>
<a href="#plannedStartDate">oslc_promcode:plannedStartDate</a> is an RDF property.</p><p>plannedStartDate is either a property of WorkItem or Project.&#13;
It is the planned start date of the work item or the project.&#13;
Its value is a date-time.</p><div class="has-domain">
<strong>Has domain:</strong>
<ul>
<li>
<a href="#WorkItem">oslc_promcode:WorkItem</a>
</li>
</ul>
</div>

###producedFor{#producedFor}
<p>
<a href="#producedFor">oslc_promcode:producedFor</a> is an RDF property.</p><p>producedFor is a relation between an Artifact and a ScopeItem or WorkItems.&#13;
Artifacts are produced in the course of implementing scope or doing work items. </p><div class="has-domain">
<strong>Has domain:</strong>
<ul>
<li>
<a href="#Artifact">oslc_promcode:Artifact</a>
</li>
</ul>
</div><div class="has-range">
<strong>Has range:</strong>
<ul>
<li>
<a href="#ScopeItem">oslc_promcode:ScopeItem</a>
</li>
<li>
<a href="#WorkItem">oslc_promcode:WorkItem</a>
</li>
</ul>
</div>

###Project{#Project}
<p>
<a href="#Project">oslc_promcode:Project</a> is an RDF class.</p><p>A Project resource is a container for information of the whole project such as the name of the project, the descriptions of the project, and progress of the whole project. &#13;
A Project also specifies the metric and the unit type of size of ScopeItems because they should be unique in a project.</p><div class="is-domain-of">
<strong>Is domain of:</strong>
<ul>
<li>
<a href="#actualEndDate">oslc_promcode:actualEndDate</a>
</li>
<li>
<a href="#actualStartDate">oslc_promcode:actualStartDate</a>
</li>
<li>
<a href="#issueCollectionContainer">oslc_promcode:issueCollectionContainer</a>
</li>
<li>
<a href="#managedItemContainer">oslc_promcode:managedItemContainer</a>
</li>
<li>
<a href="#metricOfScopeItemSize">oslc_promcode:metricOfScopeItemSize</a>
</li>
<li>
<a href="#planContainer">oslc_promcode:planContainer</a>
</li>
<li>
<a href="#reportContainer">oslc_promcode:reportContainer</a>
</li>
<li>
<a href="#riskCollectionContainer">oslc_promcode:riskCollectionContainer</a>
</li>
<li>
<a href="#unitOfScopeItemSize">oslc_promcode:unitOfScopeItemSize</a>
</li>
</ul>
</div><div class="is-range-of">
<strong>Is range of:</strong>
<ul>
<li>
<a href="#belongsTo">oslc_promcode:belongsTo</a>
</li>
</ul>
</div>

###ProjectContainer{#ProjectContainer}
<p>
<a href="#ProjectContainer">oslc_promcode:ProjectContainer</a> is an RDF class.</p><p>A ProjectContainer resource is a container for Project resources. &#13;
A Project resource can be created by sending an HTTP POST request to a ProjectContainer resource.</p>

###raisedBy{#raisedBy}
<p>
<a href="#raisedBy">oslc_promcode:raisedBy</a> is an RDF property.</p><p>raisedBy is a relation between an Issue and ManagedItems.&#13;
An Issue may be raised by one or more ManagedItems.</p><div class="has-domain">
<strong>Has domain:</strong>
<ul>
<li>
<a href="#Issue">oslc_promcode:Issue</a>
</li>
</ul>
</div><div class="has-range">
<strong>Has range:</strong>
<ul>
<li>
<a href="#ManagedItem">oslc_promcode:ManagedItem</a>
</li>
</ul>
</div>

###raisedDate{#raisedDate}
<p>
<a href="#raisedDate">oslc_promcode:raisedDate</a> is an RDF property.</p><p>raisedDate is an optional property of an Issue.&#13;
It is the raised date of the Issue.&#13;
Its value is a date-time.</p><div class="has-domain">
<strong>Has domain:</strong>
<ul>
<li>
<a href="#Issue">oslc_promcode:Issue</a>
</li>
</ul>
</div>

###Report{#Report}
<p>
<a href="#Report">oslc_promcode:Report</a> is an RDF class.</p><p>A Report resource is a collection, or a snapshot, of ManagedItems which is submitted by a supplier for project monitoring. &#13;
A Report is a ManagedItemCollection which is typically a collection of ScopeItems, WorkItems, and Artifacts together with associated Measurements and Measures. &#13;
However, a Report may collect any type of ManagedItems. It represents the situation of the Project on a specific date.</p><div class="is-subclass-of">
<strong>Is subclass of:</strong>
<ul>
<li>
<a href="#ManagedItemCollection">oslc_promcode:ManagedItemCollection</a>
</li>
</ul>
</div><div class="is-domain-of">
<strong>Is domain of:</strong>
<ul>
<li>
<a href="#correspondsTo">oslc_promcode:correspondsTo</a>
</li>
</ul>
</div>

###ReportContainer{#ReportContainer}
<p>
<a href="#ReportContainer">oslc_promcode:ReportContainer</a> is an RDF class.</p><p>A ReportContainer resource is a container for Report resources. &#13;
A Report resource can be created by sending an HTTP POST request to a ReportContainer resource.</p><div class="is-range-of">
<strong>Is range of:</strong>
<ul>
<li>
<a href="#reportContainer">oslc_promcode:reportContainer</a>
</li>
</ul>
</div>

###reportContainer{#reportContainer}
<p>
<a href="#reportContainer">oslc_promcode:reportContainer</a> is an RDF property.</p><p>reportContainer is a relation between a Project and a ReportContainer.</p><div class="has-domain">
<strong>Has domain:</strong>
<ul>
<li>
<a href="#Project">oslc_promcode:Project</a>
</li>
</ul>
</div><div class="has-range">
<strong>Has range:</strong>
<ul>
<li>
<a href="#ReportContainer">oslc_promcode:ReportContainer</a>
</li>
</ul>
</div>

###representedBy{#representedBy}
<p>
<a href="#representedBy">oslc_promcode:representedBy</a> is an RDF property.</p><p>representedBy is a relation between a WorkItem and person in charge.&#13;
A work item may be represented by a person who acts as the contact for the WorkItem.&#13;
This person is responsible for the progress of the WorkItem.&#13;
This person may or may not actually do the required work.</p><div class="has-domain">
<strong>Has domain:</strong>
<ul>
<li>
<a href="#WorkItem">oslc_promcode:WorkItem</a>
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

###requiredBy{#requiredBy}
<p>
<a href="#requiredBy">oslc_promcode:requiredBy</a> is an RDF property.</p><p>requiredBy is a relation either between a WorkItem and an Artifact, or between a WorkItem and a ScopeItem.&#13;
A WorkItem, such as reviewing design, is required by producing Artifacts such as reviewing record.&#13;
The WorkItem is required by implementing Scopes.&#13;
</p><div class="has-domain">
<strong>Has domain:</strong>
<ul>
<li>
<a href="#WorkItem">oslc_promcode:WorkItem</a>
</li>
</ul>
</div><div class="has-range">
<strong>Has range:</strong>
<ul>
<li>
<a href="#Artifact">oslc_promcode:Artifact</a>
</li>
<li>
<a href="#ScopeItem">oslc_promcode:ScopeItem</a>
</li>
</ul>
</div>

###Risk{#Risk}
<p>
<a href="#Risk">oslc_promcode:Risk</a> is an RDF class.</p><p>A Risk resource is a potential problem that must be controlled in order to meet the objectives&#13;
of a Project. &#13;
Shared risks between an acquirer and a supplier must be managed.&#13;
Internal risks which can be resolved only by supplier may not be shared.&#13;
Failure to control the situation may result in negative&#13;
consequences for the Project, such as a schedule delay.</p><div class="is-subclass-of">
<strong>Is subclass of:</strong>
<ul>
<li>
<a href="#ManagedItem">oslc_promcode:ManagedItem</a>
</li>
</ul>
</div><div class="is-domain-of">
<strong>Is domain of:</strong>
<ul>
<li>
<a href="#identifiedBy">oslc_promcode:identifiedBy</a>
</li>
</ul>
</div>

###RiskCollection{#RiskCollection}
<p>
<a href="#RiskCollection">oslc_promcode:RiskCollection</a> is an RDF class.</p><p>A RiskCollection resource is a collection, or a snapshot of shared risks.&#13;
Shared risks of resolved status continue to be included in the collection.&#13;
Only risk resources can be collected in a RiskCollection.&#13;
It may collect all Risks of the Project on a specific date, however, it also may collect Risks of some category, such as status, priority, related ScopeItem, and so on.</p><div class="is-subclass-of">
<strong>Is subclass of:</strong>
<ul>
<li>
<a href="#ManagedItemCollection">oslc_promcode:ManagedItemCollection</a>
</li>
</ul>
</div>

###RiskCollectionContainer{#RiskCollectionContainer}
<p>
<a href="#RiskCollectionContainer">oslc_promcode:RiskCollectionContainer</a> is an RDF class.</p><p>A RiskCollectionContainer resource is a container for RiskCollection resources. &#13;
A RiskCollection resource can be created by sending an HTTP POST request to a RiskCollectionContainer resource.</p><div class="is-range-of">
<strong>Is range of:</strong>
<ul>
<li>
<a href="#riskCollectionContainer">oslc_promcode:riskCollectionContainer</a>
</li>
</ul>
</div>

###riskCollectionContainer{#riskCollectionContainer}
<p>
<a href="#riskCollectionContainer">oslc_promcode:riskCollectionContainer</a> is an RDF property.</p><p>riskCollectionContainer is a relation between a Project and a RiskCollectionContainer.</p><div class="has-domain">
<strong>Has domain:</strong>
<ul>
<li>
<a href="#Project">oslc_promcode:Project</a>
</li>
</ul>
</div><div class="has-range">
<strong>Has range:</strong>
<ul>
<li>
<a href="#RiskCollectionContainer">oslc_promcode:RiskCollectionContainer</a>
</li>
</ul>
</div>

###ScopeItem{#ScopeItem}
<p>
<a href="#ScopeItem">oslc_promcode:ScopeItem</a> is an RDF class.</p><p>A ScopeItem resource defines the work to be included in or excluded from a project. &#13;
It defines the boundaries of the project.</p><div class="is-subclass-of">
<strong>Is subclass of:</strong>
<ul>
<li>
<a href="#ManagedItem">oslc_promcode:ManagedItem</a>
</li>
</ul>
</div><div class="is-domain-of">
<strong>Is domain of:</strong>
<ul>
<li>
<a href="#actualSize">oslc_promcode:actualSize</a>
</li>
<li>
<a href="#plannedSize">oslc_promcode:plannedSize</a>
</li>
</ul>
</div><div class="is-range-of">
<strong>Is range of:</strong>
<ul>
<li>
<a href="#producedFor">oslc_promcode:producedFor</a>
</li>
<li>
<a href="#requiredBy">oslc_promcode:requiredBy</a>
</li>
</ul>
</div>

###stateOfIssue{#stateOfIssue}
<p>
<a href="#stateOfIssue">oslc_promcode:stateOfIssue</a> is an RDF property.</p><p>stateOfIssue is a relation between an Issue and a State.&#13;
The State resources defines set of values which represent state of the Issue.</p><div class="has-domain">
<strong>Has domain:</strong>
<ul>
<li>
<a href="#Issue">oslc_promcode:Issue</a>
</li>
</ul>
</div>

###stateOfRisk{#stateOfRisk}
<p>
<a href="#stateOfRisk">oslc_promcode:stateOfRisk</a> is an RDF property.</p><p>stateOfRisk is a relation between a Risk and a State.&#13;
The State resources defines set of values which represent state of the Risk.</p><div class="has-domain">
<strong>Has domain:</strong>
<ul>
<li>
<a href="#Issue">oslc_promcode:Issue</a>
</li>
</ul>
</div>

###Target{#Target}
<p>
<a href="#Target">oslc_promcode:Target</a> is an RDF class.</p><p>A Target resource links between an Artifact and planned measures which should be achieved by a supplier until the Project completes.</p><div class="is-domain-of">
<strong>Is domain of:</strong>
<ul>
<li>
<a href="#definedFor">oslc_promcode:definedFor</a>
</li>
<li>
<a href="#determines">oslc_promcode:determines</a>
</li>
</ul>
</div>

###unitOfMeasure{#unitOfMeasure}
<p>
<a href="#unitOfMeasure">oslc_promcode:unitOfMeasure</a> is an RDF property.</p><p>unitOfMeasure is a relation between a Measure and a UnitOfMeasure. &#13;
It is unit of volume. &#13;
If acquirer sums up same type of measures in report, the value should be converted according to the unit.</p><div class="has-domain">
<strong>Has domain:</strong>
<ul>
<li>
<a href="#Measure">oslc_promcode:Measure</a>
</li>
</ul>
</div>

###unitOfScopeItemSize{#unitOfScopeItemSize}
<p>
<a href="#unitOfScopeItemSize">oslc_promcode:unitOfScopeItemSize</a> is an RDF property.</p><p>unitOfScopeItemSize is a relation between a Project and a UnitOfMeasure. &#13;
It is unit of volume. &#13;
It defines volume of size which all the ScopeItems in the Project refer to. </p><div class="has-domain">
<strong>Has domain:</strong>
<ul>
<li>
<a href="#Project">oslc_promcode:Project</a>
</li>
</ul>
</div>

###value{#value}
<p>
<a href="#value">oslc_promcode:value</a> is an RDF property.</p><p>value is a property of a Measure.&#13;
It is either the actual value of a Measurement or criteria value of a Target.</p><div class="has-domain">
<strong>Has domain:</strong>
<ul>
<li>
<a href="#Measure">oslc_promcode:Measure</a>
</li>
</ul>
</div>

###WorkItem{#WorkItem}
<p>
<a href="#WorkItem">oslc_promcode:WorkItem</a> is an RDF class.</p><p>A WorkItem resource describes an activity to be performed in a software development contract. &#13;
It adds detail to the description of work that is described by a ScopeItem.&#13;
These details typically include cost, schedule, and resource requirements.&#13;
The set of all WorkItems in a Project form a work breakdown structure.</p><div class="is-subclass-of">
<strong>Is subclass of:</strong>
<ul>
<li>
<a href="#ManagedItem">oslc_promcode:ManagedItem</a>
</li>
</ul>
</div><div class="is-domain-of">
<strong>Is domain of:</strong>
<ul>
<li>
<a href="#actualEndDate">oslc_promcode:actualEndDate</a>
</li>
<li>
<a href="#actualStartDate">oslc_promcode:actualStartDate</a>
</li>
<li>
<a href="#plannedEndDate">oslc_promcode:plannedEndDate</a>
</li>
<li>
<a href="#plannedStartDate">oslc_promcode:plannedStartDate</a>
</li>
<li>
<a href="#representedBy">oslc_promcode:representedBy</a>
</li>
<li>
<a href="#requiredBy">oslc_promcode:requiredBy</a>
</li>
</ul>
</div><div class="is-range-of">
<strong>Is range of:</strong>
<ul>
<li>
<a href="#producedFor">oslc_promcode:producedFor</a>
</li>
</ul>
</div>
