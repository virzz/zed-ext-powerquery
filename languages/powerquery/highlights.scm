; PowerQuery commands
(command_name) @keyword

; PowerQuery structural words used inside commands and expressions.
(keyword) @keyword

; Comments
(comment) @comment

; Literals
(string) @string
(escape_sequence) @string.escape
(single_quote_string_content) @string
(double_quote_string_content) @string
(number) @number
(boolean) @boolean
(null) @constant.builtin
(wildcard) @operator

; Dataset shortcut fields, e.g. #ip, #hash, #cmdline.
(shortcut) @constant.builtin

; Template-render placeholders, e.g. <event.id>, <agent.uuid>.
(template_variable) @variable.special

; $"regex" shorthand searches message in the initial filter.
(regex_search
  "$" @operator
  (string) @string.regex)

; Field paths and identifiers
(field) @variable.member
(identifier) @variable

; Functions and method chaining for scalar, aggregate, array, network,
; timestamp, and JSON helpers.
(function_call
  function: [
    (identifier)
    (field)
  ] @function)

(method_call
  method: (identifier) @function.method)

(lambda_expression
  (keyword) @keyword)

; Assignment names in let/columns/group/lookup/on clauses.
(assignment
  name: [
    (field)
    (identifier)
    (string)
  ] @variable.parameter)

; Operators and punctuation
[
  "|"
  "="
  "=="
  "!="
  "<"
  "<="
  ">"
  ">="
  "&&"
  "||"
  "!"
  "+"
  "-"
  "*"
  "/"
  "%"
  "?"
  ":"
  "->"
] @operator

(operator) @operator

[
  "("
  ")"
  ","
] @punctuation.delimiter
