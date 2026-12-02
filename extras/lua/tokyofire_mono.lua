local colors = {
  _name = "tokyofire_mono",
  _style = "mono",
  bg = "#000000",
  bg_dark = "#000000",
  bg_dark1 = "#000000",
  bg_float = "#000000",
  bg_highlight = "#1c1c1c",
  bg_popup = "#000000",
  bg_search = "#b0b0b0",
  bg_sidebar = "#000000",
  bg_statusline = "#000000",
  bg_visual = "#464646",
  black = "#000000",
  blue = "#ffffff",
  blue0 = "#b0b0b0",
  blue1 = "#e0e0e0",
  blue2 = "#bcbcbc",
  blue5 = "#d0d0d0",
  blue6 = "#b0b0b0",
  blue7 = "#383838",
  border = "#000000",
  border_highlight = "#b3b3b3",
  comment = "#808080",
  cyan = "#e0e0e0",
  dark3 = "#666666",
  dark5 = "#909090",
  diff = {
    add = "#242424",
    change = "#080808",
    delete = "#404040",
    text = "#383838"
  },
  error = "#ffffff",
  fg = "#ffffff",
  fg_dark = "#c0c0c0",
  fg_float = "#ffffff",
  fg_gutter = "#404040",
  fg_sidebar = "#c0c0c0",
  git = {
    add = "#c8c8c8",
    change = "#a0a0a0",
    delete = "#f0f0f0",
    ignore = "#666666"
  },
  green = "#c8c8c8",
  green1 = "#d8d8d8",
  green2 = "#909090",
  hint = "#a8a8a8",
  info = "#bcbcbc",
  magenta = "#e8e8e8",
  magenta2 = "#d0d0d0",
  none = "NONE",
  orange = "#e0e0e0",
  purple = "#ffffff",
  rainbow = { "#ffffff", "#d0d0d0", "#c8c8c8", "#a8a8a8", "#e8e8e8", "#ffffff", "#e0e0e0", "#f0f0f0" },
  red = "#f0f0f0",
  red1 = "#ffffff",
  teal = "#a8a8a8",
  terminal = {
    black = "#000000",
    black_bright = "#606060",
    blue = "#ffffff",
    blue_bright = "#ffffff",
    cyan = "#e0e0e0",
    cyan_bright = "#eeeeee",
    green = "#c8c8c8",
    green_bright = "#d6d6d6",
    magenta = "#e8e8e8",
    magenta_bright = "#f6f6f6",
    red = "#f0f0f0",
    red_bright = "#fefefe",
    white = "#c0c0c0",
    white_bright = "#ffffff",
    yellow = "#d0d0d0",
    yellow_bright = "#dedede"
  },
  terminal_black = "#606060",
  todo = "#ffffff",
  warning = "#d0d0d0",
  yellow = "#d0d0d0"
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
    fg = "#ffffff"
  },
  ["@comment.hint"] = {
    fg = "#a8a8a8"
  },
  ["@comment.info"] = {
    fg = "#bcbcbc"
  },
  ["@comment.note"] = {
    fg = "#a8a8a8"
  },
  ["@comment.todo"] = {
    fg = "#ffffff"
  },
  ["@comment.warning"] = {
    fg = "#d0d0d0"
  },
  ["@constant"] = "Constant",
  ["@constant.builtin"] = "Special",
  ["@constant.macro"] = "Define",
  ["@constructor"] = {
    fg = "#e8e8e8"
  },
  ["@constructor.tsx"] = {
    fg = "#e0e0e0"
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
    fg = "#ffffff"
  },
  ["@keyword.conditional"] = "Conditional",
  ["@keyword.coroutine"] = "@keyword",
  ["@keyword.debug"] = "Debug",
  ["@keyword.directive"] = "PreProc",
  ["@keyword.directive.define"] = "Define",
  ["@keyword.exception"] = "Exception",
  ["@keyword.function"] = {
    fg = "#e8e8e8"
  },
  ["@keyword.import"] = "Include",
  ["@keyword.operator"] = "@operator",
  ["@keyword.repeat"] = "Repeat",
  ["@keyword.return"] = "@keyword",
  ["@keyword.storage"] = "StorageClass",
  ["@label"] = {
    fg = "#ffffff"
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
    fg = "#e9e9e9"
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
    sp = "#ffffff",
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
    fg = "#b3b3b3"
  },
  ["@lsp.typemod.typeAlias.defaultLibrary"] = {
    fg = "#b3b3b3"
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
    bg = "#1a1a1a",
    bold = true,
    fg = "#ffffff"
  },
  ["@markup.heading.2.markdown"] = {
    bg = "#151515",
    bold = true,
    fg = "#d0d0d0"
  },
  ["@markup.heading.3.markdown"] = {
    bg = "#141414",
    bold = true,
    fg = "#c8c8c8"
  },
  ["@markup.heading.4.markdown"] = {
    bg = "#111111",
    bold = true,
    fg = "#a8a8a8"
  },
  ["@markup.heading.5.markdown"] = {
    bg = "#171717",
    bold = true,
    fg = "#e8e8e8"
  },
  ["@markup.heading.6.markdown"] = {
    bg = "#1a1a1a",
    bold = true,
    fg = "#ffffff"
  },
  ["@markup.heading.7.markdown"] = {
    bg = "#161616",
    bold = true,
    fg = "#e0e0e0"
  },
  ["@markup.heading.8.markdown"] = {
    bg = "#181818",
    bold = true,
    fg = "#f0f0f0"
  },
  ["@markup.italic"] = {
    italic = true
  },
  ["@markup.link"] = {
    fg = "#a8a8a8"
  },
  ["@markup.link.label"] = "SpecialChar",
  ["@markup.link.label.symbol"] = "Identifier",
  ["@markup.link.url"] = "Underlined",
  ["@markup.list"] = {
    fg = "#d0d0d0"
  },
  ["@markup.list.checked"] = {
    fg = "#d8d8d8"
  },
  ["@markup.list.markdown"] = {
    bold = true,
    fg = "#e0e0e0"
  },
  ["@markup.list.unchecked"] = {
    fg = "#ffffff"
  },
  ["@markup.math"] = "Special",
  ["@markup.raw"] = "String",
  ["@markup.raw.markdown_inline"] = {
    bg = "#606060",
    fg = "#ffffff"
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
    fg = "#f0f0f0"
  },
  ["@namespace.builtin"] = "@variable.builtin",
  ["@none"] = {},
  ["@number"] = "Number",
  ["@number.float"] = "Float",
  ["@operator"] = {
    fg = "#d0d0d0"
  },
  ["@property"] = {
    fg = "#d8d8d8"
  },
  ["@punctuation.bracket"] = {
    fg = "#c0c0c0"
  },
  ["@punctuation.delimiter"] = {
    fg = "#d0d0d0"
  },
  ["@punctuation.special"] = {
    fg = "#d0d0d0"
  },
  ["@punctuation.special.markdown"] = {
    fg = "#e0e0e0"
  },
  ["@string"] = "String",
  ["@string.documentation"] = {
    fg = "#d0d0d0"
  },
  ["@string.escape"] = {
    fg = "#e8e8e8"
  },
  ["@string.regexp"] = {
    fg = "#b0b0b0"
  },
  ["@tag"] = "Label",
  ["@tag.attribute"] = "@property",
  ["@tag.delimiter"] = "Delimiter",
  ["@tag.delimiter.tsx"] = {
    fg = "#b3b3b3"
  },
  ["@tag.javascript"] = {
    fg = "#f0f0f0"
  },
  ["@tag.tsx"] = {
    fg = "#f0f0f0"
  },
  ["@type"] = "Type",
  ["@type.builtin"] = {
    fg = "#b3b3b3"
  },
  ["@type.definition"] = "Typedef",
  ["@type.qualifier"] = "@keyword",
  ["@variable"] = {
    fg = "#ffffff"
  },
  ["@variable.builtin"] = {
    fg = "#f0f0f0"
  },
  ["@variable.member"] = {
    fg = "#d8d8d8"
  },
  ["@variable.parameter"] = {
    fg = "#d0d0d0"
  },
  ["@variable.parameter.builtin"] = {
    fg = "#d9d9d9"
  },
  ALEErrorSign = {
    fg = "#ffffff"
  },
  ALEWarningSign = {
    fg = "#d0d0d0"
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
    fg = "#404040"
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
    fg = "#ffffff"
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
    fg = "#e0e0e0"
  },
  AlphaFooter = {
    fg = "#e0e0e0"
  },
  AlphaHeader = {
    fg = "#ffffff"
  },
  AlphaHeaderLabel = {
    fg = "#e0e0e0"
  },
  AlphaShortcut = {
    fg = "#e0e0e0"
  },
  BlinkCmpDoc = {
    bg = "#000000",
    fg = "#ffffff"
  },
  BlinkCmpDocBorder = {
    bg = "#000000",
    fg = "#b3b3b3"
  },
  BlinkCmpGhostText = {
    fg = "#606060"
  },
  BlinkCmpKindArray = "LspKindArray",
  BlinkCmpKindBoolean = "LspKindBoolean",
  BlinkCmpKindClass = "LspKindClass",
  BlinkCmpKindCodeium = {
    bg = "NONE",
    fg = "#a8a8a8"
  },
  BlinkCmpKindColor = "LspKindColor",
  BlinkCmpKindConstant = "LspKindConstant",
  BlinkCmpKindConstructor = "LspKindConstructor",
  BlinkCmpKindCopilot = {
    bg = "NONE",
    fg = "#a8a8a8"
  },
  BlinkCmpKindDefault = {
    bg = "NONE",
    fg = "#c0c0c0"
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
    fg = "#a8a8a8"
  },
  BlinkCmpKindTabNine = {
    bg = "NONE",
    fg = "#a8a8a8"
  },
  BlinkCmpKindText = "LspKindText",
  BlinkCmpKindTypeParameter = "LspKindTypeParameter",
  BlinkCmpKindUnit = "LspKindUnit",
  BlinkCmpKindValue = "LspKindValue",
  BlinkCmpKindVariable = "LspKindVariable",
  BlinkCmpLabel = {
    bg = "NONE",
    fg = "#ffffff"
  },
  BlinkCmpLabelDeprecated = {
    bg = "NONE",
    fg = "#404040",
    strikethrough = true
  },
  BlinkCmpLabelMatch = {
    bg = "NONE",
    fg = "#e0e0e0"
  },
  BlinkCmpMenu = {
    bg = "#000000",
    fg = "#ffffff"
  },
  BlinkCmpMenuBorder = {
    bg = "#000000",
    fg = "#b3b3b3"
  },
  BlinkCmpSignatureHelp = {
    bg = "#000000",
    fg = "#ffffff"
  },
  BlinkCmpSignatureHelpBorder = {
    bg = "#000000",
    fg = "#b3b3b3"
  },
  Bold = {
    bold = true,
    fg = "#ffffff"
  },
  BufferAlternate = {
    bg = "#404040",
    fg = "#ffffff"
  },
  BufferAlternateADDED = {
    bg = "#404040",
    fg = "#c8c8c8"
  },
  BufferAlternateCHANGED = {
    bg = "#404040",
    fg = "#a0a0a0"
  },
  BufferAlternateDELETED = {
    bg = "#404040",
    fg = "#f0f0f0"
  },
  BufferAlternateERROR = {
    bg = "#404040",
    fg = "#ffffff"
  },
  BufferAlternateHINT = {
    bg = "#404040",
    fg = "#a8a8a8"
  },
  BufferAlternateINFO = {
    bg = "#404040",
    fg = "#bcbcbc"
  },
  BufferAlternateIndex = {
    bg = "#404040",
    fg = "#bcbcbc"
  },
  BufferAlternateMod = {
    bg = "#404040",
    fg = "#d0d0d0"
  },
  BufferAlternateSign = {
    bg = "#404040",
    fg = "#bcbcbc"
  },
  BufferAlternateTarget = {
    bg = "#404040",
    fg = "#f0f0f0"
  },
  BufferAlternateWARN = {
    bg = "#404040",
    fg = "#d0d0d0"
  },
  BufferCurrent = {
    bg = "#000000",
    fg = "#ffffff"
  },
  BufferCurrentADDED = {
    bg = "#000000",
    fg = "#c8c8c8"
  },
  BufferCurrentCHANGED = {
    bg = "#000000",
    fg = "#a0a0a0"
  },
  BufferCurrentDELETED = {
    bg = "#000000",
    fg = "#f0f0f0"
  },
  BufferCurrentERROR = {
    bg = "#000000",
    fg = "#ffffff"
  },
  BufferCurrentHINT = {
    bg = "#000000",
    fg = "#a8a8a8"
  },
  BufferCurrentINFO = {
    bg = "#000000",
    fg = "#bcbcbc"
  },
  BufferCurrentIndex = {
    bg = "#000000",
    fg = "#bcbcbc"
  },
  BufferCurrentMod = {
    bg = "#000000",
    fg = "#d0d0d0"
  },
  BufferCurrentSign = {
    bg = "#000000",
    fg = "#000000"
  },
  BufferCurrentTarget = {
    bg = "#000000",
    fg = "#f0f0f0"
  },
  BufferCurrentWARN = {
    bg = "#000000",
    fg = "#d0d0d0"
  },
  BufferInactive = {
    bg = "#0b0b0b",
    fg = "#737373"
  },
  BufferInactiveADDED = {
    bg = "#0b0b0b",
    fg = "#a0a0a0"
  },
  BufferInactiveCHANGED = {
    bg = "#0b0b0b",
    fg = "#808080"
  },
  BufferInactiveDELETED = {
    bg = "#0b0b0b",
    fg = "#c0c0c0"
  },
  BufferInactiveERROR = {
    bg = "#0b0b0b",
    fg = "#cccccc"
  },
  BufferInactiveHINT = {
    bg = "#0b0b0b",
    fg = "#868686"
  },
  BufferInactiveINFO = {
    bg = "#0b0b0b",
    fg = "#969696"
  },
  BufferInactiveIndex = {
    bg = "#0b0b0b",
    fg = "#909090"
  },
  BufferInactiveMod = {
    bg = "#0b0b0b",
    fg = "#a6a6a6"
  },
  BufferInactiveSign = {
    bg = "#0b0b0b",
    fg = "#000000"
  },
  BufferInactiveTarget = {
    bg = "#0b0b0b",
    fg = "#f0f0f0"
  },
  BufferInactiveWARN = {
    bg = "#0b0b0b",
    fg = "#a6a6a6"
  },
  BufferLineIndicatorSelected = {
    fg = "#a0a0a0"
  },
  BufferOffset = {
    bg = "#000000",
    fg = "#909090"
  },
  BufferTabpageFill = {
    bg = "#161616",
    fg = "#909090"
  },
  BufferTabpages = {
    bg = "#000000",
    fg = "NONE"
  },
  BufferVisible = {
    bg = "#000000",
    fg = "#ffffff"
  },
  BufferVisibleADDED = {
    bg = "#000000",
    fg = "#c8c8c8"
  },
  BufferVisibleCHANGED = {
    bg = "#000000",
    fg = "#a0a0a0"
  },
  BufferVisibleDELETED = {
    bg = "#000000",
    fg = "#f0f0f0"
  },
  BufferVisibleERROR = {
    bg = "#000000",
    fg = "#ffffff"
  },
  BufferVisibleHINT = {
    bg = "#000000",
    fg = "#a8a8a8"
  },
  BufferVisibleINFO = {
    bg = "#000000",
    fg = "#bcbcbc"
  },
  BufferVisibleIndex = {
    bg = "#000000",
    fg = "#bcbcbc"
  },
  BufferVisibleMod = {
    bg = "#000000",
    fg = "#d0d0d0"
  },
  BufferVisibleSign = {
    bg = "#000000",
    fg = "#bcbcbc"
  },
  BufferVisibleTarget = {
    bg = "#000000",
    fg = "#f0f0f0"
  },
  BufferVisibleWARN = {
    bg = "#000000",
    fg = "#d0d0d0"
  },
  Character = {
    fg = "#c8c8c8"
  },
  CmpDocumentation = {
    bg = "#000000",
    fg = "#ffffff"
  },
  CmpDocumentationBorder = {
    bg = "#000000",
    fg = "#b3b3b3"
  },
  CmpGhostText = {
    fg = "#606060"
  },
  CmpItemAbbr = {
    bg = "NONE",
    fg = "#ffffff"
  },
  CmpItemAbbrDeprecated = {
    bg = "NONE",
    fg = "#404040",
    strikethrough = true
  },
  CmpItemAbbrMatch = {
    bg = "NONE",
    fg = "#e0e0e0"
  },
  CmpItemAbbrMatchFuzzy = {
    bg = "NONE",
    fg = "#e0e0e0"
  },
  CmpItemKindArray = "LspKindArray",
  CmpItemKindBoolean = "LspKindBoolean",
  CmpItemKindClass = "LspKindClass",
  CmpItemKindCodeium = {
    bg = "NONE",
    fg = "#a8a8a8"
  },
  CmpItemKindColor = "LspKindColor",
  CmpItemKindConstant = "LspKindConstant",
  CmpItemKindConstructor = "LspKindConstructor",
  CmpItemKindCopilot = {
    bg = "NONE",
    fg = "#a8a8a8"
  },
  CmpItemKindDefault = {
    bg = "NONE",
    fg = "#c0c0c0"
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
    fg = "#a8a8a8"
  },
  CmpItemKindTabNine = {
    bg = "NONE",
    fg = "#a8a8a8"
  },
  CmpItemKindText = "LspKindText",
  CmpItemKindTypeParameter = "LspKindTypeParameter",
  CmpItemKindUnit = "LspKindUnit",
  CmpItemKindValue = "LspKindValue",
  CmpItemKindVariable = "LspKindVariable",
  CmpItemMenu = {
    bg = "NONE",
    fg = "#808080"
  },
  CodeBlock = {
    bg = "#000000"
  },
  CodeiumSuggestion = {
    fg = "#606060"
  },
  ColorColumn = {
    bg = "#000000"
  },
  Comment = {
    fg = "#808080",
    italic = true
  },
  ComplHint = {
    fg = "#606060"
  },
  Conceal = {
    fg = "#909090"
  },
  Constant = {
    fg = "#e0e0e0"
  },
  CopilotAnnotation = {
    fg = "#606060"
  },
  CopilotSuggestion = {
    fg = "#606060"
  },
  CurSearch = "IncSearch",
  Cursor = {
    bg = "#ffffff",
    fg = "#000000"
  },
  CursorColumn = {
    bg = "#1c1c1c"
  },
  CursorIM = {
    bg = "#ffffff",
    fg = "#000000"
  },
  CursorLine = {
    bg = "#1c1c1c"
  },
  CursorLineNr = {
    bold = true,
    fg = "#e0e0e0"
  },
  DapStoppedLine = {
    bg = "#151515"
  },
  DashboardDesc = {
    fg = "#e0e0e0"
  },
  DashboardFiles = {
    fg = "#ffffff"
  },
  DashboardFooter = {
    fg = "#e0e0e0"
  },
  DashboardHeader = {
    fg = "#ffffff"
  },
  DashboardIcon = {
    fg = "#e0e0e0"
  },
  DashboardKey = {
    fg = "#e0e0e0"
  },
  DashboardMruIcon = {
    fg = "#ffffff"
  },
  DashboardMruTitle = {
    fg = "#e0e0e0"
  },
  DashboardProjectIcon = {
    fg = "#d0d0d0"
  },
  DashboardProjectTitle = {
    fg = "#e0e0e0"
  },
  DashboardProjectTitleIcon = {
    fg = "#e0e0e0"
  },
  DashboardShortCut = {
    fg = "#e0e0e0"
  },
  DashboardShortCutIcon = {
    fg = "#e8e8e8"
  },
  Debug = {
    fg = "#e0e0e0"
  },
  DefinitionCount = {
    fg = "#ffffff"
  },
  DefinitionIcon = {
    fg = "#ffffff"
  },
  Delimiter = "Special",
  DiagnosticError = {
    fg = "#ffffff"
  },
  DiagnosticHint = {
    fg = "#a8a8a8"
  },
  DiagnosticInfo = {
    fg = "#bcbcbc"
  },
  DiagnosticInformation = "DiagnosticInfo",
  DiagnosticUnderlineError = {
    sp = "#ffffff",
    undercurl = true
  },
  DiagnosticUnderlineHint = {
    sp = "#a8a8a8",
    undercurl = true
  },
  DiagnosticUnderlineInfo = {
    sp = "#bcbcbc",
    undercurl = true
  },
  DiagnosticUnderlineWarn = {
    sp = "#d0d0d0",
    undercurl = true
  },
  DiagnosticUnnecessary = {
    fg = "#606060"
  },
  DiagnosticVirtualTextError = {
    bg = "#1a1a1a",
    fg = "#ffffff"
  },
  DiagnosticVirtualTextHint = {
    bg = "#111111",
    fg = "#a8a8a8"
  },
  DiagnosticVirtualTextInfo = {
    bg = "#131313",
    fg = "#bcbcbc"
  },
  DiagnosticVirtualTextWarn = {
    bg = "#151515",
    fg = "#d0d0d0"
  },
  DiagnosticWarn = {
    fg = "#d0d0d0"
  },
  DiagnosticWarning = "DiagnosticWarn",
  DiffAdd = {
    bg = "#242424"
  },
  DiffChange = {
    bg = "#080808"
  },
  DiffDelete = {
    bg = "#404040"
  },
  DiffText = {
    bg = "#383838"
  },
  Directory = {
    fg = "#ffffff"
  },
  EndOfBuffer = {
    fg = "#000000"
  },
  Error = {
    fg = "#ffffff"
  },
  ErrorMsg = {
    fg = "#ffffff"
  },
  FlashBackdrop = {
    fg = "#666666"
  },
  FlashLabel = {
    bg = "#d0d0d0",
    bold = true,
    fg = "#ffffff"
  },
  FloatBorder = {
    bg = "#000000",
    fg = "#b3b3b3"
  },
  FloatTitle = {
    bg = "#000000",
    fg = "#b3b3b3"
  },
  FoldColumn = {
    bg = "#000000",
    fg = "#808080"
  },
  Folded = {
    bg = "#404040",
    fg = "#ffffff"
  },
  Foo = {
    bg = "#d0d0d0",
    fg = "#ffffff"
  },
  Function = {
    fg = "#ffffff"
  },
  FzfLuaBorder = {
    bg = "#000000",
    fg = "#b3b3b3"
  },
  FzfLuaCursor = "IncSearch",
  FzfLuaDirPart = {
    fg = "#c0c0c0"
  },
  FzfLuaFilePart = "FzfLuaFzfNormal",
  FzfLuaFzfCursorLine = "Visual",
  FzfLuaFzfNormal = {
    fg = "#ffffff"
  },
  FzfLuaFzfPointer = {
    fg = "#d0d0d0"
  },
  FzfLuaFzfSeparator = {
    bg = "#000000",
    fg = "#e0e0e0"
  },
  FzfLuaHeaderBind = "@punctuation.special",
  FzfLuaHeaderText = "Title",
  FzfLuaNormal = {
    bg = "#000000",
    fg = "#ffffff"
  },
  FzfLuaPath = "Directory",
  FzfLuaPreviewTitle = {
    bg = "#000000",
    fg = "#b3b3b3"
  },
  FzfLuaTitle = {
    bg = "#000000",
    fg = "#e0e0e0"
  },
  GitGutterAdd = {
    fg = "#c8c8c8"
  },
  GitGutterAddLineNr = {
    fg = "#c8c8c8"
  },
  GitGutterChange = {
    fg = "#a0a0a0"
  },
  GitGutterChangeLineNr = {
    fg = "#a0a0a0"
  },
  GitGutterDelete = {
    fg = "#f0f0f0"
  },
  GitGutterDeleteLineNr = {
    fg = "#f0f0f0"
  },
  GitSignsAdd = {
    fg = "#c8c8c8"
  },
  GitSignsChange = {
    fg = "#a0a0a0"
  },
  GitSignsDelete = {
    fg = "#f0f0f0"
  },
  GlyphPalette1 = {
    fg = "#ffffff"
  },
  GlyphPalette2 = {
    fg = "#c8c8c8"
  },
  GlyphPalette3 = {
    fg = "#d0d0d0"
  },
  GlyphPalette4 = {
    fg = "#ffffff"
  },
  GlyphPalette6 = {
    fg = "#d8d8d8"
  },
  GlyphPalette7 = {
    fg = "#ffffff"
  },
  GlyphPalette9 = {
    fg = "#f0f0f0"
  },
  GrugFarHelpHeader = {
    fg = "#808080"
  },
  GrugFarHelpHeaderKey = {
    fg = "#e0e0e0"
  },
  GrugFarInputLabel = {
    fg = "#e0e0e0"
  },
  GrugFarInputPlaceholder = {
    fg = "#666666"
  },
  GrugFarResultsChangeIndicator = {
    fg = "#a0a0a0"
  },
  GrugFarResultsHeader = {
    fg = "#e0e0e0"
  },
  GrugFarResultsLineColumn = {
    fg = "#666666"
  },
  GrugFarResultsLineNo = {
    fg = "#666666"
  },
  GrugFarResultsMatch = {
    bg = "#f0f0f0",
    fg = "#000000"
  },
  GrugFarResultsStats = {
    fg = "#ffffff"
  },
  Headline = "Headline1",
  Headline1 = {
    bg = "#0d0d0d"
  },
  Headline2 = {
    bg = "#0a0a0a"
  },
  Headline3 = {
    bg = "#0a0a0a"
  },
  Headline4 = {
    bg = "#080808"
  },
  Headline5 = {
    bg = "#0c0c0c"
  },
  Headline6 = {
    bg = "#0d0d0d"
  },
  Headline7 = {
    bg = "#0b0b0b"
  },
  Headline8 = {
    bg = "#0c0c0c"
  },
  HopNextKey = {
    bold = true,
    fg = "#d0d0d0"
  },
  HopNextKey1 = {
    bold = true,
    fg = "#bcbcbc"
  },
  HopNextKey2 = {
    fg = "#717171"
  },
  HopUnmatched = {
    fg = "#666666"
  },
  IblIndent = {
    fg = "#404040",
    nocombine = true
  },
  IblScope = {
    fg = "#e0e0e0",
    nocombine = true
  },
  Identifier = {
    fg = "#e8e8e8"
  },
  IlluminatedWordRead = {
    bg = "#404040"
  },
  IlluminatedWordText = {
    bg = "#404040"
  },
  IlluminatedWordWrite = {
    bg = "#404040"
  },
  IncSearch = {
    bg = "#e0e0e0",
    fg = "#000000"
  },
  IndentBlanklineChar = {
    fg = "#404040",
    nocombine = true
  },
  IndentBlanklineContextChar = {
    fg = "#e0e0e0",
    nocombine = true
  },
  IndentLine = {
    fg = "#404040",
    nocombine = true
  },
  IndentLineCurrent = {
    fg = "#e0e0e0",
    nocombine = true
  },
  Italic = {
    fg = "#ffffff",
    italic = true
  },
  Keyword = {
    bold = true,
    fg = "#e0e0e0"
  },
  LazyProgressDone = {
    bold = true,
    fg = "#d0d0d0"
  },
  LazyProgressTodo = {
    bold = true,
    fg = "#404040"
  },
  LeapBackdrop = {
    fg = "#666666"
  },
  LeapLabel = {
    bold = true,
    fg = "#d0d0d0"
  },
  LeapMatch = {
    bg = "#d0d0d0",
    bold = true,
    fg = "#ffffff"
  },
  LineNr = {
    fg = "#404040"
  },
  LineNrAbove = {
    fg = "#404040"
  },
  LineNrBelow = {
    fg = "#404040"
  },
  LspCodeLens = {
    fg = "#808080"
  },
  LspFloatWinBorder = {
    fg = "#b3b3b3"
  },
  LspFloatWinNormal = {
    bg = "#000000"
  },
  LspInfoBorder = {
    bg = "#000000",
    fg = "#b3b3b3"
  },
  LspInlayHint = {
    bg = "#060606",
    fg = "#666666"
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
    bg = "#404040"
  },
  LspReferenceText = {
    bg = "#404040"
  },
  LspReferenceWrite = {
    bg = "#404040"
  },
  LspSagaBorderTitle = {
    fg = "#e0e0e0"
  },
  LspSagaCodeActionBorder = {
    fg = "#ffffff"
  },
  LspSagaCodeActionContent = {
    fg = "#ffffff"
  },
  LspSagaCodeActionTitle = {
    fg = "#e0e0e0"
  },
  LspSagaDefPreviewBorder = {
    fg = "#c8c8c8"
  },
  LspSagaFinderSelection = {
    fg = "#464646"
  },
  LspSagaHoverBorder = {
    fg = "#ffffff"
  },
  LspSagaRenameBorder = {
    fg = "#c8c8c8"
  },
  LspSagaSignatureHelpBorder = {
    fg = "#f0f0f0"
  },
  LspSignatureActiveParameter = {
    bg = "#1c1c1c",
    bold = true
  },
  MatchParen = {
    bold = true,
    fg = "#e0e0e0"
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
    bg = "#404040"
  },
  MiniCursorwordCurrent = {
    bg = "#404040"
  },
  MiniDepsChangeAdded = "diffAdded",
  MiniDepsChangeRemoved = "diffRemoved",
  MiniDepsHint = "DiagnosticHint",
  MiniDepsInfo = "DiagnosticInfo",
  MiniDepsMsgBreaking = "DiagnosticWarn",
  MiniDepsPlaceholder = "Comment",
  MiniDepsTitle = "Title",
  MiniDepsTitleError = {
    bg = "#f0f0f0",
    fg = "#000000"
  },
  MiniDepsTitleSame = "Comment",
  MiniDepsTitleUpdate = {
    bg = "#c8c8c8",
    fg = "#000000"
  },
  MiniDiffOverAdd = "DiffAdd",
  MiniDiffOverChange = "DiffText",
  MiniDiffOverContext = "DiffChange",
  MiniDiffOverDelete = "DiffDelete",
  MiniDiffSignAdd = {
    fg = "#c8c8c8"
  },
  MiniDiffSignChange = {
    fg = "#a0a0a0"
  },
  MiniDiffSignDelete = {
    fg = "#f0f0f0"
  },
  MiniFilesBorder = "FloatBorder",
  MiniFilesBorderModified = "DiagnosticFloatingWarn",
  MiniFilesCursorLine = "CursorLine",
  MiniFilesDirectory = "Directory",
  MiniFilesFile = {
    fg = "#ffffff"
  },
  MiniFilesNormal = "NormalFloat",
  MiniFilesTitle = "FloatTitle",
  MiniFilesTitleFocused = {
    bg = "#000000",
    bold = true,
    fg = "#b3b3b3"
  },
  MiniHipatternsFixme = {
    bg = "#ffffff",
    bold = true,
    fg = "#000000"
  },
  MiniHipatternsHack = {
    bg = "#d0d0d0",
    bold = true,
    fg = "#000000"
  },
  MiniHipatternsNote = {
    bg = "#a8a8a8",
    bold = true,
    fg = "#000000"
  },
  MiniHipatternsTodo = {
    bg = "#bcbcbc",
    bold = true,
    fg = "#000000"
  },
  MiniIconsAzure = {
    fg = "#bcbcbc"
  },
  MiniIconsBlue = {
    fg = "#ffffff"
  },
  MiniIconsCyan = {
    fg = "#a8a8a8"
  },
  MiniIconsGreen = {
    fg = "#c8c8c8"
  },
  MiniIconsGrey = {
    fg = "#ffffff"
  },
  MiniIconsOrange = {
    fg = "#e0e0e0"
  },
  MiniIconsPurple = {
    fg = "#ffffff"
  },
  MiniIconsRed = {
    fg = "#f0f0f0"
  },
  MiniIconsYellow = {
    fg = "#d0d0d0"
  },
  MiniIndentscopePrefix = {
    nocombine = true
  },
  MiniIndentscopeSymbol = {
    fg = "#e0e0e0",
    nocombine = true
  },
  MiniJump = {
    bg = "#d0d0d0",
    fg = "#ffffff"
  },
  MiniJump2dDim = "Comment",
  MiniJump2dSpot = {
    bold = true,
    fg = "#d0d0d0",
    nocombine = true
  },
  MiniJump2dSpotAhead = {
    bg = "#000000",
    fg = "#a8a8a8",
    nocombine = true
  },
  MiniJump2dSpotUnique = {
    bold = true,
    fg = "#e0e0e0",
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
    bg = "#000000",
    fg = "#a8a8a8"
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
    bg = "#000000",
    fg = "#bcbcbc"
  },
  MiniStarterCurrent = {
    nocombine = true
  },
  MiniStarterFooter = {
    fg = "#d0d0d0",
    italic = true
  },
  MiniStarterHeader = {
    fg = "#ffffff"
  },
  MiniStarterInactive = {
    fg = "#808080",
    italic = true
  },
  MiniStarterItem = {
    bg = "#000000",
    fg = "#ffffff"
  },
  MiniStarterItemBullet = {
    fg = "#b3b3b3"
  },
  MiniStarterItemPrefix = {
    fg = "#d0d0d0"
  },
  MiniStarterQuery = {
    fg = "#bcbcbc"
  },
  MiniStarterSection = {
    fg = "#e0e0e0"
  },
  MiniStatuslineDevinfo = {
    bg = "#404040",
    fg = "#c0c0c0"
  },
  MiniStatuslineFileinfo = {
    bg = "#404040",
    fg = "#c0c0c0"
  },
  MiniStatuslineFilename = {
    bg = "#1c1c1c",
    fg = "#c0c0c0"
  },
  MiniStatuslineInactive = {
    bg = "#000000",
    fg = "#ffffff"
  },
  MiniStatuslineModeCommand = {
    bg = "#d0d0d0",
    bold = true,
    fg = "#000000"
  },
  MiniStatuslineModeInsert = {
    bg = "#c8c8c8",
    bold = true,
    fg = "#000000"
  },
  MiniStatuslineModeNormal = {
    bg = "#ffffff",
    bold = true,
    fg = "#000000"
  },
  MiniStatuslineModeOther = {
    bg = "#a8a8a8",
    bold = true,
    fg = "#000000"
  },
  MiniStatuslineModeReplace = {
    bg = "#f0f0f0",
    bold = true,
    fg = "#000000"
  },
  MiniStatuslineModeVisual = {
    bg = "#e8e8e8",
    bold = true,
    fg = "#000000"
  },
  MiniSurround = {
    bg = "#e0e0e0",
    fg = "#000000"
  },
  MiniTablineCurrent = {
    bg = "#404040",
    fg = "#ffffff"
  },
  MiniTablineFill = {
    bg = "#000000"
  },
  MiniTablineHidden = {
    bg = "#000000",
    fg = "#909090"
  },
  MiniTablineModifiedCurrent = {
    bg = "#404040",
    fg = "#d0d0d0"
  },
  MiniTablineModifiedHidden = {
    bg = "#000000",
    fg = "#929292"
  },
  MiniTablineModifiedVisible = {
    bg = "#000000",
    fg = "#d0d0d0"
  },
  MiniTablineTabpagesection = {
    bg = "#404040",
    fg = "NONE"
  },
  MiniTablineVisible = {
    bg = "#000000",
    fg = "#ffffff"
  },
  MiniTestEmphasis = {
    bold = true
  },
  MiniTestFail = {
    bold = true,
    fg = "#f0f0f0"
  },
  MiniTestPass = {
    bold = true,
    fg = "#c8c8c8"
  },
  MiniTrailspace = {
    bg = "#f0f0f0"
  },
  ModeMsg = {
    bold = true,
    fg = "#c0c0c0"
  },
  MoreMsg = {
    fg = "#ffffff"
  },
  MsgArea = {
    fg = "#c0c0c0"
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
    fg = "#ffffff"
  },
  NavicText = {
    bg = "NONE",
    fg = "#ffffff"
  },
  NeoTreeDimText = {
    fg = "#404040"
  },
  NeoTreeFileName = {
    fg = "#c0c0c0"
  },
  NeoTreeGitModified = {
    fg = "#e0e0e0"
  },
  NeoTreeGitStaged = {
    fg = "#d8d8d8"
  },
  NeoTreeGitUntracked = {
    fg = "#e8e8e8"
  },
  NeoTreeNormal = {
    bg = "#000000",
    fg = "#c0c0c0"
  },
  NeoTreeNormalNC = {
    bg = "#000000",
    fg = "#c0c0c0"
  },
  NeoTreeTabActive = {
    bg = "#000000",
    bold = true,
    fg = "#ffffff"
  },
  NeoTreeTabInactive = {
    bg = "#000000",
    fg = "#666666"
  },
  NeoTreeTabSeparatorActive = {
    bg = "#000000",
    fg = "#ffffff"
  },
  NeoTreeTabSeparatorInactive = {
    bg = "#000000",
    fg = "#000000"
  },
  NeogitBranch = {
    fg = "#e8e8e8"
  },
  NeogitDiffAddHighlight = {
    bg = "#242424",
    fg = "#c8c8c8"
  },
  NeogitDiffContextHighlight = {
    bg = "#202020",
    fg = "#c0c0c0"
  },
  NeogitDiffDeleteHighlight = {
    bg = "#404040",
    fg = "#f0f0f0"
  },
  NeogitHunkHeader = {
    bg = "#1c1c1c",
    fg = "#ffffff"
  },
  NeogitHunkHeaderHighlight = {
    bg = "#404040",
    fg = "#ffffff"
  },
  NeogitRemote = {
    fg = "#ffffff"
  },
  NeotestAdapterName = {
    bold = true,
    fg = "#ffffff"
  },
  NeotestBorder = {
    fg = "#ffffff"
  },
  NeotestDir = {
    fg = "#ffffff"
  },
  NeotestExpandMarker = {
    fg = "#c0c0c0"
  },
  NeotestFailed = {
    fg = "#f0f0f0"
  },
  NeotestFile = {
    fg = "#a8a8a8"
  },
  NeotestFocused = {
    fg = "#d0d0d0"
  },
  NeotestIndent = {
    fg = "#c0c0c0"
  },
  NeotestMarked = {
    fg = "#ffffff"
  },
  NeotestNamespace = {
    fg = "#909090"
  },
  NeotestPassed = {
    fg = "#c8c8c8"
  },
  NeotestRunning = {
    fg = "#d0d0d0"
  },
  NeotestSkipped = {
    fg = "#ffffff"
  },
  NeotestTarget = {
    fg = "#ffffff"
  },
  NeotestTest = {
    fg = "#c0c0c0"
  },
  NeotestWinSelect = {
    fg = "#ffffff"
  },
  NoiceCmdlineIconInput = {
    fg = "#d0d0d0"
  },
  NoiceCmdlineIconLua = {
    fg = "#e0e0e0"
  },
  NoiceCmdlinePopupBorderInput = {
    fg = "#d0d0d0"
  },
  NoiceCmdlinePopupBorderLua = {
    fg = "#e0e0e0"
  },
  NoiceCmdlinePopupTitleInput = {
    fg = "#d0d0d0"
  },
  NoiceCmdlinePopupTitleLua = {
    fg = "#e0e0e0"
  },
  NoiceCompletionItemKindArray = "LspKindArray",
  NoiceCompletionItemKindBoolean = "LspKindBoolean",
  NoiceCompletionItemKindClass = "LspKindClass",
  NoiceCompletionItemKindColor = "LspKindColor",
  NoiceCompletionItemKindConstant = "LspKindConstant",
  NoiceCompletionItemKindConstructor = "LspKindConstructor",
  NoiceCompletionItemKindDefault = {
    bg = "NONE",
    fg = "#c0c0c0"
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
    fg = "#666666"
  },
  Normal = {
    bg = "#000000",
    fg = "#ffffff"
  },
  NormalFloat = {
    bg = "#000000",
    fg = "#ffffff"
  },
  NormalNC = {
    bg = "#000000",
    fg = "#ffffff"
  },
  NormalSB = {
    bg = "#000000",
    fg = "#c0c0c0"
  },
  NotifyBackground = {
    bg = "#000000",
    fg = "#ffffff"
  },
  NotifyDEBUGBody = {
    bg = "#000000",
    fg = "#ffffff"
  },
  NotifyDEBUGBorder = {
    bg = "#000000",
    fg = "#262626"
  },
  NotifyDEBUGIcon = {
    fg = "#808080"
  },
  NotifyDEBUGTitle = {
    fg = "#808080"
  },
  NotifyERRORBody = {
    bg = "#000000",
    fg = "#ffffff"
  },
  NotifyERRORBorder = {
    bg = "#000000",
    fg = "#4d4d4d"
  },
  NotifyERRORIcon = {
    fg = "#ffffff"
  },
  NotifyERRORTitle = {
    fg = "#ffffff"
  },
  NotifyINFOBody = {
    bg = "#000000",
    fg = "#ffffff"
  },
  NotifyINFOBorder = {
    bg = "#000000",
    fg = "#383838"
  },
  NotifyINFOIcon = {
    fg = "#bcbcbc"
  },
  NotifyINFOTitle = {
    fg = "#bcbcbc"
  },
  NotifyTRACEBody = {
    bg = "#000000",
    fg = "#ffffff"
  },
  NotifyTRACEBorder = {
    bg = "#000000",
    fg = "#4d4d4d"
  },
  NotifyTRACEIcon = {
    fg = "#ffffff"
  },
  NotifyTRACETitle = {
    fg = "#ffffff"
  },
  NotifyWARNBody = {
    bg = "#000000",
    fg = "#ffffff"
  },
  NotifyWARNBorder = {
    bg = "#000000",
    fg = "#3e3e3e"
  },
  NotifyWARNIcon = {
    fg = "#d0d0d0"
  },
  NotifyWARNTitle = {
    fg = "#d0d0d0"
  },
  NvimTreeFolderIcon = {
    bg = "NONE",
    fg = "#ffffff"
  },
  NvimTreeGitDeleted = {
    fg = "#f0f0f0"
  },
  NvimTreeGitDirty = {
    fg = "#a0a0a0"
  },
  NvimTreeGitNew = {
    fg = "#c8c8c8"
  },
  NvimTreeImageFile = {
    fg = "#c0c0c0"
  },
  NvimTreeIndentMarker = {
    fg = "#404040"
  },
  NvimTreeNormal = {
    bg = "#000000",
    fg = "#c0c0c0"
  },
  NvimTreeNormalNC = {
    bg = "#000000",
    fg = "#c0c0c0"
  },
  NvimTreeOpenedFile = {
    bg = "#1c1c1c"
  },
  NvimTreeRootFolder = {
    bold = true,
    fg = "#ffffff"
  },
  NvimTreeSpecialFile = {
    fg = "#ffffff",
    underline = true
  },
  NvimTreeSymlink = {
    fg = "#ffffff"
  },
  NvimTreeWinSeparator = {
    bg = "#000000",
    fg = "#000000"
  },
  OctoDetailsLabel = {
    bold = true,
    fg = "#e0e0e0"
  },
  OctoDetailsValue = "@variable.member",
  OctoDirty = {
    bold = true,
    fg = "#e0e0e0"
  },
  OctoIssueTitle = {
    bold = true,
    fg = "#ffffff"
  },
  OctoStateChangesRequested = "DiagnosticVirtualTextWarn",
  OctoStateClosed = "DiagnosticVirtualTextError",
  OctoStateMerged = {
    bg = "#171717",
    fg = "#e8e8e8"
  },
  OctoStateOpen = "DiagnosticVirtualTextHint",
  OctoStatePending = "DiagnosticVirtualTextWarn",
  OctoStatusColumn = {
    fg = "#e0e0e0"
  },
  Operator = {
    fg = "#d0d0d0"
  },
  Pmenu = {
    bg = "#000000",
    fg = "#ffffff"
  },
  PmenuMatch = {
    bg = "#000000",
    fg = "#e0e0e0"
  },
  PmenuMatchSel = {
    bg = "#333333",
    fg = "#e0e0e0"
  },
  PmenuSbar = {
    bg = "#0d0d0d"
  },
  PmenuSel = {
    bg = "#333333"
  },
  PmenuThumb = {
    bg = "#404040"
  },
  PreProc = {
    fg = "#e0e0e0"
  },
  Question = {
    fg = "#ffffff"
  },
  QuickFixLine = {
    bg = "#464646",
    bold = true
  },
  RainbowDelimiterBlue = {
    fg = "#ffffff"
  },
  RainbowDelimiterCyan = {
    fg = "#e0e0e0"
  },
  RainbowDelimiterGreen = {
    fg = "#c8c8c8"
  },
  RainbowDelimiterOrange = {
    fg = "#e0e0e0"
  },
  RainbowDelimiterRed = {
    fg = "#f0f0f0"
  },
  RainbowDelimiterViolet = {
    fg = "#ffffff"
  },
  RainbowDelimiterYellow = {
    fg = "#d0d0d0"
  },
  ReferencesCount = {
    fg = "#ffffff"
  },
  ReferencesIcon = {
    fg = "#ffffff"
  },
  RenderMarkdownBullet = {
    fg = "#e0e0e0"
  },
  RenderMarkdownCode = {
    bg = "#000000"
  },
  RenderMarkdownCodeInline = "@markup.raw.markdown_inline",
  RenderMarkdownDash = {
    fg = "#e0e0e0"
  },
  RenderMarkdownH1Bg = {
    bg = "#1a1a1a"
  },
  RenderMarkdownH1Fg = {
    bold = true,
    fg = "#ffffff"
  },
  RenderMarkdownH2Bg = {
    bg = "#151515"
  },
  RenderMarkdownH2Fg = {
    bold = true,
    fg = "#d0d0d0"
  },
  RenderMarkdownH3Bg = {
    bg = "#141414"
  },
  RenderMarkdownH3Fg = {
    bold = true,
    fg = "#c8c8c8"
  },
  RenderMarkdownH4Bg = {
    bg = "#111111"
  },
  RenderMarkdownH4Fg = {
    bold = true,
    fg = "#a8a8a8"
  },
  RenderMarkdownH5Bg = {
    bg = "#171717"
  },
  RenderMarkdownH5Fg = {
    bold = true,
    fg = "#e8e8e8"
  },
  RenderMarkdownH6Bg = {
    bg = "#1a1a1a"
  },
  RenderMarkdownH6Fg = {
    bold = true,
    fg = "#ffffff"
  },
  RenderMarkdownH7Bg = {
    bg = "#161616"
  },
  RenderMarkdownH7Fg = {
    bold = true,
    fg = "#e0e0e0"
  },
  RenderMarkdownH8Bg = {
    bg = "#181818"
  },
  RenderMarkdownH8Fg = {
    bold = true,
    fg = "#f0f0f0"
  },
  RenderMarkdownTableHead = {
    fg = "#f0f0f0"
  },
  RenderMarkdownTableRow = {
    fg = "#e0e0e0"
  },
  ScrollbarError = {
    bg = "NONE",
    fg = "#ffffff"
  },
  ScrollbarErrorHandle = {
    bg = "#1c1c1c",
    fg = "#ffffff"
  },
  ScrollbarHandle = {
    bg = "#1c1c1c",
    fg = "NONE"
  },
  ScrollbarHint = {
    bg = "NONE",
    fg = "#a8a8a8"
  },
  ScrollbarHintHandle = {
    bg = "#1c1c1c",
    fg = "#a8a8a8"
  },
  ScrollbarInfo = {
    bg = "NONE",
    fg = "#bcbcbc"
  },
  ScrollbarInfoHandle = {
    bg = "#1c1c1c",
    fg = "#bcbcbc"
  },
  ScrollbarMisc = {
    bg = "NONE",
    fg = "#ffffff"
  },
  ScrollbarMiscHandle = {
    bg = "#1c1c1c",
    fg = "#ffffff"
  },
  ScrollbarSearch = {
    bg = "NONE",
    fg = "#e0e0e0"
  },
  ScrollbarSearchHandle = {
    bg = "#1c1c1c",
    fg = "#e0e0e0"
  },
  ScrollbarWarn = {
    bg = "NONE",
    fg = "#d0d0d0"
  },
  ScrollbarWarnHandle = {
    bg = "#1c1c1c",
    fg = "#d0d0d0"
  },
  Search = {
    bg = "#b0b0b0",
    fg = "#ffffff"
  },
  SidekickDiffAdd = "DiffAdd",
  SidekickDiffContext = "DiffChange",
  SidekickDiffDelete = "DiffDelete",
  SidekickSignAdd = {
    fg = "#c8c8c8"
  },
  SidekickSignChange = {
    fg = "#a0a0a0"
  },
  SidekickSignDelete = {
    fg = "#f0f0f0"
  },
  SignColumn = {
    bg = "#000000",
    fg = "#404040"
  },
  SignColumnSB = {
    bg = "#000000",
    fg = "#404040"
  },
  SnacksDashboardDesc = {
    fg = "#e0e0e0"
  },
  SnacksDashboardDir = {
    fg = "#666666"
  },
  SnacksDashboardFooter = {
    fg = "#e0e0e0"
  },
  SnacksDashboardHeader = {
    fg = "#ffffff"
  },
  SnacksDashboardIcon = {
    fg = "#e0e0e0"
  },
  SnacksDashboardKey = {
    fg = "#e0e0e0"
  },
  SnacksDashboardSpecial = {
    fg = "#ffffff"
  },
  SnacksDiffLabel = {
    bold = true,
    fg = "#e0e0e0"
  },
  SnacksFooterDesc = "SnacksProfilerBadgeInfo",
  SnacksFooterKey = "SnacksProfilerIconInfo",
  SnacksGhDiffHeader = {
    bg = "#161616",
    fg = "#e0e0e0"
  },
  SnacksGhLabel = {
    bold = true,
    fg = "#e0e0e0"
  },
  SnacksIndent = {
    fg = "#404040",
    nocombine = true
  },
  SnacksIndent1 = {
    fg = "#ffffff",
    nocombine = true
  },
  SnacksIndent2 = {
    fg = "#d0d0d0",
    nocombine = true
  },
  SnacksIndent3 = {
    fg = "#c8c8c8",
    nocombine = true
  },
  SnacksIndent4 = {
    fg = "#a8a8a8",
    nocombine = true
  },
  SnacksIndent5 = {
    fg = "#e8e8e8",
    nocombine = true
  },
  SnacksIndent6 = {
    fg = "#ffffff",
    nocombine = true
  },
  SnacksIndent7 = {
    fg = "#e0e0e0",
    nocombine = true
  },
  SnacksIndent8 = {
    fg = "#f0f0f0",
    nocombine = true
  },
  SnacksIndentScope = {
    fg = "#e0e0e0",
    nocombine = true
  },
  SnacksInputBorder = {
    fg = "#d0d0d0"
  },
  SnacksInputIcon = {
    fg = "#e0e0e0"
  },
  SnacksInputTitle = {
    fg = "#d0d0d0"
  },
  SnacksNotifierBorderDebug = {
    bg = "#000000",
    fg = "#333333"
  },
  SnacksNotifierBorderError = {
    bg = "#000000",
    fg = "#666666"
  },
  SnacksNotifierBorderInfo = {
    bg = "#000000",
    fg = "#4b4b4b"
  },
  SnacksNotifierBorderTrace = {
    bg = "#000000",
    fg = "#666666"
  },
  SnacksNotifierBorderWarn = {
    bg = "#000000",
    fg = "#535353"
  },
  SnacksNotifierDebug = {
    bg = "#000000",
    fg = "#ffffff"
  },
  SnacksNotifierError = {
    bg = "#000000",
    fg = "#ffffff"
  },
  SnacksNotifierIconDebug = {
    fg = "#808080"
  },
  SnacksNotifierIconError = {
    fg = "#ffffff"
  },
  SnacksNotifierIconInfo = {
    fg = "#bcbcbc"
  },
  SnacksNotifierIconTrace = {
    fg = "#ffffff"
  },
  SnacksNotifierIconWarn = {
    fg = "#d0d0d0"
  },
  SnacksNotifierInfo = {
    bg = "#000000",
    fg = "#ffffff"
  },
  SnacksNotifierTitleDebug = {
    fg = "#808080"
  },
  SnacksNotifierTitleError = {
    fg = "#ffffff"
  },
  SnacksNotifierTitleInfo = {
    fg = "#bcbcbc"
  },
  SnacksNotifierTitleTrace = {
    fg = "#ffffff"
  },
  SnacksNotifierTitleWarn = {
    fg = "#d0d0d0"
  },
  SnacksNotifierTrace = {
    bg = "#000000",
    fg = "#ffffff"
  },
  SnacksNotifierWarn = {
    bg = "#000000",
    fg = "#ffffff"
  },
  SnacksPickerBoxTitle = {
    bg = "#000000",
    fg = "#e0e0e0"
  },
  SnacksPickerInputBorder = {
    bg = "#000000",
    fg = "#e0e0e0"
  },
  SnacksPickerInputTitle = {
    bg = "#000000",
    fg = "#e0e0e0"
  },
  SnacksPickerPickWin = {
    bg = "#b0b0b0",
    bold = true,
    fg = "#ffffff"
  },
  SnacksPickerPickWinCurrent = {
    bg = "#d0d0d0",
    bold = true,
    fg = "#ffffff"
  },
  SnacksPickerSelected = {
    fg = "#d0d0d0"
  },
  SnacksPickerToggle = "SnacksProfilerBadgeInfo",
  SnacksProfilerBadgeInfo = {
    bg = "#161616",
    fg = "#e0e0e0"
  },
  SnacksProfilerBadgeTrace = {
    bg = "#060606",
    fg = "#666666"
  },
  SnacksProfilerIconInfo = {
    bg = "#434343",
    fg = "#e0e0e0"
  },
  SnacksProfilerIconTrace = {
    bg = "#111111",
    fg = "#666666"
  },
  SnacksZenIcon = {
    fg = "#ffffff"
  },
  Sneak = {
    bg = "#e8e8e8",
    fg = "#1c1c1c"
  },
  SneakScope = {
    bg = "#464646"
  },
  Special = {
    fg = "#e0e0e0"
  },
  SpecialKey = {
    fg = "#666666"
  },
  SpellBad = {
    sp = "#ffffff",
    undercurl = true
  },
  SpellCap = {
    sp = "#d0d0d0",
    undercurl = true
  },
  SpellLocal = {
    sp = "#bcbcbc",
    undercurl = true
  },
  SpellRare = {
    sp = "#a8a8a8",
    undercurl = true
  },
  Statement = {
    fg = "#e8e8e8"
  },
  StatusLine = {
    bg = "#000000",
    fg = "#c0c0c0"
  },
  StatusLineNC = {
    bg = "#000000",
    fg = "#404040"
  },
  String = {
    fg = "#c8c8c8"
  },
  Substitute = {
    bg = "#f0f0f0",
    fg = "#000000"
  },
  SupermavenSuggestion = {
    fg = "#606060"
  },
  TabLine = {
    bg = "#000000",
    fg = "#404040"
  },
  TabLineFill = {
    bg = "#000000"
  },
  TabLineSel = {
    bg = "#ffffff",
    fg = "#000000"
  },
  TargetWord = {
    fg = "#e0e0e0"
  },
  TelescopeBorder = {
    bg = "#000000",
    fg = "#b3b3b3"
  },
  TelescopeNormal = {
    bg = "#000000",
    fg = "#ffffff"
  },
  TelescopePromptBorder = {
    bg = "#000000",
    fg = "#e0e0e0"
  },
  TelescopePromptTitle = {
    bg = "#000000",
    fg = "#e0e0e0"
  },
  TelescopeResultsComment = {
    fg = "#666666"
  },
  Title = {
    bold = true,
    fg = "#ffffff"
  },
  Todo = {
    bg = "#d0d0d0",
    fg = "#000000"
  },
  TreesitterContext = {
    bg = "#333333"
  },
  TroubleCount = {
    bg = "#404040",
    fg = "#e8e8e8"
  },
  TroubleNormal = {
    bg = "#000000",
    fg = "#ffffff"
  },
  TroubleText = {
    fg = "#c0c0c0"
  },
  Type = {
    fg = "#e0e0e0"
  },
  Underlined = {
    underline = true
  },
  VertSplit = {
    fg = "#000000"
  },
  VimwikiHR = {
    bg = "NONE",
    fg = "#d0d0d0"
  },
  VimwikiHeader1 = {
    bg = "NONE",
    bold = true,
    fg = "#ffffff"
  },
  VimwikiHeader2 = {
    bg = "NONE",
    bold = true,
    fg = "#d0d0d0"
  },
  VimwikiHeader3 = {
    bg = "NONE",
    bold = true,
    fg = "#c8c8c8"
  },
  VimwikiHeader4 = {
    bg = "NONE",
    bold = true,
    fg = "#a8a8a8"
  },
  VimwikiHeader5 = {
    bg = "NONE",
    bold = true,
    fg = "#e8e8e8"
  },
  VimwikiHeader6 = {
    bg = "NONE",
    bold = true,
    fg = "#ffffff"
  },
  VimwikiHeader7 = {
    bg = "NONE",
    bold = true,
    fg = "#e0e0e0"
  },
  VimwikiHeader8 = {
    bg = "NONE",
    bold = true,
    fg = "#f0f0f0"
  },
  VimwikiHeaderChar = {
    bg = "NONE",
    fg = "#d0d0d0"
  },
  VimwikiLink = {
    bg = "NONE",
    fg = "#ffffff"
  },
  VimwikiList = {
    bg = "NONE",
    fg = "#e0e0e0"
  },
  VimwikiMarkers = {
    bg = "NONE",
    fg = "#ffffff"
  },
  VimwikiTag = {
    bg = "NONE",
    fg = "#c8c8c8"
  },
  Visual = {
    bg = "#464646"
  },
  VisualNOS = {
    bg = "#464646"
  },
  WarningMsg = {
    fg = "#d0d0d0"
  },
  WhichKey = {
    fg = "#e0e0e0"
  },
  WhichKeyDesc = {
    fg = "#e8e8e8"
  },
  WhichKeyGroup = {
    fg = "#ffffff"
  },
  WhichKeyNormal = {
    bg = "#000000"
  },
  WhichKeySeparator = {
    fg = "#808080"
  },
  WhichKeyValue = {
    fg = "#909090"
  },
  Whitespace = {
    fg = "#404040"
  },
  WildMenu = {
    bg = "#464646"
  },
  WinBar = "StatusLine",
  WinBarNC = "StatusLineNC",
  WinSeparator = {
    bold = true,
    fg = "#000000"
  },
  YankyPut = "Search",
  YankyYanked = "IncSearch",
  debugBreakpoint = {
    bg = "#131313",
    fg = "#bcbcbc"
  },
  debugPC = {
    bg = "#000000"
  },
  diffAdded = {
    bg = "#242424",
    fg = "#c8c8c8"
  },
  diffChanged = {
    bg = "#080808",
    fg = "#a0a0a0"
  },
  diffFile = {
    fg = "#ffffff"
  },
  diffIndexLine = {
    fg = "#e8e8e8"
  },
  diffLine = {
    fg = "#808080"
  },
  diffNewFile = {
    bg = "#242424",
    fg = "#e0e0e0"
  },
  diffOldFile = {
    bg = "#404040",
    fg = "#e0e0e0"
  },
  diffRemoved = {
    bg = "#404040",
    fg = "#f0f0f0"
  },
  dosIniLabel = "@property",
  healthError = {
    fg = "#ffffff"
  },
  healthSuccess = {
    fg = "#d8d8d8"
  },
  healthWarning = {
    fg = "#d0d0d0"
  },
  helpCommand = {
    bg = "#606060",
    fg = "#ffffff"
  },
  helpExample = {
    fg = "#808080"
  },
  htmlH1 = {
    bold = true,
    fg = "#e8e8e8"
  },
  htmlH2 = {
    bold = true,
    fg = "#ffffff"
  },
  illuminatedCurWord = {
    bg = "#404040"
  },
  illuminatedWord = {
    bg = "#404040"
  },
  lCursor = {
    bg = "#ffffff",
    fg = "#000000"
  },
  qfFileName = {
    fg = "#ffffff"
  },
  qfLineNr = {
    fg = "#909090"
  }
}
