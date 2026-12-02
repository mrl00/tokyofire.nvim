local colors = {
  _name = "tokyofire_silver",
  _style = "silver",
  bg = "#101010",
  bg_dark = "#101010",
  bg_dark1 = "#101010",
  bg_float = "#101010",
  bg_highlight = "#1c1d1d",
  bg_popup = "#101010",
  bg_search = "#34383a",
  bg_sidebar = "#101010",
  bg_statusline = "#101010",
  bg_visual = "#1e2021",
  black = "#0d0d0d",
  blue = "#e7e8e6",
  blue0 = "#34383a",
  blue1 = "#a5b9be",
  blue2 = "#a5b9be",
  blue5 = "#c6cdd0",
  blue6 = "#c19a9c",
  blue7 = "#34383a",
  border = "#0d0d0d",
  border_highlight = "#87979b",
  comment = "#80898b",
  cyan = "#c6cdd0",
  dark3 = "#80898b",
  dark5 = "#a5b9be",
  diff = {
    add = "#2c2e2f",
    change = "#151616",
    delete = "#45161e",
    text = "#34383a"
  },
  error = "#e32649",
  fg = "#e7e8e6",
  fg_dark = "#c6cdd0",
  fg_float = "#e7e8e6",
  fg_gutter = "#34383a",
  fg_sidebar = "#c6cdd0",
  git = {
    add = "#a5b9be",
    change = "#c19a9c",
    delete = "#e32649",
    ignore = "#80898b"
  },
  green = "#c6cdd0",
  green1 = "#a5b9be",
  green2 = "#80898b",
  hint = "#a5b9be",
  info = "#a5b9be",
  magenta = "#c6cdd0",
  magenta2 = "#9b243e",
  none = "NONE",
  orange = "#c19a9c",
  purple = "#f4f4f2",
  rainbow = { "#e7e8e6", "#c19a9c", "#c6cdd0", "#a5b9be", "#c6cdd0", "#f4f4f2", "#c19a9c", "#e32649" },
  red = "#e32649",
  red1 = "#e32649",
  teal = "#a5b9be",
  terminal = {
    black = "#0d0d0d",
    black_bright = "#34383a",
    blue = "#e7e8e6",
    blue_bright = "#f6f6f5",
    cyan = "#c6cdd0",
    cyan_bright = "#d6dbdd",
    green = "#c6cdd0",
    green_bright = "#d6dbdd",
    magenta = "#c6cdd0",
    magenta_bright = "#d6dbdd",
    red = "#e32649",
    red_bright = "#f63555",
    white = "#c6cdd0",
    white_bright = "#e7e8e6",
    yellow = "#c19a9c",
    yellow_bright = "#c9a9ab"
  },
  terminal_black = "#34383a",
  todo = "#e7e8e6",
  warning = "#c19a9c",
  yellow = "#c19a9c"
}

