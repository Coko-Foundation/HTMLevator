<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:xs="http://www.w3.org/2001/XMLSchema"
  xmlns:math="http://www.w3.org/2005/xpath-functions/math"
  exclude-result-prefixes="xs math"
  version="3.0"
  xpath-default-namespace="http://www.w3.org/1999/xhtml">
  

  <xsl:template match="html">
    <xsl:apply-templates select="body"/>
  </xsl:template>
  
  <!-- By default we cast over to the target (with no no namespace) -->
  <!-- This may result in invalid results for any HTML not accounted for. -->
  <xsl:template match="*">
    <xsl:element name="{ local-name() }">
      <xsl:apply-templates select="@*"/>
      <xsl:apply-templates/>
    </xsl:element>
  </xsl:template>
  
  <xsl:template match="@class | @data-xsweet-list-level | @data-xsweet-outline-level"/>
  
  <xsl:template match="@*">
    <xsl:copy-of select="."/>
  </xsl:template>
  
  <xsl:template match="p">
    <p>
      <xsl:apply-templates select="@*"/>
      <xsl:apply-templates/>
    </p>
  </xsl:template>
  
  <xsl:template priority="2" match="a[starts-with(@href,'#')]">
    <xref rid="{substring-after(@href,'#')}">
      <xsl:apply-templates/>
    </xref>
  </xsl:template>
  
  <xsl:template match="a[@href]">
    <ext-link xlink:href="{@href}" xmlns:xlink="http://www.w3.org/1999/xlink">
      <xsl:apply-templates/>
    </ext-link>
  </xsl:template>
  
  <xsl:template match="a[empty(@href)]">
    <target>
      <xsl:apply-templates select="@*"/>
      <xsl:apply-templates/>
    </target>
  </xsl:template>
  
  <xsl:template match="b | strong">
    <bold>
      <xsl:apply-templates/>
    </bold>
  </xsl:template>

  <!-- usually not going to be valid:
  <xsl:template match="br">
    <lb>
      <xsl:apply-templates/>
    </lb>
  </xsl:template> -->
  
  <xsl:template match="cite">
    <mixed-citation>
      <xsl:apply-templates/>
    </mixed-citation>    
  </xsl:template>

  <xsl:template match="code">
    <code>
      <xsl:apply-templates/>
    </code>
  </xsl:template>

  <xsl:template match="em | i">
    <italic>
      <xsl:apply-templates/>
    </italic>
  </xsl:template>

  <xsl:template match="q">
    <styled-content style="quoted">
      <xsl:apply-templates/>
    </styled-content>
  </xsl:template>
  
  <xsl:template match="sub">
    <sub>
      <xsl:apply-templates/>
    </sub>
  </xsl:template>
  
  <xsl:template match="sup">
    <sup>
      <xsl:apply-templates/>
    </sup>
  </xsl:template>
  
  <xsl:template match="u">
    <underline>
      <xsl:apply-templates/>
    </underline>
  </xsl:template>
  
  <xsl:template match="ul">
    <list list-type="bullet">
      <xsl:apply-templates/>
    </list>
  </xsl:template>
  
  <xsl:template match="li">
    <list-item>
      <xsl:apply-templates/>
    </list-item>
  </xsl:template>

  <xsl:template match="section">
    <sec>
      <xsl:apply-templates select="@*"/>
      <xsl:apply-templates/>
    </sec>
  </xsl:template>
  
  <!-- div elements that aren't cleanly nested don't match here -->
  <xsl:template match="div[empty(following-sibling::* except following-sibling::div)]">
    <sec>
      <title/>
      <xsl:apply-templates select="@*"/>
      <xsl:apply-templates/>
    </sec>  
  </xsl:template>
  
  <!-- hopeful ... -->
  <xsl:template match="h1 | h2 | h3 | h4 | h5 | h6">
    <title>
      <xsl:apply-templates/>
    </title>
  </xsl:template>
  
  <xsl:template match="table">
    <table-wrap>
      <xsl:next-match/>
    </table-wrap>
  </xsl:template>
  
  <xsl:template priority="2" match="span[@class]">
    <named-content>
      <xsl:attribute name="content-type" select="@class"/>
    </named-content>
  </xsl:template>

  <xsl:template match="span[@style]">
    <styled-content>
      <xsl:copy-of select="@style"/>
    </styled-content>
  </xsl:template>
</xsl:stylesheet>