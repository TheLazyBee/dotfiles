; extends

([
  (interface_declaration name: (type_identifier) @type.named.declaration)
  (type_alias_declaration name: (type_identifier) @type.named.declaration)
]
  (#set! priority 130))

((predefined_type) @type.builtin
  (#set! priority 130))
