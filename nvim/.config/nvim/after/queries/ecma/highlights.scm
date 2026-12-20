; extends

([
  (function_declaration name: (identifier) @function.declaration)
  (generator_function_declaration name: (identifier) @function.declaration)
  (method_definition
    name: [(property_identifier) (private_property_identifier)] @function.declaration)
  (variable_declarator
    name: (identifier) @function.declaration
    value: [(arrow_function) (function_expression)])
  (class_declaration name: (_) @type.class.declaration)
]
  (#set! priority 130))

; Give every imported binding the same color, including both sides of aliases.
((import_clause
  [
    (identifier) @variable.import
    (namespace_import (identifier) @variable.import)
    (named_imports (import_specifier (identifier) @variable.import))
  ])
  (#set! priority 130))
