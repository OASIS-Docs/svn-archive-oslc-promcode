<?xml version="1.0" encoding="ISO-8859-1"?>
<!-- This is based on the XSLT stylesheet developed for jazz.net. It has 
	been modified to work for OASIS vocabularies. -->

<!-- Arthur Ryman, ryman@ca.ibm.com 2014-06-05. -->

<xsl:stylesheet version="1.0"
	xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:rdf="http://www.w3.org/1999/02/22-rdf-syntax-ns#"
	xmlns:rdfs="http://www.w3.org/2000/01/rdf-schema#" xmlns:owl="http://www.w3.org/2002/07/owl#"
	xmlns:dcterms="http://purl.org/dc/terms/" xmlns:oslc="http://open-services.net/ns/core#"
	exclude-result-prefixes="rdf rdfs owl dcterms oslc">

	<!-- Transforms simple RDF vocabulary into TWiki HTML -->

	<xsl:output method="html" indent="yes" encoding="iso-8859-1" />

	<xsl:template match="/rdf:RDF">
##Vocabulary

###Vocabulary Details

<xsl:apply-templates
	select="rdf:Description[rdf:type/@rdf:resource='http://www.w3.org/2002/07/owl#Ontology']"
	mode="h1" />
					
<!-- Prefix table -->
<!-- skip
				<p>
					<strong>Prefixes used in this document:</strong>
				</p>
				<xsl:call-template name="write-prefix-table" />
-->
<!-- Classes -->
				
###RDFS Classes in this namespace{#rdfs-classes-in-this-namespace}
<p>
						<xsl:choose>
							<xsl:when
								test="rdf:Description[rdf:type/@rdf:resource='http://www.w3.org/2000/01/rdf-schema#Class']">
								<xsl:for-each
									select="rdf:Description[rdf:type/@rdf:resource='http://www.w3.org/2000/01/rdf-schema#Class']">
									<xsl:sort select="rdfs:label" case-order="upper-first" />
									<xsl:if test="position()>1">
										<xsl:text>, </xsl:text>
									</xsl:if>
									<xsl:apply-templates select="." mode="toc" />
								</xsl:for-each>
							</xsl:when>
							<xsl:otherwise>
								<xsl:text>None.</xsl:text>
							</xsl:otherwise>
						</xsl:choose>
</p>
								
<!-- Properties -->
###RDF Properties in this namespace{#rdf-properties-in-this-namespace}
<p>
						<xsl:choose>
							<xsl:when
								test="rdf:Description[rdf:type/@rdf:resource='http://www.w3.org/1999/02/22-rdf-syntax-ns#Property']">
								<xsl:for-each
									select="rdf:Description[rdf:type/@rdf:resource='http://www.w3.org/1999/02/22-rdf-syntax-ns#Property']">
									<xsl:sort select="rdfs:label" case-order="upper-first" />
									<xsl:if test="position()>1">
										<xsl:text>, </xsl:text>
									</xsl:if>
									<xsl:apply-templates select="." mode="toc" />
								</xsl:for-each>
							</xsl:when>
							<xsl:otherwise>
								<xsl:text>None.</xsl:text>
							</xsl:otherwise>
						</xsl:choose>
</p>
				<xsl:for-each select="rdf:Description[rdfs:isDefinedBy]">
					<xsl:sort select="rdfs:label" case-order="upper-first" />
					<xsl:apply-templates select="." mode="h2" />
				</xsl:for-each>

	</xsl:template>

<!-- statement -->

	<xsl:template
		match="rdf:Description[rdf:type/@rdf:resource='http://www.w3.org/2002/07/owl#Ontology']"
		mode="h1">
		
		<!-- skip
		<h1 class="TML">
			<xsl:value-of select="dcterms:title" />
		</h1>
		-->
		
		<!-- include the license and copyright statement -->

		<!-- skip
		<xsl:variable name="license">
			<xsl:choose>
				<xsl:when test="dcterms:license/@rdf:resource">
					<xsl:value-of select="dcterms:license/@rdf:resource" />
				</xsl:when>
				<xsl:otherwise>
					<xsl:text>https://www.oasis-open.org/policies-guidelines/ipr</xsl:text>
				</xsl:otherwise>
			</xsl:choose>
		</xsl:variable>

		<xsl:variable name="dateCopyrighted">
			<xsl:choose>
				<xsl:when test="dcterms:dateCopyrighted/@rdf:resource">
					<xsl:value-of select="dcterms:dateCopyrighted/@rdf:resource" />
				</xsl:when>
				<xsl:otherwise>
					<xsl:text>2014</xsl:text>
				</xsl:otherwise>
			</xsl:choose>
		</xsl:variable>

		<p>
			<xsl:text>Licensed Materials (See </xsl:text>
			<a href="{$license}">
				<xsl:value-of select="$license" />
			</a>
			<xsl:text>) - Property of OASIS.</xsl:text>
			<br />
			<xsl:text>&#169; Copyright OASIS </xsl:text>
			<xsl:value-of select="$dateCopyrighted" />
			<xsl:text>. All Rights Reserved.</xsl:text>
		</p>
