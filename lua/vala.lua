return function(_U)
  return {
    import_separator = ".",
    scopes = { namespace_declaration = true },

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

      (class_declaration (class_member (method_declaration (symbol (identifier) @name)) @definition.method))
      (class_declaration (class_member (creation_method_declaration (symbol (identifier) @name)) @definition.method))
      (class_declaration (class_member (destructor_declaration (identifier) @name)) @definition.method)
      (class_declaration (class_member (signal_declaration (symbol (identifier) @name)) @definition.method))
      (class_declaration (class_member (property_declaration (symbol (identifier) @name)) @definition.field))
      (class_declaration (class_member (field_declaration (identifier) @name)) @definition.field)

      (interface_declaration (interface_member (method_declaration (symbol (identifier) @name)) @definition.method))
      (interface_declaration (interface_member (property_declaration (symbol (identifier) @name)) @definition.field))

      (struct_declaration (struct_member (field_declaration (identifier) @name)) @definition.field)

      (constant_declaration (identifier) @name) @definition.constant
      (namespace_member (method_declaration (symbol (identifier) @name)) @definition.function)
    ]],
  }
end
