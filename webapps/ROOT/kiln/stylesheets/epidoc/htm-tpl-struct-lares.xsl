<?xml version="1.0" encoding="UTF-8"?>
<!-- $Id$ -->
<xsl:stylesheet xmlns:i18n="http://apache.org/cocoon/i18n/2.1"
  xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:t="http://www.tei-c.org/ns/1.0"
  xmlns:fn="http://www.w3.org/2005/xpath-functions"
  exclude-result-prefixes="t" version="2.0">
  <!-- Contains named templates for lares file structure (aka "metadata" aka "supporting data") -->

  <!-- Called from htm-tpl-structure.xsl -->

  <xsl:template name="lares-body-structure">
    <xsl:call-template name="lares-navigation"/>
    <div id="metadata" class="chapter_description">
          <p><b>Original publication: </b> <xsl:apply-templates select="//t:sourceDesc//t:p[1]/node()"/></p>    
      
        <p>
          <b>Authors: </b>
          <xsl:for-each select="//t:listChange//t:change">
            <xsl:sort select="position()" order="descending"/>
            <xsl:value-of select="@who"/><xsl:text> (</xsl:text>
            <xsl:value-of select="@when"/>
            <xsl:if test="normalize-space(.)!=''"><xsl:text>: </xsl:text><xsl:value-of select="."/></xsl:if>
            <xsl:text>)</xsl:text>
            <xsl:if test="position()!=last()"><xsl:text>; </xsl:text></xsl:if>
          </xsl:for-each>
      </p>

      <p id="toggle_buttons"><b>Show/hide: </b>
        <button class="links _links" id="toggle_links">Links</button>
        <button class="human_agents" id="toggle_human_agents">Human agents</button>
        <button class="superhuman_agents" id="toggle_superhuman_agents">Superhuman agents</button>
        <button class="activities" id="toggle_activities">Activities</button>
        <button class="spaces" id="toggle_spaces">Spaces</button>
        <button class="institutions" id="toggle_institutions">Institutions</button>
      </p>
      
      <script>
         // Toggle popup visibility on click
         function togglePopup(event) {
           var element = event.target || event;
           var popupBox = element.closest('.popup_box');
           if (!popupBox) return;
           var popup = popupBox.querySelector('.popup');
           if (popup) {
             popup.classList.toggle('active');
           }
           event.stopPropagation();
         }
         
         // Close all popups when clicking outside
         document.addEventListener('click', function(e) {
           if (!e.target.closest('.popup_box')) {
             document.querySelectorAll('.popup.active').forEach(function(popup) {
               popup.classList.remove('active');
             });
           }
         });
         
         $(document).ready(function(){
         $("#toggle_human_agents").click(function(){
         $(".human_agents").toggleClass("_human_agents");
         });
         });
         
         $(document).ready(function(){
         $("#toggle_superhuman_agents").click(function(){
         $(".superhuman_agents").toggleClass("_superhuman_agents");
         });
         });
         
         $(document).ready(function(){
         $("#toggle_activities").click(function(){
         $(".activities").toggleClass("_activities");
         });
         });
         
         $(document).ready(function(){
         $("#toggle_spaces").click(function(){
         $(".spaces").toggleClass("_spaces");
         });
         });
         
         $(document).ready(function(){
         $("#toggle_institutions").click(function(){
         $(".institutions").toggleClass("_institutions");
         });
         });
         
         $(document).ready(function(){
         $("#toggle_links").click(function(){
         $(".links").toggleClass("_links");
         });
         });
       </script>

      <xsl:if test="//t:div[@type='edition']//t:rs[.!='']">
        <div id="keywords">
          <xsl:variable name="doc_types">
            <xsl:for-each select="//t:div[@type='edition']//t:rs[@type!='']">
              <xsl:value-of select="lower-case(translate(@type, '#', ''))"/><xsl:if test="position()!=last()"><xsl:text> </xsl:text></xsl:if>
            </xsl:for-each>
          </xsl:variable>
          <xsl:variable name="unique_types" select="distinct-values(tokenize($doc_types, '[\s;]+'))"/>
          <xsl:variable name="sorted_types"><xsl:for-each select="$unique_types"><xsl:sort/><xsl:value-of select="replace(., '_', ' ')"/><xsl:if test="position()!=last()"><xsl:text>, </xsl:text></xsl:if></xsl:for-each></xsl:variable>

          <xsl:variable name="doc_subtypes">
            <xsl:for-each select="//t:div[@type='edition']//t:rs[@subtype!='']">
              <xsl:value-of select="lower-case(translate(@subtype, '#', ''))"/><xsl:if test="position()!=last()"><xsl:text> </xsl:text></xsl:if>
            </xsl:for-each>
          </xsl:variable>
          <xsl:variable name="unique_subtypes" select="distinct-values(tokenize($doc_subtypes, '[\s;]+'))"/>
          <xsl:variable name="sorted_subtypes"><xsl:for-each select="$unique_subtypes"><xsl:sort/><xsl:value-of select="replace(., '_', ' ')"/><xsl:if test="position()!=last()"><xsl:text>, </xsl:text></xsl:if></xsl:for-each></xsl:variable>

          <xsl:variable name="doc_markers">
            <xsl:for-each select="//t:div[@type='edition']//t:rs[@key!='']">
              <xsl:value-of select="lower-case(translate(@key, '#', ''))"/><xsl:if test="position()!=last()"><xsl:text> </xsl:text></xsl:if>
            </xsl:for-each>
          </xsl:variable>
          <xsl:variable name="unique_markers" select="distinct-values(tokenize($doc_markers, '[\s;]+'))"/>
          <xsl:variable name="sorted_markers"><xsl:for-each select="$unique_markers"><xsl:sort/><xsl:value-of select="replace(., '_', ' ')"/><xsl:if test="position()!=last()"><xsl:text>, </xsl:text></xsl:if></xsl:for-each></xsl:variable>

          <xsl:variable name="doc_submarkers">
            <xsl:for-each select="//t:div[@type='edition']//t:rs[@n!='']">
              <xsl:value-of select="lower-case(translate(@n, '#', ''))"/><xsl:if test="position()!=last()"><xsl:text> </xsl:text></xsl:if>
            </xsl:for-each>
          </xsl:variable>
          <xsl:variable name="unique_submarkers" select="distinct-values(tokenize($doc_submarkers, '[\s;]+'))"/>
          <xsl:variable name="sorted_submarkers"><xsl:for-each select="$unique_submarkers"><xsl:sort/><xsl:value-of select="replace(., '_', ' ')"/><xsl:if test="position()!=last()"><xsl:text>, </xsl:text></xsl:if></xsl:for-each></xsl:variable>

          <xsl:variable name="doc_elements">
            <xsl:for-each select="//t:div[@type='edition']//t:rs[.!='']">
              <xsl:value-of select="replace(normalize-space(.), ' ', '_')"/><xsl:if test="position()!=last()"><xsl:text> </xsl:text></xsl:if>
            </xsl:for-each>
          </xsl:variable>
          <xsl:variable name="unique_elements" select="distinct-values(tokenize($doc_elements, '[\s;]+'))"/>
          <xsl:variable name="sorted_elements"><xsl:for-each select="$unique_elements"><xsl:sort/><xsl:value-of select="replace(., '_', ' ')"/><xsl:if test="position()!=last()"><xsl:text>, </xsl:text></xsl:if></xsl:for-each></xsl:variable>

          <p>
            <b><i18n:text i18n:key="epidoc-xslt-lares-realms">Realms</i18n:text>: </b>
            
          <xsl:if test="$sorted_types!=''">
              <br/><b><i18n:text i18n:key="epidoc-xslt-lares-realms-items">- Items</i18n:text>: </b>
              <xsl:value-of select="$sorted_types"/><xsl:text>.</xsl:text>
          </xsl:if>

          <xsl:if test="$sorted_subtypes!=''">
              <br/><b><i18n:text i18n:key="epidoc-xslt-lares-realms-main-categories">- Main categories</i18n:text>: </b>
              <xsl:value-of select="$sorted_subtypes"/><xsl:text>.</xsl:text>
          </xsl:if>

          <xsl:if test="$sorted_markers!=''">
              <br/><b><i18n:text i18n:key="epidoc-xslt-lares-realms-conceptual-markers">- Conceptual markers</i18n:text>: </b>
              <xsl:value-of select="$sorted_markers"/><xsl:text>.</xsl:text>
          </xsl:if>

          <xsl:if test="$sorted_submarkers!=''">
              <br/><b><i18n:text i18n:key="epidoc-xslt-lares-realms-submarkers">- Submarkers</i18n:text>: </b>
              <xsl:value-of select="$sorted_submarkers"/><xsl:text>.</xsl:text>
          </xsl:if>

          <xsl:if test="$sorted_elements!=''">
              <br/><b><i18n:text i18n:key="epidoc-xslt-lares-realms-elements">- Elements</i18n:text>: </b>
              <xsl:value-of select="$sorted_elements"/><xsl:text>.</xsl:text>
            </xsl:if>
          </p>
        </div>
      </xsl:if>
    </div>
    

    <div class="content" id="edition" data-section-content="data-section-content">
      <xsl:variable name="edtxt">
        <xsl:apply-templates select="//t:div[@type = 'edition']">
          <xsl:with-param name="parm-edition-type" select="'interpretive'" tunnel="yes"/>
        </xsl:apply-templates>
      </xsl:variable>
      <xsl:apply-templates select="$edtxt" mode="sqbrackets"/>
    </div>

    <div id="apparatus">
      <xsl:variable name="apptxt">
        <xsl:apply-templates select="//t:div[@type = 'apparatus']"/>
      </xsl:variable>
      <xsl:apply-templates select="$apptxt" mode="sqbrackets"/>
    </div>
    
    <div id="bibliography">
      <xsl:if test="//t:div[@type = 'bibliography']/t:p/node()">
        <p>
          <b><i18n:text i18n:key="epidoc-xslt-lares-bibliography">Bibliography</i18n:text>: </b>
          <xsl:apply-templates select="//t:div[@type = 'bibliography']/t:p"/>
        </p>
      </xsl:if>
      <xsl:if test="//t:div[@type = 'bibliography']//t:listBibl//t:bibl/node()">
        <xsl:for-each select="//t:div[@type = 'bibliography']//t:listBibl//t:bibl">
          <p><xsl:apply-templates select="."/></p>
        </xsl:for-each>
      </xsl:if>
    </div>

    <xsl:if test="//t:div[@type = 'commentary']/t:p/node()">
      <div id="commentary">
      <p><b><i18n:text i18n:key="epidoc-xslt-lares-commentary">Commentary</i18n:text></b></p>
      <xsl:variable name="commtxt">
        <xsl:apply-templates select="//t:div[@type = 'commentary']//t:p"/>
      </xsl:variable>
      <xsl:apply-templates select="$commtxt" mode="sqbrackets"/>
    </div>
    </xsl:if>
  </xsl:template>

  <xsl:template name="lares-structure">
    <xsl:variable name="title">
      <xsl:call-template name="lares-title"/>
    </xsl:variable>

    <html>
      <head>
        <title>
          <xsl:value-of select="$title"/>
        </title>
        <meta http-equiv="content-type" content="text/html; charset=UTF-8"/>
        <!-- Found in htm-tpl-cssandscripts.xsl -->
        <xsl:call-template name="css-script"/>
      </head>
      <body>
        <h1>
          <xsl:apply-templates select="$title"/>
        </h1>
        <xsl:call-template name="lares-body-structure"/>
      </body>
    </html>
  </xsl:template>

  <xsl:template name="lares-title">
    <xsl:choose>
      <xsl:when test="//t:titleStmt/t:title/text()">
        <xsl:value-of select="//t:titleStmt/t:title"/>
      </xsl:when>
      <xsl:when test="//t:idno[@type = 'filename']/text()">
        <xsl:value-of select="//t:idno[@type = 'filename']"/>
      </xsl:when>
      <xsl:otherwise>
        <xsl:text>EpiDoc example output, LARES style</xsl:text>
      </xsl:otherwise>
    </xsl:choose>
  </xsl:template>

  <!-- all the templates below should be named or moved elsewhere -->
  <xsl:template priority="10" match="t:ref[not(@corresp)][starts-with(., 'http')]">
    <a href="{.}" target="_blank"><xsl:apply-templates/></a>
  </xsl:template>
    
  <xsl:template priority="10" match="t:ref[@corresp]">
    <xsl:apply-templates/>
    <a class="links" href="{@corresp}" target="_blank"><b> ➚</b></a>
  </xsl:template>
  
  <xsl:template priority="10" match="t:w[@lemma]">
      <b><xsl:apply-templates/></b>
      <a class="links" href="{concat('https://logeion.uchicago.edu/', @lemma)}" target="_blank"><b> ➚</b></a> 
  </xsl:template>

  <xsl:template priority="20" match="t:rs[@type][ancestor::t:div[@type='edition']]">
    <span class="popup_box">
      <span class="{lower-case(replace(@type, ';', ' '))}"><b><xsl:apply-templates/></b></span>
      <span class="popup"><xsl:value-of select="replace(replace(@type, ';', ', '), '_', ' ')"/></span>
    </span>
    <a class="links" href="../indices/epidoc/realms.html#{replace(normalize-space(.), ' ', '_')}" target="_blank"><b> ➚</b></a>
  </xsl:template>
  
  <xsl:template priority="10" match="t:quote">
    <p class="quotation"><xsl:apply-templates/></p>
  </xsl:template>
  
  <xsl:template priority="10" match="t:emph">
    <xsl:choose>
      <xsl:when test="ancestor::t:quote and ancestor::t:TEI[not(starts-with(descendant::t:idno[@type='filename'], 'lexicon'))]">
        <span class="speaker"><xsl:apply-templates/></span> <!-- only in book chapters, not in lexicon entries -->
      </xsl:when>
      <xsl:when test="ancestor::t:div[@type='commentary']|ancestor::t:div[@type='bibliography']">
        <span class="emph"><xsl:apply-templates/></span>
      </xsl:when>
      <xsl:otherwise>
        <b><xsl:apply-templates /></b>
      </xsl:otherwise>
    </xsl:choose>
  </xsl:template>
  
  <xsl:template priority="10" match="t:div[@n]">
    <div id="{@n}"><xsl:apply-templates/></div>
  </xsl:template>
  
  <xsl:template priority="10" match="t:lb[@n]">
    <xsl:choose>
      <xsl:when test="not(ancestor::t:quote)"><br/></xsl:when>
      <xsl:when test="ancestor::t:quote and (preceding-sibling::node() or normalize-space(string-join(preceding-sibling::text(), ''))!='')"><br/></xsl:when>
      <xsl:when test="ancestor::t:quote and position()=1"/>
    </xsl:choose>
    <span class="line_number"><xsl:text>(</xsl:text><xsl:value-of select="@n"/><xsl:text>) </xsl:text></span>
  </xsl:template>
  
  <xsl:template priority="10" match="t:quote//t:lb[1][not(@n)]">
    <xsl:choose>
      <xsl:when test="not(preceding-sibling::node()) or not(normalize-space(string-join(preceding-sibling::text(), ''))!='')"/>
      <xsl:otherwise><br/></xsl:otherwise>
    </xsl:choose>
  </xsl:template>  
  
  <xsl:template priority="10" match="t:note">
    <span class="popup_box">
      <sup class="footnote" onclick="togglePopup(event)">
        <xsl:text>[</xsl:text>
        <xsl:choose>
          <xsl:when test="@n">
            <xsl:value-of select="@n"/>
          </xsl:when>
          <xsl:otherwise>
            <xsl:text>*</xsl:text>
          </xsl:otherwise>
        </xsl:choose>
        <xsl:text>]</xsl:text>
      </sup>
      <span class="popup note"><xsl:apply-templates/></span>
    </span>
  </xsl:template>
  
  <xsl:template name="lares-navigation">
    <!-- if you are running this template outside EFES, change the path to the inscriptions list accordingly -->
    <xsl:if test="doc-available(concat('file:',system-property('user.dir'),'/webapps/ROOT/content/lists/all_documents.xml')) = fn:true()">
      <xsl:variable name="list" select="document(concat('file:',system-property('user.dir'),'/webapps/ROOT/content/lists/all_documents.xml'))//t:list"/>
      <xsl:variable name="filename"><xsl:value-of select="lower-case(string(//t:idno[@type='filename'][1]))"/></xsl:variable>
      <xsl:variable name="prev" select="$list/t:item[substring-before(lower-case(@n),'.xml')=$filename]/preceding-sibling::t:item[1]/substring-before(@n,'.xml')"/>
      <xsl:variable name="next" select="$list/t:item[substring-before(lower-case(@n),'.xml')=$filename]/following-sibling::t:item[1]/substring-before(@n,'.xml')"/>
      
      <div class="row">
        <div class="large-12 columns">
          <ul class="pagination">
            <xsl:if test="$prev"><li class="arrow"><a href="./{$prev}.html">&#171; Previous</a></li></xsl:if>
            <xsl:if test="$next"><li class="arrow"><a href="./{$next}.html">Next &#187;</a></li></xsl:if>
          </ul>
        </div>
      </div>
    </xsl:if>
  </xsl:template>

</xsl:stylesheet>
