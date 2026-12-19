return function(_U)
  return {
    import_separator = ".",
    scopes = {
      namespace_member = true,
      namespace_declaration = true,
      class_declaration = true,
      class_member = true,
      interface_declaration = true,
      interface_member = true,
      struct_declaration = true,
      struct_member = true,
      enum_declaration = true,
      errordomain_declaration = true,
    },

    query = [[
      ((comment) @doc)

      (using_directive (symbol) @path) @import

      (namespace_declaration (symbol (identifier) @name)) @definition.module

      (class_declaration (unqualified_type (symbol (identifier) @name))) @definition.class
      (interface_declaration (unqualified_type (symbol (identifier) @name))) @definition.trait
      (struct_declaration (unqualified_type (symbol (identifier) @name))) @definition.type
      (enum_declaration (symbol (identifier) @name)) @definition.type
      (enum_declaration (enum_value (identifier) @name) @definition.variant (#set! kept "true"))
      (errordomain_declaration (symbol (identifier) @name)) @definition.type
      (errordomain_declaration (errorcode (identifier) @name) @definition.variant (#set! kept "true"))
      (delegate_declaration (symbol (identifier) @name)) @definition.type

      (namespace_member (method_declaration (symbol (identifier) @name) @definition.function))
      (method_declaration (symbol (identifier) @name)) @definition.method
      (creation_method_declaration (symbol (identifier) @name)) @definition.method
      (destructor_declaration (identifier) @name) @definition.method
      (signal_declaration (symbol (identifier) @name)) @definition.method
      (property_declaration (symbol (identifier) @name)) @definition.field
      (field_declaration (identifier) @name) @definition.field

      (constant_declaration (identifier) @name) @definition.constant
    ]],
  }
end
