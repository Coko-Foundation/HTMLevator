<?xml version="1.0" encoding="ISO-8859-1"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
                xmlns:xs="http://www.w3.org/2001/XMLSchema"
                xmlns:test="http://www.jenitennison.com/xslt/unit-test"
                xmlns:x="http://www.jenitennison.com/xslt/xspec"
                xmlns:__x="http://www.w3.org/1999/XSL/TransformAliasAlias"
                xmlns:pkg="http://expath.org/ns/pkg"
                xmlns:impl="urn:x-xspec:compile:xslt:impl"
                version="2.0"
                exclude-result-prefixes="pkg impl">
   <xsl:import href="file:/C:/Users/Wendell/Documents/Gitlab/HTMLevator/applications/JATS-map/xhtml-jats.xsl"/>
   <xsl:import href="file:/C:/Users/Wendell/AppData/Roaming/com.oxygenxml/extensions/v20.1/frameworks/https___raw.githubusercontent.com_xspec_oXygen_XML_editor_xspec_support_master_build_update_site.xml/xspec.support-1.0.1/src/compiler/generate-tests-utils.xsl"/>
   <xsl:import href="file:/C:/Users/Wendell/AppData/Roaming/com.oxygenxml/extensions/v20.1/frameworks/https___raw.githubusercontent.com_xspec_oXygen_XML_editor_xspec_support_master_build_update_site.xml/xspec.support-1.0.1/src/schematron/sch-location-compare.xsl"/>
   <xsl:namespace-alias stylesheet-prefix="__x" result-prefix="xsl"/>
   <xsl:variable name="x:stylesheet-uri"
                 as="xs:string"
                 select="'file:/C:/Users/Wendell/Documents/Gitlab/HTMLevator/applications/JATS-map/xhtml-jats.xsl'"/>
   <xsl:output name="x:report" method="xml" indent="yes"/>
   <xsl:template name="x:main">
      <xsl:message>
         <xsl:text>Testing with </xsl:text>
         <xsl:value-of select="system-property('xsl:product-name')"/>
         <xsl:text> </xsl:text>
         <xsl:value-of select="system-property('xsl:product-version')"/>
      </xsl:message>
      <xsl:result-document format="x:report">
         <xsl:processing-instruction name="xml-stylesheet">type="text/xsl" href="file:/C:/Users/Wendell/AppData/Roaming/com.oxygenxml/extensions/v20.1/frameworks/https___raw.githubusercontent.com_xspec_oXygen_XML_editor_xspec_support_master_build_update_site.xml/xspec.support-1.0.1/src/compiler/format-xspec-report.xsl"</xsl:processing-instruction>
         <x:report stylesheet="{$x:stylesheet-uri}" date="{current-dateTime()}">
            <xsl:call-template name="x:d5e2"/>
            <xsl:call-template name="x:d5e64"/>
         </x:report>
      </xsl:result-document>
   </xsl:template>
   <xsl:template name="x:d5e2">
      <xsl:message>Basic inlines</xsl:message>
      <x:scenario>
         <x:label>Basic inlines</x:label>
         <x:context>
            <body xmlns="http://www.w3.org/1999/xhtml">
               <p>
                  <a href="file.html">
                     <xsl:text>external link</xsl:text>
                  </a>
                  <a href="#target">
                     <xsl:text>internal link</xsl:text>
                  </a>
                  <b>
                     <xsl:text>bold</xsl:text>
                  </b>
                  <xsl:comment>&lt;br/&gt; break</xsl:comment>
                  <cite>
                     <xsl:text>cite</xsl:text>
                  </cite>
                  <code>
                     <xsl:text>inline code</xsl:text>
                  </code>
                  <em>
                     <xsl:text>emphasis</xsl:text>
                  </em>
                  <i>
                     <xsl:text>italic</xsl:text>
                  </i>
                  <q>
                     <xsl:text>quoth</xsl:text>
                  </q>
                  <strong>
                     <xsl:text>strong</xsl:text>
                  </strong>
                  <sub>
                     <xsl:text>subscript</xsl:text>
                  </sub>
                  <sup>
                     <xsl:text>superscript</xsl:text>
                  </sup>
                  <u>
                     <xsl:text>underline</xsl:text>
                  </u>
               </p>
               <p id="target">
                  <xsl:text>Target p with id</xsl:text>
               </p>
            </body>
         </x:context>
         <xsl:variable name="x:result" as="item()*">
            <xsl:variable name="impl:context-doc" as="document-node()">
               <xsl:document>
                  <body xmlns="http://www.w3.org/1999/xhtml">
                     <p>
                        <a href="file.html">
                           <xsl:text>external link</xsl:text>
                        </a>
                        <a href="#target">
                           <xsl:text>internal link</xsl:text>
                        </a>
                        <b>
                           <xsl:text>bold</xsl:text>
                        </b>
                        <xsl:comment>&lt;br/&gt; break</xsl:comment>
                        <cite>
                           <xsl:text>cite</xsl:text>
                        </cite>
                        <code>
                           <xsl:text>inline code</xsl:text>
                        </code>
                        <em>
                           <xsl:text>emphasis</xsl:text>
                        </em>
                        <i>
                           <xsl:text>italic</xsl:text>
                        </i>
                        <q>
                           <xsl:text>quoth</xsl:text>
                        </q>
                        <strong>
                           <xsl:text>strong</xsl:text>
                        </strong>
                        <sub>
                           <xsl:text>subscript</xsl:text>
                        </sub>
                        <sup>
                           <xsl:text>superscript</xsl:text>
                        </sup>
                        <u>
                           <xsl:text>underline</xsl:text>
                        </u>
                     </p>
                     <p id="target">
                        <xsl:text>Target p with id</xsl:text>
                     </p>
                  </body>
               </xsl:document>
            </xsl:variable>
            <xsl:variable name="impl:context" select="$impl:context-doc/node()"/>
            <xsl:apply-templates select="$impl:context"/>
         </xsl:variable>
         <xsl:call-template name="test:report-value">
            <xsl:with-param name="value" select="$x:result"/>
            <xsl:with-param name="wrapper-name" select="'x:result'"/>
            <xsl:with-param name="wrapper-ns" select="'http://www.jenitennison.com/xslt/xspec'"/>
         </xsl:call-template>
         <xsl:call-template name="x:d5e34">
            <xsl:with-param name="x:result" select="$x:result"/>
         </xsl:call-template>
      </x:scenario>
   </xsl:template>
   <xsl:template name="x:d5e34">
      <xsl:param name="x:result" required="yes"/>
      <xsl:message>JATS result</xsl:message>
      <xsl:variable name="impl:expected-doc" as="document-node()">
         <xsl:document>
            <body>
               <p>
                  <ext-link xmlns:xlink="http://www.w3.org/1999/xlink" xlink:href="file.html">
                     <xsl:text>external link</xsl:text>
                  </ext-link>
                  <xref rid="target">
                     <xsl:text>internal link</xsl:text>
                  </xref>
                  <bold>
                     <xsl:text>bold</xsl:text>
                  </bold>
                  <mixed-citation>
                     <xsl:text>cite</xsl:text>
                  </mixed-citation>
                  <code>
                     <xsl:text>inline code</xsl:text>
                  </code>
                  <italic>
                     <xsl:text>emphasis</xsl:text>
                  </italic>
                  <italic>
                     <xsl:text>italic</xsl:text>
                  </italic>
                  <styled-content style="quoted">
                     <xsl:text>quoth</xsl:text>
                  </styled-content>
                  <bold>
                     <xsl:text>strong</xsl:text>
                  </bold>
                  <sub>
                     <xsl:text>subscript</xsl:text>
                  </sub>
                  <sup>
                     <xsl:text>superscript</xsl:text>
                  </sup>
                  <underline>
                     <xsl:text>underline</xsl:text>
                  </underline>
               </p>
               <p id="target">
                  <xsl:text>Target p with id</xsl:text>
               </p>
            </body>
         </xsl:document>
      </xsl:variable>
      <xsl:variable name="impl:expected" select="$impl:expected-doc/node()"/>
      <xsl:variable name="impl:successful"
                    as="xs:boolean"
                    select="test:deep-equal($impl:expected, $x:result, 2)"/>
      <xsl:if test="not($impl:successful)">
         <xsl:message>      FAILED</xsl:message>
      </xsl:if>
      <x:test successful="{$impl:successful}">
         <x:label>JATS result</x:label>
         <xsl:call-template name="test:report-value">
            <xsl:with-param name="value" select="$impl:expected"/>
            <xsl:with-param name="wrapper-name" select="'x:expect'"/>
            <xsl:with-param name="wrapper-ns" select="'http://www.jenitennison.com/xslt/xspec'"/>
         </xsl:call-template>
      </x:test>
   </xsl:template>
   <xsl:template name="x:d5e64">
      <xsl:message>Lists of whatever sort</xsl:message>
      <x:scenario>
         <x:label>Lists of whatever sort</x:label>
         <x:context>
            <ul>
               <li>
                  <xsl:text>Here's stuff in a list</xsl:text>
               </li>
            </ul>
            <ul>
               <li>
                  <p>
                     <xsl:text>Here's stuff in a list</xsl:text>
                  </p>
                  <p>
                     <xsl:text>but structured with paragraphs</xsl:text>
                  </p>
               </li>
               <li>
                  <p>
                     <xsl:text>Another item</xsl:text>
                  </p>
               </li>
               <li>
                  <xsl:text>list item with </xsl:text>
                  <br/>
                  <xsl:text> implicit structure</xsl:text>
               </li>
            </ul>
         </x:context>
      </x:scenario>
   </xsl:template>
</xsl:stylesheet>