-->
		<p>
			<xsl:text>The namespace URI for this vocabulary is: </xsl:text>
			<blockquote> <code>
				<verbatim>
					<xsl:value-of select="@rdf:about" />
				</verbatim> </code>
			</blockquote>
		</p>
		
		<!-- skip
		<p>
			<xsl:text>This page lists the RDF classes, properties, and individuals that make up the </xsl:text>
			<xsl:value-of select="rdfs:label" />
			<xsl:text> vocabulary. Following </xsl:text>
			<a href="http://www.w3.org/TR/swbp-vocab-pub/">W3C best practices</a>
			<xsl:text>, this information is available as HTML (this page) and as </xsl:text>
			<a href="{dcterms:source/@rdf:resource}">RDF</a>
			<xsl:text>.</xsl:text>
		</p>
		<p>
			<xsl:text>Details about how this page was generated, and other related material, can be found in the wiki article </xsl:text>
			<a
				href="https://jazz.net/wiki/bin/view/LinkedData/PublishingRdfVocabularies">Publishing RDF Vocabularies on jazz.net</a>
			<xsl:text>.</xsl:text>
		</p>
		-->

		<p>
			<strong>Description:</strong>
			<xsl:apply-templates select="dcterms:description" />
		</p>
		<xsl:call-template name="seeAlso" />
	</xsl:template>

	<xsl:template match="rdf:Description" mode="toc">
		<a href="#vocab_{rdfs:label}">
			<xsl:value-of select="rdfs:label" />
		</a>
	</xsl:template>

<!-- Begin explanation for each class or property in vocabulary-->

	<xsl:template match="rdf:Description" mode="h2">
		<xsl:text disable-output-escaping="yes">&#10;&#10;</xsl:text>
		<xsl:text>###</xsl:text>
		<xsl:value-of select="rdfs:label" />
		<xsl:text>{#vocab_</xsl:text>
		<xsl:value-of select="rdfs:label" />
		<xsl:text>}</xsl:text>
		<xsl:text disable-output-escaping="yes">&#10;</xsl:text>
	
<!--	
		<section id="{rdfs:label}-2" rel="bibo:Chapter" resource="#{rdfs:label}" typeof="bibo:Chapter">
		<h2 class="TML" id="{rdfs:label}">
			<xsl:value-of select="rdfs:label" />
		</h2>
