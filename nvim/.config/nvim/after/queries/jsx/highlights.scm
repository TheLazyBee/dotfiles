; extends

((jsx_attribute (property_identifier) @tag.attribute.jsx)
  (#set! priority 130))

([
  (jsx_opening_element name: (identifier) @tag.component)
  (jsx_closing_element name: (identifier) @tag.component)
  (jsx_self_closing_element name: (identifier) @tag.component)
]
  (#lua-match? @tag.component "^[A-Z]")
  (#set! priority 130))

([
  (jsx_opening_element name: (member_expression property: (property_identifier) @tag.component))
  (jsx_closing_element name: (member_expression property: (property_identifier) @tag.component))
  (jsx_self_closing_element name: (member_expression property: (property_identifier) @tag.component))
]
  (#set! priority 130))

((jsx_attribute
  (property_identifier) @_class_attribute
  (string) @string.jsx.class)
  (#eq? @_class_attribute "className")
  (#set! priority 130))

((jsx_text) @markup.jsx.text
  (#set! priority 110))
