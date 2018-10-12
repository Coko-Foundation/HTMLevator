<?xml version="1.0" encoding="ISO-8859-1"?>
<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform"
                xmlns:xs="http://www.w3.org/2001/XMLSchema"
                xmlns:test="http://www.jenitennison.com/xslt/unit-test"
                xmlns:x="http://www.jenitennison.com/xslt/xspec"
                xmlns:__x="http://www.w3.org/1999/XSL/TransformAliasAlias"
                xmlns:pkg="http://expath.org/ns/pkg"
                xmlns:impl="urn:x-xspec:compile:xslt:impl"
                xmlns="http://www.w3.org/1999/xhtml"
                version="2.0"
                exclude-result-prefixes="pkg impl">
   <xsl:import href="file:/C:/Users/Wendell/Documents/Gitlab/HTMLevator/applications/hyperlink-inferencer/hyperlink-inferencer.xsl"/>
   <xsl:import href="file:/C:/Users/Wendell/AppData/Roaming/com.oxygenxml/extensions/v20.1/frameworks/https___raw.githubusercontent.com_xspec_oXygen_XML_editor_xspec_support_master_build_update_site.xml/xspec.support-1.0.1/src/compiler/generate-tests-utils.xsl"/>
   <xsl:import href="file:/C:/Users/Wendell/AppData/Roaming/com.oxygenxml/extensions/v20.1/frameworks/https___raw.githubusercontent.com_xspec_oXygen_XML_editor_xspec_support_master_build_update_site.xml/xspec.support-1.0.1/src/schematron/sch-location-compare.xsl"/>
   <xsl:namespace-alias stylesheet-prefix="__x" result-prefix="xsl"/>
   <xsl:variable name="x:stylesheet-uri"
                 as="xs:string"
                 select="'file:/C:/Users/Wendell/Documents/Gitlab/HTMLevator/applications/hyperlink-inferencer/hyperlink-inferencer.xsl'"/>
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
            <xsl:call-template name="x:d5e9"/>
            <xsl:call-template name="x:d5e18"/>
         </x:report>
      </xsl:result-document>
   </xsl:template>
   <xsl:template name="x:d5e2">
      <xsl:message>Raw file name</xsl:message>
      <x:scenario>
         <x:label>Raw file name</x:label>
         <x:context>
            <p>
               <xsl:text>This: mycatpic.jpg.</xsl:text>
            </p>
         </x:context>
         <xsl:variable name="x:result" as="item()*">
            <xsl:variable name="impl:context-doc" as="document-node()">
               <xsl:document>
                  <p>
                     <xsl:text>This: mycatpic.jpg.</xsl:text>
                  </p>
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
         <xsl:call-template name="x:d5e6">
            <xsl:with-param name="x:result" select="$x:result"/>
         </xsl:call-template>
      </x:scenario>
   </xsl:template>
   <xsl:template name="x:d5e6">
      <xsl:param name="x:result" required="yes"/>
      <xsl:message>Linked</xsl:message>
      <xsl:variable name="impl:expected-doc" as="document-node()">
         <xsl:document>
            <p>
               <xsl:text>This: mycatpic.jpg.</xsl:text>
            </p>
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
         <x:label>Linked</x:label>
         <xsl:call-template name="test:report-value">
            <xsl:with-param name="value" select="$impl:expected"/>
            <xsl:with-param name="wrapper-name" select="'x:expect'"/>
            <xsl:with-param name="wrapper-ns" select="'http://www.jenitennison.com/xslt/xspec'"/>
         </xsl:call-template>
      </x:test>
   </xsl:template>
   <xsl:template name="x:d5e9">
      <xsl:message>With trailing slash</xsl:message>
      <x:scenario>
         <x:label>With trailing slash</x:label>
         <x:context>
            <p>
               <xsl:text>This: http://www.arsdisputandi.org/</xsl:text>
            </p>
         </x:context>
         <xsl:variable name="x:result" as="item()*">
            <xsl:variable name="impl:context-doc" as="document-node()">
               <xsl:document>
                  <p>
                     <xsl:text>This: http://www.arsdisputandi.org/</xsl:text>
                  </p>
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
         <xsl:call-template name="x:d5e13">
            <xsl:with-param name="x:result" select="$x:result"/>
         </xsl:call-template>
      </x:scenario>
   </xsl:template>
   <xsl:template name="x:d5e13">
      <xsl:param name="x:result" required="yes"/>
      <xsl:message>Linked</xsl:message>
      <xsl:variable name="impl:expected-doc" as="document-node()">
         <xsl:document>
            <p>
               <xsl:text>This: </xsl:text>
               <a href="http://www.arsdisputandi.org/">
                  <xsl:text>http://www.arsdisputandi.org/</xsl:text>
               </a>
            </p>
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
         <x:label>Linked</x:label>
         <xsl:call-template name="test:report-value">
            <xsl:with-param name="value" select="$impl:expected"/>
            <xsl:with-param name="wrapper-name" select="'x:expect'"/>
            <xsl:with-param name="wrapper-ns" select="'http://www.jenitennison.com/xslt/xspec'"/>
         </xsl:call-template>
      </x:test>
   </xsl:template>
   <xsl:template name="x:d5e18">
      <xsl:message>Big Grab Bag</xsl:message>
      <x:scenario>
         <x:label>Big Grab Bag</x:label>
         <x:context>
            <html>
               <head>
                  <meta charset="UTF-8"/>
               </head>
               <body>
                  <div>
                     <p>
                        <b>
                           <xsl:text>Here's some</xsl:text>
                        </b>
                        <b>
                           <xsl:text> bold for</xsl:text>
                        </b>
                        <b>
                           <xsl:text>you</xsl:text>
                        </b>
                        <xsl:text>.</xsl:text>
                     </p>
                     <h1>
                        <xsl:text>Substitution macros</xsl:text>
                     </h1>
                     <p>
                        <xsl:text>...the lion sleeps tonight...</xsl:text>
                     </p>
                     <p>
                        <xsl:text>www.wendellpiez.com</xsl:text>
                     </p>
                     <p>
                        <xsl:text>there's a file at ... file:/D:/Work/Projects/Customers/Coko/Data/url-reading-testing.html</xsl:text>
                     </p>
                     <p>
                        <xsl:text>Hyperlink inferencing might work on any domain and many file formats</xsl:text>
                     </p>
                     <p>
                        <xsl:text>http:where.are.we.now.com</xsl:text>
                     </p>
                     <p>
                        <xsl:text>Here's a pretty insane one: http://www5.iadb.org/mif/ProgramsandProjects/AccesstoFinance/Remittances/tabid/215/language/en-US/Default.aspx okay?</xsl:text>
                     </p>
                     <p>
                        <xsl:text>http://www.nmta.us/site/page.php?347</xsl:text>
                     </p>
                     <p>
                        <xsl:text>http://www.profeco.gob.mx/envio/cuadros.asp</xsl:text>
                     </p>
                     <p>
                        <xsl:text>ftp://ftp.my.site.org is also a link!</xsl:text>
                     </p>
                     <p>
                        <xsl:text>http://www.ime.gob.mx/ime2/images/educacion_financiera/acuerdo_bancos_consulados.pdf</xsl:text>
                     </p>
                     <p>
                        <xsl:text>and finally we have ... http://sccounty01.co.santa-cruz.ca.us/bds/Govstream/ASP/Display/PdfFinder.asp?Type=Agenda&amp;MeetingDate=20020618&amp;Filename=051.pdf</xsl:text>
                     </p>
                     <p>
                        <xsl:text>Here's my home page: http://www.piez.org/wendell</xsl:text>
                     </p>
                     <xsl:text> also pellucidliterature.org.
        </xsl:text>
                  </div>
               </body>
            </html>
         </x:context>
         <xsl:variable name="x:result" as="item()*">
            <xsl:variable name="impl:context-doc" as="document-node()">
               <xsl:document>
                  <html>
                     <head>
                        <meta charset="UTF-8"/>
                     </head>
                     <body>
                        <div>
                           <p>
                              <b>
                                 <xsl:text>Here's some</xsl:text>
                              </b>
                              <b>
                                 <xsl:text> bold for</xsl:text>
                              </b>
                              <b>
                                 <xsl:text>you</xsl:text>
                              </b>
                              <xsl:text>.</xsl:text>
                           </p>
                           <h1>
                              <xsl:text>Substitution macros</xsl:text>
                           </h1>
                           <p>
                              <xsl:text>...the lion sleeps tonight...</xsl:text>
                           </p>
                           <p>
                              <xsl:text>www.wendellpiez.com</xsl:text>
                           </p>
                           <p>
                              <xsl:text>there's a file at ... file:/D:/Work/Projects/Customers/Coko/Data/url-reading-testing.html</xsl:text>
                           </p>
                           <p>
                              <xsl:text>Hyperlink inferencing might work on any domain and many file formats</xsl:text>
                           </p>
                           <p>
                              <xsl:text>http:where.are.we.now.com</xsl:text>
                           </p>
                           <p>
                              <xsl:text>Here's a pretty insane one: http://www5.iadb.org/mif/ProgramsandProjects/AccesstoFinance/Remittances/tabid/215/language/en-US/Default.aspx okay?</xsl:text>
                           </p>
                           <p>
                              <xsl:text>http://www.nmta.us/site/page.php?347</xsl:text>
                           </p>
                           <p>
                              <xsl:text>http://www.profeco.gob.mx/envio/cuadros.asp</xsl:text>
                           </p>
                           <p>
                              <xsl:text>ftp://ftp.my.site.org is also a link!</xsl:text>
                           </p>
                           <p>
                              <xsl:text>http://www.ime.gob.mx/ime2/images/educacion_financiera/acuerdo_bancos_consulados.pdf</xsl:text>
                           </p>
                           <p>
                              <xsl:text>and finally we have ... http://sccounty01.co.santa-cruz.ca.us/bds/Govstream/ASP/Display/PdfFinder.asp?Type=Agenda&amp;MeetingDate=20020618&amp;Filename=051.pdf</xsl:text>
                           </p>
                           <p>
                              <xsl:text>Here's my home page: http://www.piez.org/wendell</xsl:text>
                           </p>
                           <xsl:text> also pellucidliterature.org.
        </xsl:text>
                        </div>
                     </body>
                  </html>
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
         <xsl:call-template name="x:d5e61">
            <xsl:with-param name="x:result" select="$x:result"/>
         </xsl:call-template>
      </x:scenario>
   </xsl:template>
   <xsl:template name="x:d5e61">
      <xsl:param name="x:result" required="yes"/>
      <xsl:message>With links marked up in line</xsl:message>
      <xsl:variable name="impl:expected-doc" as="document-node()">
         <xsl:document>
            <html>
               <head>
                  <meta charset="UTF-8"/>
               </head>
               <body>
                  <div>
                     <p>
                        <b>
                           <xsl:text>Here's some</xsl:text>
                        </b>
                        <b>
                           <xsl:text> bold for</xsl:text>
                        </b>
                        <b>
                           <xsl:text>you</xsl:text>
                        </b>
                        <xsl:text>.</xsl:text>
                     </p>
                     <h1>
                        <xsl:text>Substitution macros</xsl:text>
                     </h1>
                     <p>
                        <xsl:text>...the lion sleeps tonight...</xsl:text>
                     </p>
                     <p>
                        <a href="http://www.wendellpiez.com">
                           <xsl:text>www.wendellpiez.com</xsl:text>
                        </a>
                     </p>
                     <p>
                        <xsl:text>there's a file at ... file:/D:/Work/Projects/Customers/Coko/Data/url-reading-testing.html</xsl:text>
                     </p>
                     <p>
                        <xsl:text>Hyperlink inferencing might work on any domain and many file formats</xsl:text>
                     </p>
                     <p>
                        <a href="http://http:where.are.we.now.com">
                           <xsl:text>http:where.are.we.now.com</xsl:text>
                        </a>
                     </p>
                     <p>
                        <xsl:text>Here's a pretty insane one: </xsl:text>
                        <a href="http://www5.iadb.org/mif/ProgramsandProjects/AccesstoFinance/Remittances/tabid/215/language/en-US/Default.aspx">
                           <xsl:text>http://www5.iadb.org/mif/ProgramsandProjects/AccesstoFinance/Remittances/tabid/215/language/en-US/Default.aspx</xsl:text>
                        </a>
                        <xsl:text> okay?</xsl:text>
                     </p>
                     <p>
                        <a href="http://www.nmta.us/site/page.php?347">
                           <xsl:text>http://www.nmta.us/site/page.php?347</xsl:text>
                        </a>
                     </p>
                     <p>
                        <a href="http://www.profeco.gob.mx/envio/cuadros.asp">
                           <xsl:text>http://www.profeco.gob.mx/envio/cuadros.asp</xsl:text>
                        </a>
                     </p>
                     <p>
                        <a href="ftp://ftp.my.site.org">
                           <xsl:text>ftp://ftp.my.site.org</xsl:text>
                        </a>
                        <xsl:text> is also a link!</xsl:text>
                     </p>
                     <p>
                        <a href="http://www.ime.gob.mx/ime2/images/educacion_financiera/acuerdo_bancos_consulados.pdf">
                           <xsl:text>http://www.ime.gob.mx/ime2/images/educacion_financiera/acuerdo_bancos_consulados.pdf</xsl:text>
                        </a>
                     </p>
                     <p>
                        <xsl:text>and finally we have ... </xsl:text>
                        <a href="http://sccounty01.co.santa-cruz.ca.us/bds/Govstream/ASP/Display/PdfFinder.asp?Type=Agenda&amp;MeetingDate=20020618&amp;Filename=051.pdf">
                           <xsl:text>http://sccounty01.co.santa-cruz.ca.us/bds/Govstream/ASP/Display/PdfFinder.asp?Type=Agenda&amp;MeetingDate=20020618&amp;Filename=051.pdf</xsl:text>
                        </a>
                     </p>
                     <p>
                        <xsl:text>Here's my home page: </xsl:text>
                        <a href="http://www.piez.org/wendell">
                           <xsl:text>http://www.piez.org/wendell</xsl:text>
                        </a>
                     </p>
                     <xsl:text> also </xsl:text>
                     <a href="http://pellucidliterature.org">
                        <xsl:text>pellucidliterature.org</xsl:text>
                     </a>
                     <xsl:text>.
        </xsl:text>
                  </div>
               </body>
            </html>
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
         <x:label>With links marked up in line</x:label>
         <xsl:call-template name="test:report-value">
            <xsl:with-param name="value" select="$impl:expected"/>
            <xsl:with-param name="wrapper-name" select="'x:expect'"/>
            <xsl:with-param name="wrapper-ns" select="'http://www.jenitennison.com/xslt/xspec'"/>
         </xsl:call-template>
      </x:test>
   </xsl:template>
</xsl:stylesheet>
