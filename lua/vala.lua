return function(_U)
  local ACCESS = "(access_modifier)? @context"
  local MODIFIERS = "(member_declaration_modifier)* @context"
  local TYPE_DECL_MODIFIERS = "(type_declaration_modifier)* @context"

  -- A method: [access] [modifiers] type name (params) { body }
  local METHOD_SIG = [[
    %s %s
    (type (symbol (identifier))? @context)
    (symbol (identifier) @name)
    (type_arguments)? @context
    "(" @context (parameter)* @context ")" @context
  ]]

  -- A field: [access] [modifiers] type identifier ;
  local FIELD_SIG = [[
    %s %s
    (type (symbol (identifier))? @context)
    (identifier) @name
    (inline_array_type)? @context
    "=" @context (_) @context.short
  ]]

  return {
    import_separator = ".",
    scopes = { namespace_declaration = true },

    query = ([[
      ((comment) @doc)

      (using_directive (symbol) @path) @import

      (namespace_declaration "namespace" @context (symbol (identifier) @name)) @definition.module

      (class_declaration %s %s "class" @context (unqualified_type (symbol (identifier) @name)) (type (symbol (identifier))? @context)?) @definition.class
      (interface_declaration %s %s "interface" @context (unqualified_type (symbol (identifier) @name)) (type (symbol (identifier))? @context)?) @definition.trait
      (struct_declaration %s %s "struct" @context (unqualified_type (symbol (identifier) @name)) (type (symbol (identifier))? @context)?) @definition.type
      (enum_declaration %s %s "enum" @context (symbol (identifier) @name)) @definition.type
      (enum_declaration (enum_value (identifier) @name) @definition.variant (#set! kept "true"))
      (errordomain_declaration %s %s "errordomain" @context (symbol (identifier) @name)) @definition.type
      (errordomain_declaration (errorcode (identifier) @name) @definition.variant (#set! kept "true"))
      (delegate_declaration %s %s "delegate" @context (type (symbol (identifier))? @context) (symbol (identifier) @name) "(" @context (parameter)* @context ")" @context ";" @context) @definition.type

      (class_declaration (class_member (method_declaration %s)) @definition.method)
      (class_declaration (class_member (creation_method_declaration %s)) @definition.method)
      (class_declaration (class_member (constructor_declaration %s)) @definition.method)
      (class_declaration (class_member (destructor_declaration (identifier) @name)) @definition.method)
      (class_declaration (class_member (signal_declaration %s)) @definition.method)
      (class_declaration (class_member (property_declaration %s)) @definition.field)
      (class_declaration (class_member (field_declaration %s)) @definition.field)

      (interface_declaration (interface_member (method_declaration %s)) @definition.method)
      (interface_declaration (interface_member (property_declaration %s)) @definition.field)

      (struct_declaration (struct_member (field_declaration %s)) @definition.field)

      (constant_declaration %s %s "const" @context (type (symbol (identifier))? @context) (identifier) @name "=" @context (_) @context.short ";" @context) @definition.constant

      (method_declaration %s) @definition.function
    ]]):format(
      ACCESS, TYPE_DECL_MODIFIERS,
      ACCESS, TYPE_DECL_MODIFIERS,
      ACCESS, TYPE_DECL_MODIFIERS,
      ACCESS, TYPE_DECL_MODIFIERS,
      ACCESS, TYPE_DECL_MODIFIERS,
      ACCESS, TYPE_DECL_MODIFIERS,
      METHOD_SIG:format(ACCESS, MODIFIERS),
      METHOD_SIG:format(ACCESS, MODIFIERS),
      METHOD_SIG:format(ACCESS, MODIFIERS),
      METHOD_SIG:format(ACCESS, MODIFIERS),
      METHOD_SIG:format(ACCESS, MODIFIERS),
      FIELD_SIG:format(ACCESS, MODIFIERS),
      FIELD_SIG:format(ACCESS, MODIFIERS),
      METHOD_SIG:format(ACCESS, MODIFIERS),
      FIELD_SIG:format(ACCESS, MODIFIERS),
      FIELD_SIG:format(ACCESS, MODIFIERS),
      ACCESS, MODIFIERS,
      METHOD_SIG:format(ACCESS, MODIFIERS)
    ),
  }
end