local highlights = {
  ["@annotation"] = "PreProc",
  ["@attribute"] = "PreProc",
  ["@boolean"] = "Boolean",
  ["@character"] = "Character",
  ["@character.printf"] = "SpecialChar",
  ["@character.special"] = "SpecialChar",
  ["@comment"] = "Comment",
  ["@comment.error"] = {
    fg = "#e32649"
  },
  ["@comment.hint"] = {
    fg = "#a5b9be"
  },
  ["@comment.info"] = {
    fg = "#a5b9be"
  },
  ["@comment.note"] = {
    fg = "#a5b9be"
  },
  ["@comment.todo"] = {
    fg = "#e7e8e6"
  },
  ["@comment.warning"] = {
    fg = "#c19a9c"
  },
  ["@constant"] = "Constant",
  ["@constant.builtin"] = "Special",
  ["@constant.macro"] = "Define",
  ["@constructor"] = {
    fg = "#c6cdd0"
  },
  ["@constructor.tsx"] = {
    fg = "#a5b9be"
  },
  ["@diff.delta"] = "DiffChange",
  ["@diff.minus"] = "DiffDelete",
  ["@diff.plus"] = "DiffAdd",
  ["@function"] = "Function",
  ["@function.builtin"] = "Special",
  ["@function.call"] = "@function",
  ["@function.macro"] = "Macro",
  ["@function.method"] = "Function",
  ["@function.method.call"] = "@function.method",
  ["@keyword"] = {
    bold = true,
    fg = "#f4f4f2"
  },
  ["@keyword.conditional"] = "Conditional",
  ["@keyword.coroutine"] = "@keyword",
  ["@keyword.debug"] = "Debug",
  ["@keyword.directive"] = "PreProc",
  ["@keyword.directive.define"] = "Define",
  ["@keyword.exception"] = "Exception",
  ["@keyword.function"] = {
    fg = "#c6cdd0"
  },
  ["@keyword.import"] = "Include",
  ["@keyword.operator"] = "@operator",
  ["@keyword.repeat"] = "Repeat",
  ["@keyword.return"] = "@keyword",
  ["@keyword.storage"] = "StorageClass",
  ["@label"] = {
    fg = "#e7e8e6"
  },
  ["@lsp.type.boolean"] = "@boolean",
  ["@lsp.type.builtinType"] = "@type.builtin",
  ["@lsp.type.comment"] = "@comment",
  ["@lsp.type.decorator"] = "@attribute",
  ["@lsp.type.deriveHelper"] = "@attribute",
  ["@lsp.type.enum"] = "@type",
  ["@lsp.type.enumMember"] = "@constant",
  ["@lsp.type.escapeSequence"] = "@string.escape",
  ["@lsp.type.formatSpecifier"] = "@markup.list",
  ["@lsp.type.generic"] = "@variable",
  ["@lsp.type.interface"] = {
    fg = "#b9c7ca"
  },
  ["@lsp.type.keyword"] = "@keyword",
  ["@lsp.type.lifetime"] = "@keyword.storage",
  ["@lsp.type.namespace"] = "@module",
  ["@lsp.type.namespace.python"] = "@variable",
  ["@lsp.type.number"] = "@number",
  ["@lsp.type.operator"] = "@operator",
  ["@lsp.type.parameter"] = "@variable.parameter",
  ["@lsp.type.property"] = "@property",
  ["@lsp.type.selfKeyword"] = "@variable.builtin",
  ["@lsp.type.selfTypeKeyword"] = "@variable.builtin",
  ["@lsp.type.string"] = "@string",
  ["@lsp.type.typeAlias"] = "@type.definition",
  ["@lsp.type.unresolvedReference"] = {
    sp = "#e32649",
    undercurl = true
  },
  ["@lsp.type.variable"] = {},
  ["@lsp.typemod.class.defaultLibrary"] = "@type.builtin",
  ["@lsp.typemod.enum.defaultLibrary"] = "@type.builtin",
  ["@lsp.typemod.enumMember.defaultLibrary"] = "@constant.builtin",
  ["@lsp.typemod.function.defaultLibrary"] = "@function.builtin",
  ["@lsp.typemod.keyword.async"] = "@keyword.coroutine",
  ["@lsp.typemod.keyword.injected"] = "@keyword",
  ["@lsp.typemod.macro.defaultLibrary"] = "@function.builtin",
  ["@lsp.typemod.method.defaultLibrary"] = "@function.builtin",
  ["@lsp.typemod.operator.injected"] = "@operator",
  ["@lsp.typemod.string.injected"] = "@string",
  ["@lsp.typemod.struct.defaultLibrary"] = "@type.builtin",
  ["@lsp.typemod.type.defaultLibrary"] = {
    fg = "#87979b"
  },
  ["@lsp.typemod.typeAlias.defaultLibrary"] = {
    fg = "#87979b"
  },
  ["@lsp.typemod.variable.callable"] = "@function",
  ["@lsp.typemod.variable.defaultLibrary"] = "@variable.builtin",
  ["@lsp.typemod.variable.injected"] = "@variable",
  ["@lsp.typemod.variable.static"] = "@constant",
  ["@markup"] = "@none",
  ["@markup.emphasis"] = {
    italic = true
  },
  ["@markup.environment"] = "Macro",
  ["@markup.environment.name"] = "Type",
  ["@markup.heading"] = "Title",
  ["@markup.heading.1.markdown"] = {
    bg = "#262625",
    bold = true,
    fg = "#e7e8e6"
  },
  ["@markup.heading.2.markdown"] = {
    bg = "#221e1e",
    bold = true,
    fg = "#c19a9c"
  },
  ["@markup.heading.3.markdown"] = {
    bg = "#222323",
    bold = true,
    fg = "#c6cdd0"
  },
  ["@markup.heading.4.markdown"] = {
    bg = "#1f2121",
    bold = true,
    fg = "#a5b9be"
  },
  ["@markup.heading.5.markdown"] = {
    bg = "#222323",
    bold = true,
    fg = "#c6cdd0"
  },
  ["@markup.heading.6.markdown"] = {
    bg = "#272727",
    bold = true,
    fg = "#f4f4f2"
  },
  ["@markup.heading.7.markdown"] = {
    bg = "#221e1e",
    bold = true,
    fg = "#c19a9c"
  },
  ["@markup.heading.8.markdown"] = {
    bg = "#251216",
    bold = true,
    fg = "#e32649"
  },
  ["@markup.italic"] = {
    italic = true
  },
  ["@markup.link"] = {
    fg = "#a5b9be"
  },
  ["@markup.link.label"] = "SpecialChar",
  ["@markup.link.label.symbol"] = "Identifier",
  ["@markup.link.url"] = "Underlined",
  ["@markup.list"] = {
    fg = "#c6cdd0"
  },
  ["@markup.list.checked"] = {
    fg = "#a5b9be"
  },
  ["@markup.list.markdown"] = {
    bold = true,
    fg = "#c19a9c"
  },
  ["@markup.list.unchecked"] = {
    fg = "#e7e8e6"
  },
  ["@markup.math"] = "Special",
  ["@markup.raw"] = "String",
  ["@markup.raw.markdown_inline"] = {
    bg = "#34383a",
    fg = "#e7e8e6"
  },
  ["@markup.strikethrough"] = {
    strikethrough = true
  },
  ["@markup.strong"] = {
    bold = true
  },
  ["@markup.underline"] = {
    underline = true
  },
  ["@module"] = "Include",
  ["@module.builtin"] = {
    fg = "#e32649"
  },
  ["@namespace.builtin"] = "@variable.builtin",
  ["@none"] = {},
  ["@number"] = "Number",
  ["@number.float"] = "Float",
  ["@operator"] = {
    fg = "#c6cdd0"
  },
  ["@property"] = {
    fg = "#a5b9be"
  },
  ["@punctuation.bracket"] = {
    fg = "#c6cdd0"
  },
  ["@punctuation.delimiter"] = {
    fg = "#c6cdd0"
  },
  ["@punctuation.special"] = {
    fg = "#c6cdd0"
  },
  ["@punctuation.special.markdown"] = {
    fg = "#c19a9c"
  },
  ["@string"] = "String",
  ["@string.documentation"] = {
    fg = "#c19a9c"
  },
  ["@string.escape"] = {
    fg = "#c6cdd0"
  },
  ["@string.regexp"] = {
    fg = "#c19a9c"
  },
  ["@tag"] = "Label",
  ["@tag.attribute"] = "@property",
  ["@tag.delimiter"] = "Delimiter",
  ["@tag.delimiter.tsx"] = {
    fg = "#a7a7a6"
  },
  ["@tag.javascript"] = {
    fg = "#e32649"
  },
  ["@tag.tsx"] = {
    fg = "#e32649"
  },
  ["@type"] = "Type",
  ["@type.builtin"] = {
    fg = "#87979b"
  },
  ["@type.definition"] = "Typedef",
  ["@type.qualifier"] = "@keyword",
  ["@variable"] = {
    fg = "#e7e8e6"
  },
  ["@variable.builtin"] = {
    fg = "#e32649"
  },
  ["@variable.member"] = {
    fg = "#a5b9be"
  },
  ["@variable.parameter"] = {
    fg = "#c19a9c"
  },
  ["@variable.parameter.builtin"] = {
    fg = "#c9aaab"
  },
  ALEErrorSign = {
    fg = "#e32649"
  },
  ALEWarningSign = {
    fg = "#c19a9c"
  },
  AerialArrayIcon = "LspKindArray",
  AerialBooleanIcon = "LspKindBoolean",
  AerialClassIcon = "LspKindClass",
  AerialColorIcon = "LspKindColor",
  AerialConstantIcon = "LspKindConstant",
  AerialConstructorIcon = "LspKindConstructor",
  AerialEnumIcon = "LspKindEnum",
  AerialEnumMemberIcon = "LspKindEnumMember",
  AerialEventIcon = "LspKindEvent",
  AerialFieldIcon = "LspKindField",
  AerialFileIcon = "LspKindFile",
  AerialFolderIcon = "LspKindFolder",
  AerialFunctionIcon = "LspKindFunction",
  AerialGuide = {
    fg = "#34383a"
  },
  AerialInterfaceIcon = "LspKindInterface",
  AerialKeyIcon = "LspKindKey",
  AerialKeywordIcon = "LspKindKeyword",
  AerialLine = "LspInlayHint",
  AerialMethodIcon = "LspKindMethod",
  AerialModuleIcon = "LspKindModule",
  AerialNamespaceIcon = "LspKindNamespace",
  AerialNormal = {
    bg = "NONE",
    fg = "#e7e8e6"
  },
  AerialNullIcon = "LspKindNull",
  AerialNumberIcon = "LspKindNumber",
  AerialObjectIcon = "LspKindObject",
  AerialOperatorIcon = "LspKindOperator",
  AerialPackageIcon = "LspKindPackage",
  AerialPropertyIcon = "LspKindProperty",
  AerialReferenceIcon = "LspKindReference",
  AerialSnippetIcon = "LspKindSnippet",
  AerialStringIcon = "LspKindString",
  AerialStructIcon = "LspKindStruct",
  AerialTextIcon = "LspKindText",
  AerialTypeParameterIcon = "LspKindTypeParameter",
  AerialUnitIcon = "LspKindUnit",
  AerialValueIcon = "LspKindValue",
  AerialVariableIcon = "LspKindVariable",
  AlphaButtons = {
    fg = "#c6cdd0"
  },
  AlphaFooter = {
    fg = "#a5b9be"
  },
  AlphaHeader = {
    fg = "#e7e8e6"
  },
  AlphaHeaderLabel = {
    fg = "#c19a9c"
  },
  AlphaShortcut = {
    fg = "#c19a9c"
  },
  BlinkCmpDoc = {
    bg = "#101010",
    fg = "#e7e8e6"
  },
  BlinkCmpDocBorder = {
    bg = "#101010",
    fg = "#87979b"
  },
  BlinkCmpGhostText = {
    fg = "#34383a"
  },
  BlinkCmpKindArray = "LspKindArray",
  BlinkCmpKindBoolean = "LspKindBoolean",
  BlinkCmpKindClass = "LspKindClass",
  BlinkCmpKindCodeium = {
    bg = "NONE",
    fg = "#a5b9be"
  },
  BlinkCmpKindColor = "LspKindColor",
  BlinkCmpKindConstant = "LspKindConstant",
  BlinkCmpKindConstructor = "LspKindConstructor",
  BlinkCmpKindCopilot = {
    bg = "NONE",
    fg = "#a5b9be"
  },
  BlinkCmpKindDefault = {
    bg = "NONE",
    fg = "#c6cdd0"
  },
  BlinkCmpKindEnum = "LspKindEnum",
  BlinkCmpKindEnumMember = "LspKindEnumMember",
  BlinkCmpKindEvent = "LspKindEvent",
  BlinkCmpKindField = "LspKindField",
  BlinkCmpKindFile = "LspKindFile",
  BlinkCmpKindFolder = "LspKindFolder",
  BlinkCmpKindFunction = "LspKindFunction",
  BlinkCmpKindInterface = "LspKindInterface",
  BlinkCmpKindKey = "LspKindKey",
  BlinkCmpKindKeyword = "LspKindKeyword",
  BlinkCmpKindMethod = "LspKindMethod",
  BlinkCmpKindModule = "LspKindModule",
  BlinkCmpKindNamespace = "LspKindNamespace",
  BlinkCmpKindNull = "LspKindNull",
  BlinkCmpKindNumber = "LspKindNumber",
  BlinkCmpKindObject = "LspKindObject",
  BlinkCmpKindOperator = "LspKindOperator",
  BlinkCmpKindPackage = "LspKindPackage",
  BlinkCmpKindProperty = "LspKindProperty",
  BlinkCmpKindReference = "LspKindReference",
  BlinkCmpKindSnippet = "LspKindSnippet",
  BlinkCmpKindString = "LspKindString",
  BlinkCmpKindStruct = "LspKindStruct",
  BlinkCmpKindSupermaven = {
    bg = "NONE",
    fg = "#a5b9be"
  },
  BlinkCmpKindTabNine = {
    bg = "NONE",
    fg = "#a5b9be"
  },
  BlinkCmpKindText = "LspKindText",
  BlinkCmpKindTypeParameter = "LspKindTypeParameter",
  BlinkCmpKindUnit = "LspKindUnit",
  BlinkCmpKindValue = "LspKindValue",
  BlinkCmpKindVariable = "LspKindVariable",
  BlinkCmpLabel = {
    bg = "NONE",
    fg = "#e7e8e6"
  },
  BlinkCmpLabelDeprecated = {
    bg = "NONE",
    fg = "#34383a",
    strikethrough = true
  },
  BlinkCmpLabelMatch = {
    bg = "NONE",
    fg = "#a5b9be"
  },
  BlinkCmpMenu = {
    bg = "#101010",
    fg = "#e7e8e6"
  },
  BlinkCmpMenuBorder = {
    bg = "#101010",
    fg = "#87979b"
  },
  BlinkCmpSignatureHelp = {
    bg = "#101010",
    fg = "#e7e8e6"
  },
  BlinkCmpSignatureHelpBorder = {
    bg = "#101010",
    fg = "#87979b"
  },
  Bold = {
    bold = true,
    fg = "#e7e8e6"
  },
  BufferAlternate = {
    bg = "#34383a",
    fg = "#e7e8e6"
  },
  BufferAlternateADDED = {
    bg = "#34383a",
    fg = "#a5b9be"
  },
  BufferAlternateCHANGED = {
    bg = "#34383a",
    fg = "#c19a9c"
  },
  BufferAlternateDELETED = {
    bg = "#34383a",
    fg = "#e32649"
  },
  BufferAlternateERROR = {
    bg = "#34383a",
    fg = "#e32649"
  },
  BufferAlternateHINT = {
    bg = "#34383a",
    fg = "#a5b9be"
  },
  BufferAlternateINFO = {
    bg = "#34383a",
    fg = "#a5b9be"
  },
  BufferAlternateIndex = {
    bg = "#34383a",
    fg = "#a5b9be"
  },
  BufferAlternateMod = {
    bg = "#34383a",
    fg = "#c19a9c"
  },
  BufferAlternateSign = {
    bg = "#34383a",
    fg = "#a5b9be"
  },
  BufferAlternateTarget = {
    bg = "#34383a",
    fg = "#e32649"
  },
  BufferAlternateWARN = {
    bg = "#34383a",
    fg = "#c19a9c"
  },
  BufferCurrent = {
    bg = "#101010",
    fg = "#e7e8e6"
  },
  BufferCurrentADDED = {
    bg = "#101010",
    fg = "#a5b9be"
  },
  BufferCurrentCHANGED = {
    bg = "#101010",
    fg = "#c19a9c"
  },
  BufferCurrentDELETED = {
    bg = "#101010",
    fg = "#e32649"
  },
  BufferCurrentERROR = {
    bg = "#101010",
    fg = "#e32649"
  },
  BufferCurrentHINT = {
    bg = "#101010",
    fg = "#a5b9be"
  },
  BufferCurrentINFO = {
    bg = "#101010",
    fg = "#a5b9be"
  },
  BufferCurrentIndex = {
    bg = "#101010",
    fg = "#a5b9be"
  },
  BufferCurrentMod = {
    bg = "#101010",
    fg = "#c19a9c"
  },
  BufferCurrentSign = {
    bg = "#101010",
    fg = "#101010"
  },
  BufferCurrentTarget = {
    bg = "#101010",
    fg = "#e32649"
  },
  BufferCurrentWARN = {
    bg = "#101010",
    fg = "#c19a9c"
  },
  BufferInactive = {
    bg = "#151515",
    fg = "#87979b"
  },
  BufferInactiveADDED = {
    bg = "#151515",
    fg = "#87979b"
  },
  BufferInactiveCHANGED = {
    bg = "#151515",
    fg = "#9e7e80"
  },
  BufferInactiveDELETED = {
    bg = "#151515",
    fg = "#b9223e"
  },
  BufferInactiveERROR = {
    bg = "#151515",
    fg = "#b9223e"
  },
  BufferInactiveHINT = {
    bg = "#151515",
    fg = "#87979b"
  },
  BufferInactiveINFO = {
    bg = "#151515",
    fg = "#87979b"
  },
  BufferInactiveIndex = {
    bg = "#151515",
    fg = "#a5b9be"
  },
  BufferInactiveMod = {
    bg = "#151515",
    fg = "#9e7e80"
  },
  BufferInactiveSign = {
    bg = "#151515",
    fg = "#101010"
  },
  BufferInactiveTarget = {
    bg = "#151515",
    fg = "#e32649"
  },
  BufferInactiveWARN = {
    bg = "#151515",
    fg = "#9e7e80"
  },
  BufferLineIndicatorSelected = {
    fg = "#c19a9c"
  },
  BufferOffset = {
    bg = "#101010",
    fg = "#a5b9be"
  },
  BufferTabpageFill = {
    bg = "#1a1a1a",
    fg = "#a5b9be"
  },
  BufferTabpages = {
    bg = "#101010",
    fg = "NONE"
  },
  BufferVisible = {
    bg = "#101010",
    fg = "#e7e8e6"
  },
  BufferVisibleADDED = {
    bg = "#101010",
    fg = "#a5b9be"
  },
  BufferVisibleCHANGED = {
    bg = "#101010",
    fg = "#c19a9c"
  },
  BufferVisibleDELETED = {
    bg = "#101010",
    fg = "#e32649"
  },
  BufferVisibleERROR = {
    bg = "#101010",
    fg = "#e32649"
  },
  BufferVisibleHINT = {
    bg = "#101010",
    fg = "#a5b9be"
  },
  BufferVisibleINFO = {
    bg = "#101010",
    fg = "#a5b9be"
  },
  BufferVisibleIndex = {
    bg = "#101010",
    fg = "#a5b9be"
  },
  BufferVisibleMod = {
    bg = "#101010",
    fg = "#c19a9c"
  },
  BufferVisibleSign = {
    bg = "#101010",
    fg = "#a5b9be"
  },
  BufferVisibleTarget = {
    bg = "#101010",
    fg = "#e32649"
  },
  BufferVisibleWARN = {
    bg = "#101010",
    fg = "#c19a9c"
  },
  Character = {
    fg = "#c6cdd0"
  },
  CmpDocumentation = {
    bg = "#101010",
    fg = "#e7e8e6"
  },
  CmpDocumentationBorder = {
    bg = "#101010",
    fg = "#87979b"
  },
  CmpGhostText = {
    fg = "#34383a"
  },
  CmpItemAbbr = {
    bg = "NONE",
    fg = "#e7e8e6"
  },
  CmpItemAbbrDeprecated = {
    bg = "NONE",
    fg = "#34383a",
    strikethrough = true
  },
  CmpItemAbbrMatch = {
    bg = "NONE",
    fg = "#a5b9be"
  },
  CmpItemAbbrMatchFuzzy = {
    bg = "NONE",
    fg = "#a5b9be"
  },
  CmpItemKindArray = "LspKindArray",
  CmpItemKindBoolean = "LspKindBoolean",
  CmpItemKindClass = "LspKindClass",
  CmpItemKindCodeium = {
    bg = "NONE",
    fg = "#a5b9be"
  },
  CmpItemKindColor = "LspKindColor",
  CmpItemKindConstant = "LspKindConstant",
  CmpItemKindConstructor = "LspKindConstructor",
  CmpItemKindCopilot = {
    bg = "NONE",
    fg = "#a5b9be"
  },
  CmpItemKindDefault = {
    bg = "NONE",
    fg = "#c6cdd0"
  },
  CmpItemKindEnum = "LspKindEnum",
  CmpItemKindEnumMember = "LspKindEnumMember",
  CmpItemKindEvent = "LspKindEvent",
  CmpItemKindField = "LspKindField",
  CmpItemKindFile = "LspKindFile",
  CmpItemKindFolder = "LspKindFolder",
  CmpItemKindFunction = "LspKindFunction",
  CmpItemKindInterface = "LspKindInterface",
  CmpItemKindKey = "LspKindKey",
  CmpItemKindKeyword = "LspKindKeyword",
  CmpItemKindMethod = "LspKindMethod",
  CmpItemKindModule = "LspKindModule",
  CmpItemKindNamespace = "LspKindNamespace",
  CmpItemKindNull = "LspKindNull",
  CmpItemKindNumber = "LspKindNumber",
  CmpItemKindObject = "LspKindObject",
  CmpItemKindOperator = "LspKindOperator",
  CmpItemKindPackage = "LspKindPackage",
  CmpItemKindProperty = "LspKindProperty",
  CmpItemKindReference = "LspKindReference",
  CmpItemKindSnippet = "LspKindSnippet",
  CmpItemKindString = "LspKindString",
  CmpItemKindStruct = "LspKindStruct",
  CmpItemKindSupermaven = {
    bg = "NONE",
    fg = "#a5b9be"
  },
  CmpItemKindTabNine = {
    bg = "NONE",
    fg = "#a5b9be"
  },
  CmpItemKindText = "LspKindText",
  CmpItemKindTypeParameter = "LspKindTypeParameter",
  CmpItemKindUnit = "LspKindUnit",
  CmpItemKindValue = "LspKindValue",
  CmpItemKindVariable = "LspKindVariable",
  CmpItemMenu = {
    bg = "NONE",
    fg = "#80898b"
  },
  CodeBlock = {
    bg = "#101010"
  },
  CodeiumSuggestion = {
    fg = "#34383a"
  },
  ColorColumn = {
    bg = "#0d0d0d"
  },
  Comment = {
    fg = "#80898b",
    italic = true
  },
  ComplHint = {
    fg = "#34383a"
  },
  Conceal = {
    fg = "#a5b9be"
  },
  Constant = {
    fg = "#c19a9c"
  },
  CopilotAnnotation = {
    fg = "#34383a"
  },
  CopilotSuggestion = {
    fg = "#34383a"
  },
  CurSearch = "IncSearch",
  Cursor = {
    bg = "#e7e8e6",
    fg = "#101010"
  },
  CursorColumn = {
    bg = "#1c1d1d"
  },
  CursorIM = {
    bg = "#e7e8e6",
    fg = "#101010"
  },
  CursorLine = {
    bg = "#1c1d1d"
  },
  CursorLineNr = {
    bold = true,
    fg = "#c19a9c"
  },
  DapStoppedLine = {
    bg = "#221e1e"
  },
  DashboardDesc = {
    fg = "#c6cdd0"
  },
  DashboardFiles = {
    fg = "#e7e8e6"
  },
  DashboardFooter = {
    fg = "#a5b9be"
  },
  DashboardHeader = {
    fg = "#e7e8e6"
  },
  DashboardIcon = {
    fg = "#c6cdd0"
  },
  DashboardKey = {
    fg = "#c19a9c"
  },
  DashboardMruIcon = {
    fg = "#f4f4f2"
  },
  DashboardMruTitle = {
    fg = "#c6cdd0"
  },
  DashboardProjectIcon = {
    fg = "#c19a9c"
  },
  DashboardProjectTitle = {
    fg = "#c6cdd0"
  },
  DashboardProjectTitleIcon = {
    fg = "#c19a9c"
  },
  DashboardShortCut = {
    fg = "#c6cdd0"
  },
  DashboardShortCutIcon = {
    fg = "#c6cdd0"
  },
  Debug = {
    fg = "#c19a9c"
  },
  DefinitionCount = {
    fg = "#f4f4f2"
  },
  DefinitionIcon = {
    fg = "#e7e8e6"
  },
  Delimiter = "Special",
  DiagnosticError = {
    fg = "#e32649"
  },
  DiagnosticHint = {
    fg = "#a5b9be"
  },
  DiagnosticInfo = {
    fg = "#a5b9be"
  },
  DiagnosticInformation = "DiagnosticInfo",
  DiagnosticUnderlineError = {
    sp = "#e32649",
    undercurl = true
  },
  DiagnosticUnderlineHint = {
    sp = "#a5b9be",
    undercurl = true
  },
  DiagnosticUnderlineInfo = {
    sp = "#a5b9be",
    undercurl = true
  },
  DiagnosticUnderlineWarn = {
    sp = "#c19a9c",
    undercurl = true
  },
  DiagnosticUnnecessary = {
    fg = "#34383a"
  },
  DiagnosticVirtualTextError = {
    bg = "#251216",
    fg = "#e32649"
  },
  DiagnosticVirtualTextHint = {
    bg = "#1f2121",
    fg = "#a5b9be"
  },
  DiagnosticVirtualTextInfo = {
    bg = "#1f2121",
    fg = "#a5b9be"
  },
  DiagnosticVirtualTextWarn = {
    bg = "#221e1e",
    fg = "#c19a9c"
  },
  DiagnosticWarn = {
    fg = "#c19a9c"
  },
  DiagnosticWarning = "DiagnosticWarn",
  DiffAdd = {
    bg = "#2c2e2f"
  },
  DiffChange = {
    bg = "#151616"
  },
  DiffDelete = {
    bg = "#45161e"
  },
  DiffText = {
    bg = "#34383a"
  },
  Directory = {
    fg = "#e7e8e6"
  },
  EndOfBuffer = {
    fg = "#101010"
  },
  Error = {
    fg = "#e32649"
  },
  ErrorMsg = {
    fg = "#e32649"
  },
  FlashBackdrop = {
    fg = "#80898b"
  },
  FlashLabel = {
    bg = "#9b243e",
    bold = true,
    fg = "#e7e8e6"
  },
  FloatBorder = {
    bg = "#101010",
    fg = "#87979b"
  },
  FloatTitle = {
    bg = "#101010",
    fg = "#87979b"
  },
  FoldColumn = {
    bg = "#101010",
    fg = "#80898b"
  },
  Folded = {
    bg = "#34383a",
    fg = "#e7e8e6"
  },
  Foo = {
    bg = "#9b243e",
    fg = "#e7e8e6"
  },
  Function = {
    fg = "#e7e8e6"
  },
  FzfLuaBorder = {
    bg = "#101010",
    fg = "#87979b"
  },
  FzfLuaCursor = "IncSearch",
  FzfLuaDirPart = {
    fg = "#c6cdd0"
  },
  FzfLuaFilePart = "FzfLuaFzfNormal",
  FzfLuaFzfCursorLine = "Visual",
  FzfLuaFzfNormal = {
    fg = "#e7e8e6"
  },
  FzfLuaFzfPointer = {
    fg = "#9b243e"
  },
  FzfLuaFzfSeparator = {
    bg = "#101010",
    fg = "#c19a9c"
  },
  FzfLuaHeaderBind = "@punctuation.special",
  FzfLuaHeaderText = "Title",
  FzfLuaNormal = {
    bg = "#101010",
    fg = "#e7e8e6"
  },
  FzfLuaPath = "Directory",
  FzfLuaPreviewTitle = {
    bg = "#101010",
    fg = "#87979b"
  },
  FzfLuaTitle = {
    bg = "#101010",
    fg = "#c19a9c"
  },
  GitGutterAdd = {
    fg = "#a5b9be"
  },
  GitGutterAddLineNr = {
    fg = "#a5b9be"
  },
  GitGutterChange = {
    fg = "#c19a9c"
  },
  GitGutterChangeLineNr = {
    fg = "#c19a9c"
  },
  GitGutterDelete = {
    fg = "#e32649"
  },
  GitGutterDeleteLineNr = {
    fg = "#e32649"
  },
  GitSignsAdd = {
    fg = "#a5b9be"
  },
  GitSignsChange = {
    fg = "#c19a9c"
  },
  GitSignsDelete = {
    fg = "#e32649"
  },
  GlyphPalette1 = {
    fg = "#e32649"
  },
  GlyphPalette2 = {
    fg = "#c6cdd0"
  },
  GlyphPalette3 = {
    fg = "#c19a9c"
  },
  GlyphPalette4 = {
    fg = "#e7e8e6"
  },
  GlyphPalette6 = {
    fg = "#a5b9be"
  },
  GlyphPalette7 = {
    fg = "#e7e8e6"
  },
  GlyphPalette9 = {
    fg = "#e32649"
  },
  GrugFarHelpHeader = {
    fg = "#80898b"
  },
  GrugFarHelpHeaderKey = {
    fg = "#c6cdd0"
  },
  GrugFarInputLabel = {
    fg = "#a5b9be"
  },
  GrugFarInputPlaceholder = {
    fg = "#80898b"
  },
  GrugFarResultsChangeIndicator = {
    fg = "#c19a9c"
  },
  GrugFarResultsHeader = {
    fg = "#c19a9c"
  },
  GrugFarResultsLineColumn = {
    fg = "#80898b"
  },
  GrugFarResultsLineNo = {
    fg = "#80898b"
  },
  GrugFarResultsMatch = {
    bg = "#e32649",
    fg = "#0d0d0d"
  },
  GrugFarResultsStats = {
    fg = "#e7e8e6"
  },
  Headline = "Headline1",
  Headline1 = {
    bg = "#1b1b1b"
  },
  Headline2 = {
    bg = "#191717"
  },
  Headline3 = {
    bg = "#19191a"
  },
  Headline4 = {
    bg = "#171819"
  },
  Headline5 = {
    bg = "#19191a"
  },
  Headline6 = {
    bg = "#1b1b1b"
  },
  Headline7 = {
    bg = "#191717"
  },
  Headline8 = {
    bg = "#1b1113"
  },
  HopNextKey = {
    bold = true,
    fg = "#9b243e"
  },
  HopNextKey1 = {
    bold = true,
    fg = "#a5b9be"
  },
  HopNextKey2 = {
    fg = "#697578"
  },
  HopUnmatched = {
    fg = "#80898b"
  },
  IblIndent = {
    fg = "#34383a",
    nocombine = true
  },
  IblScope = {
    fg = "#a5b9be",
    nocombine = true
  },
  Identifier = {
    fg = "#c6cdd0"
  },
  IlluminatedWordRead = {
    bg = "#34383a"
  },
  IlluminatedWordText = {
    bg = "#34383a"
  },
  IlluminatedWordWrite = {
    bg = "#34383a"
  },
  IncSearch = {
    bg = "#c19a9c",
    fg = "#0d0d0d"
  },
  IndentBlanklineChar = {
    fg = "#34383a",
    nocombine = true
  },
  IndentBlanklineContextChar = {
    fg = "#a5b9be",
    nocombine = true
  },
  IndentLine = {
    fg = "#34383a",
    nocombine = true
  },
  IndentLineCurrent = {
    fg = "#a5b9be",
    nocombine = true
  },
  Italic = {
    fg = "#e7e8e6",
    italic = true
  },
  Keyword = {
    bold = true,
    fg = "#c6cdd0"
  },
  LazyProgressDone = {
    bold = true,
    fg = "#9b243e"
  },
  LazyProgressTodo = {
    bold = true,
    fg = "#34383a"
  },
  LeapBackdrop = {
    fg = "#80898b"
  },
  LeapLabel = {
    bold = true,
    fg = "#9b243e"
  },
  LeapMatch = {
    bg = "#9b243e",
    bold = true,
    fg = "#e7e8e6"
  },
  LineNr = {
    fg = "#34383a"
  },
  LineNrAbove = {
    fg = "#34383a"
  },
  LineNrBelow = {
    fg = "#34383a"
  },
  LspCodeLens = {
    fg = "#80898b"
  },
  LspFloatWinBorder = {
    fg = "#87979b"
  },
  LspFloatWinNormal = {
    bg = "#101010"
  },
  LspInfoBorder = {
    bg = "#101010",
    fg = "#87979b"
  },
  LspInlayHint = {
    bg = "#141414",
    fg = "#80898b"
  },
  LspKindArray = "@punctuation.bracket",
  LspKindBoolean = "@boolean",
  LspKindClass = "@type",
  LspKindColor = "Special",
  LspKindConstant = "@constant",
  LspKindConstructor = "@constructor",
  LspKindEnum = "@lsp.type.enum",
  LspKindEnumMember = "@lsp.type.enumMember",
  LspKindEvent = "Special",
  LspKindField = "@variable.member",
  LspKindFile = "Normal",
  LspKindFolder = "Directory",
  LspKindFunction = "@function",
  LspKindInterface = "@lsp.type.interface",
  LspKindKey = "@variable.member",
  LspKindKeyword = "@lsp.type.keyword",
  LspKindMethod = "@function.method",
  LspKindModule = "@module",
  LspKindNamespace = "@module",
  LspKindNull = "@constant.builtin",
  LspKindNumber = "@number",
  LspKindObject = "@constant",
  LspKindOperator = "@operator",
  LspKindPackage = "@module",
  LspKindProperty = "@property",
  LspKindReference = "@markup.link",
  LspKindSnippet = "Conceal",
  LspKindString = "@string",
  LspKindStruct = "@lsp.type.struct",
  LspKindText = "@markup",
  LspKindTypeParameter = "@lsp.type.typeParameter",
  LspKindUnit = "@lsp.type.struct",
  LspKindValue = "@string",
  LspKindVariable = "@variable",
  LspReferenceRead = {
    bg = "#34383a"
  },
  LspReferenceText = {
    bg = "#34383a"
  },
  LspReferenceWrite = {
    bg = "#34383a"
  },
  LspSagaBorderTitle = {
    fg = "#c6cdd0"
  },
  LspSagaCodeActionBorder = {
    fg = "#e7e8e6"
  },
  LspSagaCodeActionContent = {
    fg = "#f4f4f2"
  },
  LspSagaCodeActionTitle = {
    fg = "#a5b9be"
  },
  LspSagaDefPreviewBorder = {
    fg = "#c6cdd0"
  },
  LspSagaFinderSelection = {
    fg = "#1e2021"
  },
  LspSagaHoverBorder = {
    fg = "#e7e8e6"
  },
  LspSagaRenameBorder = {
    fg = "#c6cdd0"
  },
  LspSagaSignatureHelpBorder = {
    fg = "#e32649"
  },
  LspSignatureActiveParameter = {
    bg = "#161617",
    bold = true
  },
  MatchParen = {
    bold = true,
    fg = "#c19a9c"
  },
  MiniAnimateCursor = {
    nocombine = true,
    reverse = true
  },
  MiniAnimateNormalFloat = "NormalFloat",
  MiniClueBorder = "FloatBorder",
  MiniClueDescGroup = "DiagnosticFloatingWarn",
  MiniClueDescSingle = "NormalFloat",
  MiniClueNextKey = "DiagnosticFloatingHint",
  MiniClueNextKeyWithPostkeys = "DiagnosticFloatingError",
  MiniClueSeparator = "DiagnosticFloatingInfo",
  MiniClueTitle = "FloatTitle",
  MiniCompletionActiveParameter = {
    underline = true
  },
  MiniCursorword = {
    bg = "#34383a"
  },
  MiniCursorwordCurrent = {
    bg = "#34383a"
  },
  MiniDepsChangeAdded = "diffAdded",
  MiniDepsChangeRemoved = "diffRemoved",
  MiniDepsHint = "DiagnosticHint",
  MiniDepsInfo = "DiagnosticInfo",
  MiniDepsMsgBreaking = "DiagnosticWarn",
  MiniDepsPlaceholder = "Comment",
  MiniDepsTitle = "Title",
  MiniDepsTitleError = {
    bg = "#e32649",
    fg = "#0d0d0d"
  },
  MiniDepsTitleSame = "Comment",
  MiniDepsTitleUpdate = {
    bg = "#a5b9be",
    fg = "#0d0d0d"
  },
  MiniDiffOverAdd = "DiffAdd",
  MiniDiffOverChange = "DiffText",
  MiniDiffOverContext = "DiffChange",
  MiniDiffOverDelete = "DiffDelete",
  MiniDiffSignAdd = {
    fg = "#a5b9be"
  },
  MiniDiffSignChange = {
    fg = "#c19a9c"
  },
  MiniDiffSignDelete = {
    fg = "#e32649"
  },
  MiniFilesBorder = "FloatBorder",
  MiniFilesBorderModified = "DiagnosticFloatingWarn",
  MiniFilesCursorLine = "CursorLine",
  MiniFilesDirectory = "Directory",
  MiniFilesFile = {
    fg = "#e7e8e6"
  },
  MiniFilesNormal = "NormalFloat",
  MiniFilesTitle = "FloatTitle",
  MiniFilesTitleFocused = {
    bg = "#101010",
    bold = true,
    fg = "#87979b"
  },
  MiniHipatternsFixme = {
    bg = "#e32649",
    bold = true,
    fg = "#0d0d0d"
  },
  MiniHipatternsHack = {
    bg = "#c19a9c",
    bold = true,
    fg = "#0d0d0d"
  },
  MiniHipatternsNote = {
    bg = "#a5b9be",
    bold = true,
    fg = "#0d0d0d"
  },
  MiniHipatternsTodo = {
    bg = "#a5b9be",
    bold = true,
    fg = "#0d0d0d"
  },
  MiniIconsAzure = {
    fg = "#a5b9be"
  },
  MiniIconsBlue = {
    fg = "#e7e8e6"
  },
  MiniIconsCyan = {
    fg = "#a5b9be"
  },
  MiniIconsGreen = {
    fg = "#c6cdd0"
  },
  MiniIconsGrey = {
    fg = "#e7e8e6"
  },
  MiniIconsOrange = {
    fg = "#c19a9c"
  },
  MiniIconsPurple = {
    fg = "#f4f4f2"
  },
  MiniIconsRed = {
    fg = "#e32649"
  },
  MiniIconsYellow = {
    fg = "#c19a9c"
  },
  MiniIndentscopePrefix = {
    nocombine = true
  },
  MiniIndentscopeSymbol = {
    fg = "#a5b9be",
    nocombine = true
  },
  MiniJump = {
    bg = "#9b243e",
    fg = "#ffffff"
  },
  MiniJump2dDim = "Comment",
  MiniJump2dSpot = {
    bold = true,
    fg = "#9b243e",
    nocombine = true
  },
  MiniJump2dSpotAhead = {
    bg = "#101010",
    fg = "#a5b9be",
    nocombine = true
  },
  MiniJump2dSpotUnique = {
    bold = true,
    fg = "#c19a9c",
    nocombine = true
  },
  MiniMapNormal = "NormalFloat",
  MiniMapSymbolCount = "Special",
  MiniMapSymbolLine = "Title",
  MiniMapSymbolView = "Delimiter",
  MiniNotifyBorder = "FloatBorder",
  MiniNotifyNormal = "NormalFloat",
  MiniNotifyTitle = "FloatTitle",
  MiniOperatorsExchangeFrom = "IncSearch",
  MiniPickBorder = "FloatBorder",
  MiniPickBorderBusy = "DiagnosticFloatingWarn",
  MiniPickBorderText = {
    bg = "#101010",
    fg = "#a5b9be"
  },
  MiniPickHeader = "DiagnosticFloatingHint",
  MiniPickIconDirectory = "Directory",
  MiniPickIconFile = "MiniPickNormal",
  MiniPickMatchCurrent = "CursorLine",
  MiniPickMatchMarked = "Visual",
  MiniPickMatchRanges = "DiagnosticFloatingHint",
  MiniPickNormal = "NormalFloat",
  MiniPickPreviewLine = "CursorLine",
  MiniPickPreviewRegion = "IncSearch",
  MiniPickPrompt = {
    bg = "#101010",
    fg = "#a5b9be"
  },
  MiniStarterCurrent = {
    nocombine = true
  },
  MiniStarterFooter = {
    fg = "#c19a9c",
    italic = true
  },
  MiniStarterHeader = {
    fg = "#e7e8e6"
  },
  MiniStarterInactive = {
    fg = "#80898b",
    italic = true
  },
  MiniStarterItem = {
    bg = "#101010",
    fg = "#e7e8e6"
  },
  MiniStarterItemBullet = {
    fg = "#87979b"
  },
  MiniStarterItemPrefix = {
    fg = "#c19a9c"
  },
  MiniStarterQuery = {
    fg = "#a5b9be"
  },
  MiniStarterSection = {
    fg = "#a5b9be"
  },
  MiniStatuslineDevinfo = {
    bg = "#34383a",
    fg = "#c6cdd0"
  },
  MiniStatuslineFileinfo = {
    bg = "#34383a",
    fg = "#c6cdd0"
  },
  MiniStatuslineFilename = {
    bg = "#1c1d1d",
    fg = "#c6cdd0"
  },
  MiniStatuslineInactive = {
    bg = "#101010",
    fg = "#e7e8e6"
  },
  MiniStatuslineModeCommand = {
    bg = "#c19a9c",
    bold = true,
    fg = "#0d0d0d"
  },
  MiniStatuslineModeInsert = {
    bg = "#c6cdd0",
    bold = true,
    fg = "#0d0d0d"
  },
  MiniStatuslineModeNormal = {
    bg = "#e7e8e6",
    bold = true,
    fg = "#0d0d0d"
  },
  MiniStatuslineModeOther = {
    bg = "#a5b9be",
    bold = true,
    fg = "#0d0d0d"
  },
  MiniStatuslineModeReplace = {
    bg = "#e32649",
    bold = true,
    fg = "#0d0d0d"
  },
  MiniStatuslineModeVisual = {
    bg = "#c6cdd0",
    bold = true,
    fg = "#0d0d0d"
  },
  MiniSurround = {
    bg = "#c19a9c",
    fg = "#0d0d0d"
  },
  MiniTablineCurrent = {
    bg = "#34383a",
    fg = "#e7e8e6"
  },
  MiniTablineFill = {
    bg = "#0d0d0d"
  },
  MiniTablineHidden = {
    bg = "#101010",
    fg = "#a5b9be"
  },
  MiniTablineModifiedCurrent = {
    bg = "#34383a",
    fg = "#c19a9c"
  },
  MiniTablineModifiedHidden = {
    bg = "#101010",
    fg = "#8c7172"
  },
  MiniTablineModifiedVisible = {
    bg = "#101010",
    fg = "#c19a9c"
  },
  MiniTablineTabpagesection = {
    bg = "#34383a",
    fg = "NONE"
  },
  MiniTablineVisible = {
    bg = "#101010",
    fg = "#e7e8e6"
  },
  MiniTestEmphasis = {
    bold = true
  },
  MiniTestFail = {
    bold = true,
    fg = "#e32649"
  },
  MiniTestPass = {
    bold = true,
    fg = "#c6cdd0"
  },
  MiniTrailspace = {
    bg = "#e32649"
  },
  ModeMsg = {
    bold = true,
    fg = "#c6cdd0"
  },
  MoreMsg = {
    fg = "#e7e8e6"
  },
  MsgArea = {
    fg = "#c6cdd0"
  },
  NavicIconsArray = "LspKindArray",
  NavicIconsBoolean = "LspKindBoolean",
  NavicIconsClass = "LspKindClass",
  NavicIconsColor = "LspKindColor",
  NavicIconsConstant = "LspKindConstant",
  NavicIconsConstructor = "LspKindConstructor",
  NavicIconsEnum = "LspKindEnum",
  NavicIconsEnumMember = "LspKindEnumMember",
  NavicIconsEvent = "LspKindEvent",
  NavicIconsField = "LspKindField",
  NavicIconsFile = "LspKindFile",
  NavicIconsFolder = "LspKindFolder",
  NavicIconsFunction = "LspKindFunction",
  NavicIconsInterface = "LspKindInterface",
  NavicIconsKey = "LspKindKey",
  NavicIconsKeyword = "LspKindKeyword",
  NavicIconsMethod = "LspKindMethod",
  NavicIconsModule = "LspKindModule",
  NavicIconsNamespace = "LspKindNamespace",
  NavicIconsNull = "LspKindNull",
  NavicIconsNumber = "LspKindNumber",
  NavicIconsObject = "LspKindObject",
  NavicIconsOperator = "LspKindOperator",
  NavicIconsPackage = "LspKindPackage",
  NavicIconsProperty = "LspKindProperty",
  NavicIconsReference = "LspKindReference",
  NavicIconsSnippet = "LspKindSnippet",
  NavicIconsString = "LspKindString",
  NavicIconsStruct = "LspKindStruct",
  NavicIconsText = "LspKindText",
  NavicIconsTypeParameter = "LspKindTypeParameter",
  NavicIconsUnit = "LspKindUnit",
  NavicIconsValue = "LspKindValue",
  NavicIconsVariable = "LspKindVariable",
  NavicSeparator = {
    bg = "NONE",
    fg = "#e7e8e6"
  },
  NavicText = {
    bg = "NONE",
    fg = "#e7e8e6"
  },
  NeoTreeDimText = {
    fg = "#34383a"
  },
  NeoTreeFileName = {
    fg = "#c6cdd0"
  },
  NeoTreeGitModified = {
    fg = "#c19a9c"
  },
  NeoTreeGitStaged = {
    fg = "#a5b9be"
  },
  NeoTreeGitUntracked = {
    fg = "#c6cdd0"
  },
  NeoTreeNormal = {
    bg = "#101010",
    fg = "#c6cdd0"
  },
  NeoTreeNormalNC = {
    bg = "#101010",
    fg = "#c6cdd0"
  },
  NeoTreeTabActive = {
    bg = "#101010",
    bold = true,
    fg = "#e7e8e6"
  },
  NeoTreeTabInactive = {
    bg = "#0d0d0d",
    fg = "#80898b"
  },
  NeoTreeTabSeparatorActive = {
    bg = "#101010",
    fg = "#e7e8e6"
  },
  NeoTreeTabSeparatorInactive = {
    bg = "#0d0d0d",
    fg = "#101010"
  },
  NeogitBranch = {
    fg = "#c6cdd0"
  },
  NeogitDiffAddHighlight = {
    bg = "#2c2e2f",
    fg = "#a5b9be"
  },
  NeogitDiffContextHighlight = {
    bg = "#222425",
    fg = "#c6cdd0"
  },
  NeogitDiffDeleteHighlight = {
    bg = "#45161e",
    fg = "#e32649"
  },
  NeogitHunkHeader = {
    bg = "#1c1d1d",
    fg = "#e7e8e6"
  },
  NeogitHunkHeaderHighlight = {
    bg = "#34383a",
    fg = "#e7e8e6"
  },
  NeogitRemote = {
    fg = "#f4f4f2"
  },
  NeotestAdapterName = {
    bold = true,
    fg = "#f4f4f2"
  },
  NeotestBorder = {
    fg = "#e7e8e6"
  },
  NeotestDir = {
    fg = "#e7e8e6"
  },
  NeotestExpandMarker = {
    fg = "#c6cdd0"
  },
  NeotestFailed = {
    fg = "#e32649"
  },
  NeotestFile = {
    fg = "#a5b9be"
  },
  NeotestFocused = {
    fg = "#c19a9c"
  },
  NeotestIndent = {
    fg = "#c6cdd0"
  },
  NeotestMarked = {
    fg = "#e7e8e6"
  },
  NeotestNamespace = {
    fg = "#80898b"
  },
  NeotestPassed = {
    fg = "#c6cdd0"
  },
  NeotestRunning = {
    fg = "#c19a9c"
  },
  NeotestSkipped = {
    fg = "#e7e8e6"
  },
  NeotestTarget = {
    fg = "#e7e8e6"
  },
  NeotestTest = {
    fg = "#c6cdd0"
  },
  NeotestWinSelect = {
    fg = "#e7e8e6"
  },
  NoiceCmdlineIconInput = {
    fg = "#c19a9c"
  },
  NoiceCmdlineIconLua = {
    fg = "#a5b9be"
  },
  NoiceCmdlinePopupBorderInput = {
    fg = "#c19a9c"
  },
  NoiceCmdlinePopupBorderLua = {
    fg = "#a5b9be"
  },
  NoiceCmdlinePopupTitleInput = {
    fg = "#c19a9c"
  },
  NoiceCmdlinePopupTitleLua = {
    fg = "#a5b9be"
  },
  NoiceCompletionItemKindArray = "LspKindArray",
  NoiceCompletionItemKindBoolean = "LspKindBoolean",
  NoiceCompletionItemKindClass = "LspKindClass",
  NoiceCompletionItemKindColor = "LspKindColor",
  NoiceCompletionItemKindConstant = "LspKindConstant",
  NoiceCompletionItemKindConstructor = "LspKindConstructor",
  NoiceCompletionItemKindDefault = {
    bg = "NONE",
    fg = "#c6cdd0"
  },
  NoiceCompletionItemKindEnum = "LspKindEnum",
  NoiceCompletionItemKindEnumMember = "LspKindEnumMember",
  NoiceCompletionItemKindEvent = "LspKindEvent",
  NoiceCompletionItemKindField = "LspKindField",
  NoiceCompletionItemKindFile = "LspKindFile",
  NoiceCompletionItemKindFolder = "LspKindFolder",
  NoiceCompletionItemKindFunction = "LspKindFunction",
  NoiceCompletionItemKindInterface = "LspKindInterface",
  NoiceCompletionItemKindKey = "LspKindKey",
  NoiceCompletionItemKindKeyword = "LspKindKeyword",
  NoiceCompletionItemKindMethod = "LspKindMethod",
  NoiceCompletionItemKindModule = "LspKindModule",
  NoiceCompletionItemKindNamespace = "LspKindNamespace",
  NoiceCompletionItemKindNull = "LspKindNull",
  NoiceCompletionItemKindNumber = "LspKindNumber",
  NoiceCompletionItemKindObject = "LspKindObject",
  NoiceCompletionItemKindOperator = "LspKindOperator",
  NoiceCompletionItemKindPackage = "LspKindPackage",
  NoiceCompletionItemKindProperty = "LspKindProperty",
  NoiceCompletionItemKindReference = "LspKindReference",
  NoiceCompletionItemKindSnippet = "LspKindSnippet",
  NoiceCompletionItemKindString = "LspKindString",
  NoiceCompletionItemKindStruct = "LspKindStruct",
  NoiceCompletionItemKindText = "LspKindText",
  NoiceCompletionItemKindTypeParameter = "LspKindTypeParameter",
  NoiceCompletionItemKindUnit = "LspKindUnit",
  NoiceCompletionItemKindValue = "LspKindValue",
  NoiceCompletionItemKindVariable = "LspKindVariable",
  NonText = {
    fg = "#80898b"
  },
  Normal = {
    bg = "#101010",
    fg = "#e7e8e6"
  },
  NormalFloat = {
    bg = "#101010",
    fg = "#e7e8e6"
  },
  NormalNC = {
    bg = "#101010",
    fg = "#e7e8e6"
  },
  NormalSB = {
    bg = "#101010",
    fg = "#c6cdd0"
  },
  NotifyBackground = {
    bg = "#101010",
    fg = "#e7e8e6"
  },
  NotifyDEBUGBody = {
    bg = "#101010",
    fg = "#e7e8e6"
  },
  NotifyDEBUGBorder = {
    bg = "#101010",
    fg = "#323435"
  },
  NotifyDEBUGIcon = {
    fg = "#80898b"
  },
  NotifyDEBUGTitle = {
    fg = "#80898b"
  },
  NotifyERRORBody = {
    bg = "#101010",
    fg = "#e7e8e6"
  },
  NotifyERRORBorder = {
    bg = "#101010",
    fg = "#4f1721"
  },
  NotifyERRORIcon = {
    fg = "#e32649"
  },
  NotifyERRORTitle = {
    fg = "#e32649"
  },
  NotifyINFOBody = {
    bg = "#101010",
    fg = "#e7e8e6"
  },
  NotifyINFOBorder = {
    bg = "#101010",
    fg = "#3d4344"
  },
  NotifyINFOIcon = {
    fg = "#a5b9be"
  },
  NotifyINFOTitle = {
    fg = "#a5b9be"
  },
  NotifyTRACEBody = {
    bg = "#101010",
    fg = "#e7e8e6"
  },
  NotifyTRACEBorder = {
    bg = "#101010",
    fg = "#545454"
  },
  NotifyTRACEIcon = {
    fg = "#f4f4f2"
  },
  NotifyTRACETitle = {
    fg = "#f4f4f2"
  },
  NotifyWARNBody = {
    bg = "#101010",
    fg = "#e7e8e6"
  },
  NotifyWARNBorder = {
    bg = "#101010",
    fg = "#45393a"
  },
  NotifyWARNIcon = {
    fg = "#c19a9c"
  },
  NotifyWARNTitle = {
    fg = "#c19a9c"
  },
  NvimTreeFolderIcon = {
    bg = "NONE",
    fg = "#e7e8e6"
  },
  NvimTreeGitDeleted = {
    fg = "#e32649"
  },
  NvimTreeGitDirty = {
    fg = "#c19a9c"
  },
  NvimTreeGitNew = {
    fg = "#a5b9be"
  },
  NvimTreeImageFile = {
    fg = "#c6cdd0"
  },
  NvimTreeIndentMarker = {
    fg = "#34383a"
  },
  NvimTreeNormal = {
    bg = "#101010",
    fg = "#c6cdd0"
  },
  NvimTreeNormalNC = {
    bg = "#101010",
    fg = "#c6cdd0"
  },
  NvimTreeOpenedFile = {
    bg = "#1c1d1d"
  },
  NvimTreeRootFolder = {
    bold = true,
    fg = "#e7e8e6"
  },
  NvimTreeSpecialFile = {
    fg = "#f4f4f2",
    underline = true
  },
  NvimTreeSymlink = {
    fg = "#e7e8e6"
  },
  NvimTreeWinSeparator = {
    bg = "#101010",
    fg = "#101010"
  },
  OctoDetailsLabel = {
    bold = true,
    fg = "#a5b9be"
  },
  OctoDetailsValue = "@variable.member",
  OctoDirty = {
    bold = true,
    fg = "#c19a9c"
  },
  OctoIssueTitle = {
    bold = true,
    fg = "#f4f4f2"
  },
  OctoStateChangesRequested = "DiagnosticVirtualTextWarn",
  OctoStateClosed = "DiagnosticVirtualTextError",
  OctoStateMerged = {
    bg = "#222323",
    fg = "#c6cdd0"
  },
  OctoStateOpen = "DiagnosticVirtualTextHint",
  OctoStatePending = "DiagnosticVirtualTextWarn",
  OctoStatusColumn = {
    fg = "#a5b9be"
  },
  Operator = {
    fg = "#c6cdd0"
  },
  Pmenu = {
    bg = "#101010",
    fg = "#e7e8e6"
  },
  PmenuMatch = {
    bg = "#101010",
    fg = "#a5b9be"
  },
  PmenuMatchSel = {
    bg = "#2d3032",
    fg = "#a5b9be"
  },
  PmenuSbar = {
    bg = "#1b1b1b"
  },
  PmenuSel = {
    bg = "#2d3032"
  },
  PmenuThumb = {
    bg = "#34383a"
  },
  PreProc = {
    fg = "#c6cdd0"
  },
  Question = {
    fg = "#e7e8e6"
  },
  QuickFixLine = {
    bg = "#1e2021",
    bold = true
  },
  RainbowDelimiterBlue = {
    fg = "#e7e8e6"
  },
  RainbowDelimiterCyan = {
    fg = "#c6cdd0"
  },
  RainbowDelimiterGreen = {
    fg = "#c6cdd0"
  },
  RainbowDelimiterOrange = {
    fg = "#c19a9c"
  },
  RainbowDelimiterRed = {
    fg = "#e32649"
  },
  RainbowDelimiterViolet = {
    fg = "#f4f4f2"
  },
  RainbowDelimiterYellow = {
    fg = "#c19a9c"
  },
  ReferencesCount = {
    fg = "#f4f4f2"
  },
  ReferencesIcon = {
    fg = "#e7e8e6"
  },
  RenderMarkdownBullet = {
    fg = "#c19a9c"
  },
  RenderMarkdownCode = {
    bg = "#101010"
  },
  RenderMarkdownCodeInline = "@markup.raw.markdown_inline",
  RenderMarkdownDash = {
    fg = "#c19a9c"
  },
  RenderMarkdownH1Bg = {
    bg = "#262625"
  },
  RenderMarkdownH1Fg = {
    bold = true,
    fg = "#e7e8e6"
  },
  RenderMarkdownH2Bg = {
    bg = "#221e1e"
  },
  RenderMarkdownH2Fg = {
    bold = true,
    fg = "#c19a9c"
  },
  RenderMarkdownH3Bg = {
    bg = "#222323"
  },
  RenderMarkdownH3Fg = {
    bold = true,
    fg = "#c6cdd0"
  },
  RenderMarkdownH4Bg = {
    bg = "#1f2121"
  },
  RenderMarkdownH4Fg = {
    bold = true,
    fg = "#a5b9be"
  },
  RenderMarkdownH5Bg = {
    bg = "#222323"
  },
  RenderMarkdownH5Fg = {
    bold = true,
    fg = "#c6cdd0"
  },
  RenderMarkdownH6Bg = {
    bg = "#272727"
  },
  RenderMarkdownH6Fg = {
    bold = true,
    fg = "#f4f4f2"
  },
  RenderMarkdownH7Bg = {
    bg = "#221e1e"
  },
  RenderMarkdownH7Fg = {
    bold = true,
    fg = "#c19a9c"
  },
  RenderMarkdownH8Bg = {
    bg = "#251216"
  },
  RenderMarkdownH8Fg = {
    bold = true,
    fg = "#e32649"
  },
  RenderMarkdownTableHead = {
    fg = "#e32649"
  },
  RenderMarkdownTableRow = {
    fg = "#c19a9c"
  },
  ScrollbarError = {
    bg = "NONE",
    fg = "#e32649"
  },
  ScrollbarErrorHandle = {
    bg = "#1c1d1d",
    fg = "#e32649"
  },
  ScrollbarHandle = {
    bg = "#1c1d1d",
    fg = "NONE"
  },
  ScrollbarHint = {
    bg = "NONE",
    fg = "#a5b9be"
  },
  ScrollbarHintHandle = {
    bg = "#1c1d1d",
    fg = "#a5b9be"
  },
  ScrollbarInfo = {
    bg = "NONE",
    fg = "#a5b9be"
  },
  ScrollbarInfoHandle = {
    bg = "#1c1d1d",
    fg = "#a5b9be"
  },
  ScrollbarMisc = {
    bg = "NONE",
    fg = "#f4f4f2"
  },
  ScrollbarMiscHandle = {
    bg = "#1c1d1d",
    fg = "#f4f4f2"
  },
  ScrollbarSearch = {
    bg = "NONE",
    fg = "#c19a9c"
  },
  ScrollbarSearchHandle = {
    bg = "#1c1d1d",
    fg = "#c19a9c"
  },
  ScrollbarWarn = {
    bg = "NONE",
    fg = "#c19a9c"
  },
  ScrollbarWarnHandle = {
    bg = "#1c1d1d",
    fg = "#c19a9c"
  },
  Search = {
    bg = "#34383a",
    fg = "#e7e8e6"
  },
  SidekickDiffAdd = "DiffAdd",
  SidekickDiffContext = "DiffChange",
  SidekickDiffDelete = "DiffDelete",
  SidekickSignAdd = {
    fg = "#a5b9be"
  },
  SidekickSignChange = {
    fg = "#c19a9c"
  },
  SidekickSignDelete = {
    fg = "#e32649"
  },
  SignColumn = {
    bg = "#101010",
    fg = "#34383a"
  },
  SignColumnSB = {
    bg = "#101010",
    fg = "#34383a"
  },
  SnacksDashboardDesc = {
    fg = "#c6cdd0"
  },
  SnacksDashboardDir = {
    fg = "#80898b"
  },
  SnacksDashboardFooter = {
    fg = "#a5b9be"
  },
  SnacksDashboardHeader = {
    fg = "#e7e8e6"
  },
  SnacksDashboardIcon = {
    fg = "#a5b9be"
  },
  SnacksDashboardKey = {
    fg = "#c19a9c"
  },
  SnacksDashboardSpecial = {
    fg = "#f4f4f2"
  },
  SnacksDiffLabel = {
    bold = true,
    fg = "#a5b9be"
  },
  SnacksFooterDesc = "SnacksProfilerBadgeInfo",
  SnacksFooterKey = "SnacksProfilerIconInfo",
  SnacksGhDiffHeader = {
    bg = "#1f2121",
    fg = "#a5b9be"
  },
  SnacksGhLabel = {
    bold = true,
    fg = "#a5b9be"
  },
  SnacksIndent = {
    fg = "#34383a",
    nocombine = true
  },
  SnacksIndent1 = {
    fg = "#e7e8e6",
    nocombine = true
  },
  SnacksIndent2 = {
    fg = "#c19a9c",
    nocombine = true
  },
  SnacksIndent3 = {
    fg = "#c6cdd0",
    nocombine = true
  },
  SnacksIndent4 = {
    fg = "#a5b9be",
    nocombine = true
  },
  SnacksIndent5 = {
    fg = "#c6cdd0",
    nocombine = true
  },
  SnacksIndent6 = {
    fg = "#f4f4f2",
    nocombine = true
  },
  SnacksIndent7 = {
    fg = "#c19a9c",
    nocombine = true
  },
  SnacksIndent8 = {
    fg = "#e32649",
    nocombine = true
  },
  SnacksIndentScope = {
    fg = "#a5b9be",
    nocombine = true
  },
  SnacksInputBorder = {
    fg = "#c19a9c"
  },
  SnacksInputIcon = {
    fg = "#a5b9be"
  },
  SnacksInputTitle = {
    fg = "#c19a9c"
  },
  SnacksNotifierBorderDebug = {
    bg = "#101010",
    fg = "#3d4041"
  },
  SnacksNotifierBorderError = {
    bg = "#101010",
    fg = "#641927"
  },
  SnacksNotifierBorderInfo = {
    bg = "#101010",
    fg = "#4c5456"
  },
  SnacksNotifierBorderTrace = {
    bg = "#101010",
    fg = "#6b6b6a"
  },
  SnacksNotifierBorderWarn = {
    bg = "#101010",
    fg = "#574748"
  },
  SnacksNotifierDebug = {
    bg = "#101010",
    fg = "#e7e8e6"
  },
  SnacksNotifierError = {
    bg = "#101010",
    fg = "#e7e8e6"
  },
  SnacksNotifierIconDebug = {
    fg = "#80898b"
  },
  SnacksNotifierIconError = {
    fg = "#e32649"
  },
  SnacksNotifierIconInfo = {
    fg = "#a5b9be"
  },
  SnacksNotifierIconTrace = {
    fg = "#f4f4f2"
  },
  SnacksNotifierIconWarn = {
    fg = "#c19a9c"
  },
  SnacksNotifierInfo = {
    bg = "#101010",
    fg = "#e7e8e6"
  },
  SnacksNotifierTitleDebug = {
    fg = "#80898b"
  },
  SnacksNotifierTitleError = {
    fg = "#e32649"
  },
  SnacksNotifierTitleInfo = {
    fg = "#a5b9be"
  },
  SnacksNotifierTitleTrace = {
    fg = "#f4f4f2"
  },
  SnacksNotifierTitleWarn = {
    fg = "#c19a9c"
  },
  SnacksNotifierTrace = {
    bg = "#101010",
    fg = "#e7e8e6"
  },
  SnacksNotifierWarn = {
    bg = "#101010",
    fg = "#e7e8e6"
  },
  SnacksPickerBoxTitle = {
    bg = "#101010",
    fg = "#c19a9c"
  },
  SnacksPickerInputBorder = {
    bg = "#101010",
    fg = "#c19a9c"
  },
  SnacksPickerInputTitle = {
    bg = "#101010",
    fg = "#c19a9c"
  },
  SnacksPickerPickWin = {
    bg = "#34383a",
    bold = true,
    fg = "#e7e8e6"
  },
  SnacksPickerPickWinCurrent = {
    bg = "#9b243e",
    bold = true,
    fg = "#e7e8e6"
  },
  SnacksPickerSelected = {
    fg = "#9b243e"
  },
  SnacksPickerToggle = "SnacksProfilerBadgeInfo",
  SnacksProfilerBadgeInfo = {
    bg = "#1f2121",
    fg = "#a5b9be"
  },
  SnacksProfilerBadgeTrace = {
    bg = "#141414",
    fg = "#80898b"
  },
  SnacksProfilerIconInfo = {
    bg = "#3d4344",
    fg = "#a5b9be"
  },
  SnacksProfilerIconTrace = {
    bg = "#1b1c1d",
    fg = "#80898b"
  },
  SnacksZenIcon = {
    fg = "#f4f4f2"
  },
  Sneak = {
    bg = "#c6cdd0",
    fg = "#1c1d1d"
  },
  SneakScope = {
    bg = "#1e2021"
  },
  Special = {
    fg = "#a5b9be"
  },
  SpecialKey = {
    fg = "#80898b"
  },
  SpellBad = {
    sp = "#e32649",
    undercurl = true
  },
  SpellCap = {
    sp = "#c19a9c",
    undercurl = true
  },
  SpellLocal = {
    sp = "#a5b9be",
    undercurl = true
  },
  SpellRare = {
    sp = "#a5b9be",
    undercurl = true
  },
  Statement = {
    fg = "#c6cdd0"
  },
  StatusLine = {
    bg = "#101010",
    fg = "#c6cdd0"
  },
  StatusLineNC = {
    bg = "#101010",
    fg = "#34383a"
  },
  String = {
    fg = "#c6cdd0"
  },
  Substitute = {
    bg = "#e32649",
    fg = "#0d0d0d"
  },
  SupermavenSuggestion = {
    fg = "#34383a"
  },
  TabLine = {
    bg = "#101010",
    fg = "#34383a"
  },
  TabLineFill = {
    bg = "#0d0d0d"
  },
  TabLineSel = {
    bg = "#e7e8e6",
    fg = "#0d0d0d"
  },
  TargetWord = {
    fg = "#c6cdd0"
  },
  TelescopeBorder = {
    bg = "#101010",
    fg = "#87979b"
  },
  TelescopeNormal = {
    bg = "#101010",
    fg = "#e7e8e6"
  },
  TelescopePromptBorder = {
    bg = "#101010",
    fg = "#c19a9c"
  },
  TelescopePromptTitle = {
    bg = "#101010",
    fg = "#c19a9c"
  },
  TelescopeResultsComment = {
    fg = "#80898b"
  },
  Title = {
    bold = true,
    fg = "#e7e8e6"
  },
  Todo = {
    bg = "#c19a9c",
    fg = "#101010"
  },
  TreesitterContext = {
    bg = "#2d3032"
  },
  TroubleCount = {
    bg = "#34383a",
    fg = "#c6cdd0"
  },
  TroubleNormal = {
    bg = "#101010",
    fg = "#e7e8e6"
  },
  TroubleText = {
    fg = "#c6cdd0"
  },
  Type = {
    fg = "#a5b9be"
  },
  Underlined = {
    underline = true
  },
  VertSplit = {
    fg = "#0d0d0d"
  },
  VimwikiHR = {
    bg = "NONE",
    fg = "#c19a9c"
  },
  VimwikiHeader1 = {
    bg = "NONE",
    bold = true,
    fg = "#e7e8e6"
  },
  VimwikiHeader2 = {
    bg = "NONE",
    bold = true,
    fg = "#c19a9c"
  },
  VimwikiHeader3 = {
    bg = "NONE",
    bold = true,
    fg = "#c6cdd0"
  },
  VimwikiHeader4 = {
    bg = "NONE",
    bold = true,
    fg = "#a5b9be"
  },
  VimwikiHeader5 = {
    bg = "NONE",
    bold = true,
    fg = "#c6cdd0"
  },
  VimwikiHeader6 = {
    bg = "NONE",
    bold = true,
    fg = "#f4f4f2"
  },
  VimwikiHeader7 = {
    bg = "NONE",
    bold = true,
    fg = "#c19a9c"
  },
  VimwikiHeader8 = {
    bg = "NONE",
    bold = true,
    fg = "#e32649"
  },
  VimwikiHeaderChar = {
    bg = "NONE",
    fg = "#c19a9c"
  },
  VimwikiLink = {
    bg = "NONE",
    fg = "#e7e8e6"
  },
  VimwikiList = {
    bg = "NONE",
    fg = "#c19a9c"
  },
  VimwikiMarkers = {
    bg = "NONE",
    fg = "#e7e8e6"
  },
  VimwikiTag = {
    bg = "NONE",
    fg = "#c6cdd0"
  },
  Visual = {
    bg = "#1e2021"
  },
  VisualNOS = {
    bg = "#1e2021"
  },
  WarningMsg = {
    fg = "#c19a9c"
  },
  WhichKey = {
    fg = "#c6cdd0"
  },
  WhichKeyDesc = {
    fg = "#c6cdd0"
  },
  WhichKeyGroup = {
    fg = "#e7e8e6"
  },
  WhichKeyNormal = {
    bg = "#101010"
  },
  WhichKeySeparator = {
    fg = "#80898b"
  },
  WhichKeyValue = {
    fg = "#a5b9be"
  },
  Whitespace = {
    fg = "#34383a"
  },
  WildMenu = {
    bg = "#1e2021"
  },
  WinBar = "StatusLine",
  WinBarNC = "StatusLineNC",
  WinSeparator = {
    bold = true,
    fg = "#0d0d0d"
  },
  YankyPut = "Search",
  YankyYanked = "IncSearch",
  debugBreakpoint = {
    bg = "#1f2121",
    fg = "#a5b9be"
  },
  debugPC = {
    bg = "#101010"
  },
  diffAdded = {
    bg = "#2c2e2f",
    fg = "#a5b9be"
  },
  diffChanged = {
    bg = "#151616",
    fg = "#c19a9c"
  },
  diffFile = {
    fg = "#e7e8e6"
  },
  diffIndexLine = {
    fg = "#c6cdd0"
  },
  diffLine = {
    fg = "#80898b"
  },
  diffNewFile = {
    bg = "#2c2e2f",
    fg = "#a5b9be"
  },
  diffOldFile = {
    bg = "#45161e",
    fg = "#a5b9be"
  },
  diffRemoved = {
    bg = "#45161e",
    fg = "#e32649"
  },
  dosIniLabel = "@property",
  healthError = {
    fg = "#e32649"
  },
  healthSuccess = {
    fg = "#a5b9be"
  },
  healthWarning = {
    fg = "#c19a9c"
  },
  helpCommand = {
    bg = "#34383a",
    fg = "#e7e8e6"
  },
  helpExample = {
    fg = "#80898b"
  },
  htmlH1 = {
    bold = true,
    fg = "#c6cdd0"
  },
  htmlH2 = {
    bold = true,
    fg = "#e7e8e6"
  },
  illuminatedCurWord = {
    bg = "#34383a"
  },
  illuminatedWord = {
    bg = "#34383a"
  },
  lCursor = {
    bg = "#e7e8e6",
    fg = "#101010"
  },
  qfFileName = {
    fg = "#e7e8e6"
  },
  qfLineNr = {
    fg = "#a5b9be"
  }
}
