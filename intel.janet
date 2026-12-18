# Pure-Janet JetBrains-style language intelligence for cpp.

(def- cpp-keywords ["auto" "bool" "break" "case" "catch" "char" "class" "const" "constexpr" "continue" "default" "delete" "do" "double" "else" "enum" "explicit" "extern" "false" "float" "for" "friend" "if" "inline" "int" "long" "mutable" "namespace" "new" "noexcept" "nullptr" "operator" "override" "private" "protected" "public" "return" "short" "signed" "sizeof" "static" "struct" "switch" "template" "this" "throw" "true" "try" "typedef" "typename" "union" "unsigned" "using" "virtual" "void" "volatile" "while"])
(def- cpp-stdlib ["std::vector" "std::string" "std::unique_ptr" "std::shared_ptr" "std::optional" "std::map" "std::unordered_map" "std::move" "std::format" "std::cout"])
(def- cpp-symbol-rules [["class " "class"] ["struct " "struct"] ["enum " "enum"] ["namespace " "module"]])
(def- cpp-import-prefixes ["#include " "import "])

(lang-intel/define "cpp"
  {:keywords cpp-keywords
    :completions (janet-intel/context-completions "cpp" cpp-stdlib)
    :formatter (fn [text &] (janet-format/brace text {:indent 4}))
    :analyze (fn [buf path text]
               (janet-intel/analyze-text "cpp" buf path text cpp-symbol-rules cpp-import-prefixes))
    :hover (janet-intel/hover-with-ast "cpp")
    :inspections [(janet-intel/todo-inspection "cpp")
                  (janet-intel/trailing-ws-inspection "cpp")]
    :intentions [(janet-intel/flip-eq-intention "cpp")
                 (janet-intel/doc-comment-intention "cpp" "//")]})