-->

		<p>
			<xsl:call-template name="write-as-link">
				<xsl:with-param name="uri" select="@rdf:about" />
			</xsl:call-template>
			<xsl:text> is an RDF </xsl:text>
			<xsl:choose>
				<xsl:when
					test="rdf:type/@rdf:resource='http://www.w3.org/2000/01/rdf-schema#Class'">
					<xsl:text>class.</xsl:text>
				</xsl:when>
				<xsl:when
					test="rdf:type/@rdf:resource='http://www.w3.org/1999/02/22-rdf-syntax-ns#Property'">
					<xsl:text>property.</xsl:text>
				</xsl:when>
				<xsl:otherwise>
					<xsl:text>individual.</xsl:text>
				</xsl:otherwise>
			</xsl:choose>
		</p>
		<xsl:apply-templates select="dcterms:description" />
		<xsl:apply-templates select="rdfs:comment" />
		<xsl:call-template name="seeAlso" />
		<xsl:call-template name="is-subclass-of" />
		<xsl:call-template name="has-subclass" />
		<xsl:call-template name="is-subproperty-of" />
		<xsl:call-template name="has-subproperty" />
		<xsl:call-template name="is-domain-of" />
		<xsl:call-template name="has-domain" />
		<xsl:call-template name="is-range-of" />
		<xsl:call-template name="has-range" />
	</xsl:template>

	<!-- copy the contents of dcterms:description, assume it is string or XHTML -->
	<xsl:template match="dcterms:description">
		<p>
			<xsl:apply-templates select="*|@*|text()" />
		</p>
	</xsl:template>

	<!-- copy the contents of rdfs:comment, assume it is string or XHTML -->
	<xsl:template match="rdfs:comment">
		<p>
			<xsl:apply-templates select="*|@*|text()" />
		</p>
	</xsl:template>

	<!-- Default rule to copy nodes verbatim. -->
	<xsl:template match="*|@*|text()">
		<xsl:copy>
			<xsl:apply-templates select="*|@*|text()" />
		</xsl:copy>
	</xsl:template>

	<!-- Write the "See Also" links. -->
	<xsl:template name="seeAlso">
		<xsl:if test="rdfs:seeAlso">
			<div class="seeAlso">
				<strong>See Also:</strong>
				<ul>
					<xsl:for-each select="rdfs:seeAlso">
						<xsl:sort select="@rdf:resource" case-order="upper-first" />
						<li>
							<xsl:call-template name="write-as-link">
								<xsl:with-param name="uri" select="@rdf:resource" />
							</xsl:call-template>
						</li>
					</xsl:for-each>
				</ul>
			</div>
		</xsl:if>
	</xsl:template>

	<!-- Write the subclassess -->
	<xsl:template name="has-subclass">
		<xsl:variable name="superclass" select="@rdf:about" />
		<xsl:variable name="subclasses"
			select="/rdf:RDF/rdf:Description[rdfs:subClassOf/@rdf:resource=$superclass]" />
		<xsl:if test="$subclasses">
			<div class="has-subclass">
				<strong>Has subclass:</strong>
				<ul>
					<xsl:for-each select="$subclasses">
						<xsl:sort select="@rdf:about" case-order="upper-first" />
						<li>
							<xsl:call-template name="write-as-link">
								<xsl:with-param name="uri" select="@rdf:about" />
							</xsl:call-template>
						</li>
					</xsl:for-each>
				</ul>
			</div>
		</xsl:if>
	</xsl:template>

	<!-- Write the superclasses -->
	<xsl:template name="is-subclass-of">
		<xsl:if test="rdfs:subClassOf">
			<div class="is-subclass-of">
				<strong>Is subclass of:</strong>
				<ul>
					<xsl:for-each select="rdfs:subClassOf">
						<xsl:sort select="@rdf:resource" case-order="upper-first" />
						<li>
							<xsl:call-template name="write-as-link">
								<xsl:with-param name="uri" select="@rdf:resource" />
							</xsl:call-template>
						</li>
					</xsl:for-each>
				</ul>
			</div>
		</xsl:if>
	</xsl:template>

	<!-- Write the superproperties -->
	<xsl:template name="is-subproperty-of">
		<xsl:if test="rdfs:subPropertyOf">
			<div class="is-subproperty-of">
				<strong>Is subproperty of:</strong>
				<ul>
					<xsl:for-each select="rdfs:subPropertyOf">
						<xsl:sort select="@rdf:resource" case-order="upper-first" />
						<li>
							<xsl:call-template name="write-as-link">
								<xsl:with-param name="uri" select="@rdf:resource" />
							</xsl:call-template>
						</li>
					</xsl:for-each>
				</ul>
			</div>
		</xsl:if>
	</xsl:template>

	<!-- Write the subproperties -->
	<xsl:template name="has-subproperty">
		<xsl:variable name="superproperty" select="@rdf:about" />
		<xsl:variable name="subproperties"
			select="/rdf:RDF/rdf:Description[rdfs:subPropertyOf/@rdf:resource=$superproperty]" />
		<xsl:if test="$subproperties">
			<div class="has-subproperty">
				<strong>Has subproperty:</strong>
				<ul>
					<xsl:for-each select="$subproperties">
						<xsl:sort select="@rdf:about" case-order="upper-first" />
						<li>
							<xsl:call-template name="write-as-link">
								<xsl:with-param name="uri" select="@rdf:about" />
							</xsl:call-template>
						</li>
					</xsl:for-each>
				</ul>
			</div>
		</xsl:if>
	</xsl:template>

	<!-- Write the domains -->
	<xsl:template name="has-domain">
		<xsl:if test="rdfs:domain">
			<div class="has-domain">
				<strong>Has domain:</strong>
				<ul>
					<xsl:for-each select="rdfs:domain">
						<xsl:sort select="@rdf:resource" case-order="upper-first" />
						<li>
							<xsl:call-template name="write-as-link">
								<xsl:with-param name="uri" select="@rdf:resource" />
							</xsl:call-template>
						</li>
					</xsl:for-each>
				</ul>
			</div>
		</xsl:if>
	</xsl:template>

	<!-- Write the properties that this class is a domain of -->
	<xsl:template name="is-domain-of">
		<xsl:variable name="class" select="@rdf:about" />
		<xsl:variable name="properties"
			select="/rdf:RDF/rdf:Description[rdfs:domain/@rdf:resource=$class]" />
		<xsl:if test="$properties">
			<div class="is-domain-of">
				<strong>Is domain of:</strong>
				<ul>
					<xsl:for-each select="$properties">
						<xsl:sort select="@rdf:about" case-order="upper-first" />
						<li>
							<xsl:call-template name="write-as-link">
								<xsl:with-param name="uri" select="@rdf:about" />
							</xsl:call-template>
						</li>
					</xsl:for-each>
				</ul>
			</div>
		</xsl:if>
	</xsl:template>

	<!-- Write the ranges -->
	<xsl:template name="has-range">
		<xsl:if test="rdfs:range">
			<div class="has-range">
				<strong>Has range:</strong>
				<ul>
					<xsl:for-each select="rdfs:range">
						<xsl:sort select="@rdf:resource" case-order="upper-first" />
						<li>
							<xsl:call-template name="write-as-link">
								<xsl:with-param name="uri" select="@rdf:resource" />
							</xsl:call-template>
						</li>
					</xsl:for-each>
				</ul>
			</div>
		</xsl:if>
	</xsl:template>

	<!-- Write the properties that this class is a range of -->
	<xsl:template name="is-range-of">
		<xsl:variable name="class" select="@rdf:about" />
		<xsl:variable name="properties"
			select="/rdf:RDF/rdf:Description[rdfs:range/@rdf:resource=$class]" />
		<xsl:if test="$properties">
			<div class="is-range-of">
				<strong>Is range of:</strong>
				<ul>
					<xsl:for-each select="$properties">
						<xsl:sort select="@rdf:about" case-order="upper-first" />
						<li>
							<xsl:call-template name="write-as-link">
								<xsl:with-param name="uri" select="@rdf:about" />
							</xsl:call-template>
						</li>
					</xsl:for-each>
				</ul>
			</div>
		</xsl:if>
	</xsl:template>

	<xsl:template name="write-as-link">
		<xsl:param name="uri" />
		<xsl:variable name="description"
			select="/rdf:RDF/rdf:Description[@rdf:about=$uri]" />
		<xsl:variable name="link">
			<xsl:choose>
				<xsl:when test="$description">
					<xsl:text>#vocab_</xsl:text>
					<xsl:value-of select="$description/rdfs:label" />
				</xsl:when>
				<xsl:otherwise>
					<xsl:value-of select="$uri" />
				</xsl:otherwise>
			</xsl:choose>
		</xsl:variable>
		<a href="{$link}">
			<xsl:call-template name="write-as-prefixed-name">
				<xsl:with-param name="uri" select="$uri" />
			</xsl:call-template>
		</a>
	</xsl:template>

	<!-- Write the URI as a prefixed name if possible -->
	<xsl:template name="write-as-prefixed-name">
		<xsl:param name="uri" />
		<xsl:variable name="prefixDefinition"
			select="/rdf:RDF/rdf:Description[rdf:type/@rdf:resource='http://open-services.net/ns/core#PrefixDefinition'][starts-with($uri,oslc:prefixBase/@rdf:resource)]" />
		<xsl:choose>
			<xsl:when test="$prefixDefinition">
				<xsl:value-of select="$prefixDefinition/oslc:prefix" />
				<xsl:text>:</xsl:text>
				<xsl:value-of
					select="substring-after($uri,$prefixDefinition/oslc:prefixBase/@rdf:resource)" />
			</xsl:when>
			<xsl:otherwise>
				<xsl:value-of select="$uri" />
			</xsl:otherwise>
		</xsl:choose>
	</xsl:template>

	<xsl:template name="write-prefix-table">
		<table>
			<tr>
				<th>Prefix</th>
				<th>URI</th>
			</tr>
			<xsl:for-each
				select="/rdf:RDF/rdf:Description[rdf:type/@rdf:resource='http://open-services.net/ns/core#PrefixDefinition']">
				<xsl:sort select="oslc:prefix" />
				<tr>
					<td>
						<xsl:value-of select="oslc:prefix" />
						<xsl:text>:</xsl:text>
					</td>
					<td>
						<a href="{oslc:prefixBase/@rdf:resource}">
							<xsl:value-of select="oslc:prefixBase/@rdf:resource" />
						</a>
					</td>
				</tr>
			</xsl:for-each>
		</table>
	</xsl:template>

</xsl:stylesheet>