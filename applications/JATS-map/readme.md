# HTML to JATS conversion

Version of JATS? (Authoring schema?)

Serialization - indented XML, DOCTYPE declaration ...

Sample instance cf `Conversion-zoo.docx`

XSpec

## Body mapping

* structures
  * paragraph
  * lists with and without sub-paragraphs and lists
  * table
  * div
  * section
  * aside? block quotes? specialized list types? other HTML blocks?
* inline elements
  * see xspec
* footnotes and/or endnotes
  * encode note body in line using `<fn>` w/ `<xref>` for subsequent references 
  * two separate sequences/note types when both are present? 
* images / figures?