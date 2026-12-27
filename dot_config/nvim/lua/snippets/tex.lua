local ls = require("luasnip")
local s = ls.snippet
local sn = ls.snippet_node
local t = ls.text_node
local i = ls.insert_node
local f = ls.function_node
local fmt = require("luasnip.extras.fmt").fmta

local function math()
  return vim.fn["vimtex#syntax#in_mathzone"]() == 1
end

local function not_math()
  return not math()
end

local function autosnip(trigger, nodes, condition)
  return s(
    {
      trig = trigger,
      snippetType = "autosnippet",
      wordTrig = true,
    },
    nodes,
    {
      condition = condition,
    }
  )
end

return {
  autosnip("ff", fmt([[\frac{<>}{<>}]], { i(1, "a"), i(2, "b") }), math),

  autosnip("sq", fmt([[\sqrt{<>}]], { i(1, "x") }), math),

  autosnip(
    "sum",
    fmt([[\sum_{<>}^{<>} <>]], {
      i(1, "i=1"),
      i(2, "n"),
      i(3, "a_i"),
    }),
    math
  ),

  autosnip(
    "int",
    fmt([[\int_{<>}^{<>} <> \, d<>]], {
      i(1, "a"),
      i(2, "b"),
      i(3, "f(x)"),
      i(4, "x"),
    }),
    math
  ),

  autosnip("alpha", t("\\alpha"), math),
  autosnip("beta", t("\\beta"), math),
  autosnip("gamma", t("\\gamma"), math),
  autosnip("theta", t("\\theta"), math),
  autosnip("lambda", t("\\lambda"), math),
  autosnip("pi", t("\\pi"), math),
  autosnip("omega", t("\\omega"), math),

  autosnip(
    "dm",
    fmt(
      [[
    \[
      <>
    \]
    ]],
      { i(1) }
    ),
    not_math
  ),

  s(
    "beg",
    fmt(
      [[
    \begin{<>}
      <>
    \end{<>}
    ]],
      {
        i(1, "align"),
        i(2),
        f(function(args)
          return args[1][1]
        end, { 1 }),
      }
    )
  ),
}
