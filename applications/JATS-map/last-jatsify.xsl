<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
  xmlns:xs="http://www.w3.org/2001/XMLSchema"
  xmlns:math="http://www.w3.org/2005/xpath-functions/math"
  exclude-result-prefixes="xs math"
  version="3.0">

  <xsl:mode on-no-match="shallow-copy"/>
  
  <xsl:template match="/">
    <article dtd-version="1.1" xmlns:xlink="http://www.w3.org/1999/xlink"
      xmlns:mml="http://www.w3.org/1998/Math/MathML">
      <xsl:copy-of select="$front-matter"/>
        <xsl:apply-templates/>
    </article>
  </xsl:template>
  
  <xsl:variable name="front-matter">
    <front>
      <article-meta>
        <title-group>
          <article-title><!-- article title --></article-title>
        </title-group>
        <contrib-group>
          <contrib>
            <name>
              <surname><!-- surname --></surname>
              <given-names><!-- given names --></given-names>
            </name>
          </contrib>
        </contrib-group>
        <abstract>
          <p><!-- abstract paragraph --></p>
        </abstract>
      </article-meta>
    </front>
  </xsl:variable>

</xsl:stylesheet>