-- Abbreviations used in this article and the LuaSnip docs
local ls = require("luasnip")
local s = ls.snippet
local sn = ls.snippet_node
local t = ls.text_node
local i = ls.insert_node
local f = ls.function_node
local d = ls.dynamic_node
local fmt = require("luasnip.extras.fmt").fmt
local fmta = require("luasnip.extras.fmt").fmta
local rep = require("luasnip.extras").rep

vim.notify("✅ cpp snippets berhasil terload", vim.log.levels.INFO)

-- return {
--   -- Example: how to set snippet parameters
--   require("luasnip").snippet(
--     { -- Table 1: snippet parameters
--       trig="hi",
--       dscr="An autotriggering snippet that expands 'hi' into 'Hello, world!'",
--       regTrig=false,
--       priority=100,
--       snippetType="autosnippet"
--     },
--     { -- Table 2: snippet nodes (don't worry about this for now---we'll cover nodes shortly)
--       t("Hello, world!"), -- A single text node
--     }
--     -- Table 3, the advanced snippet options, is left blank.
--   ),
-- }

-- :lua require("luasnip.loaders.from_lua").lazy_load({ paths = vim.fn.stdpath("config") .. "/snippets" })

-- Fungsi untuk waktu lengkap (tanggal + jam)
local datetime = function()
  return os.date("%Y-%m-%d %H:%M")
end
-- Fungsi untuk nama file
local filename = function()
  return vim.fn.expand("%:t")
end

return {

  s(
    "cppfor",
    fmt(
      [[
        for (int {} = {}; {} {}; {}) {{
            {}
        }}
      ]],
      {
        i(1, "i"),
        i(2, "0"),
        rep(1),
        i(3, "< n"),
        i(4, "++" .. "i"),
        i(5, "// Write your code here"),
      }
    )
  ),

  s(
    "cppwhile",
    fmt(
      [[
        while ({}) {{
            {}
        }}
      ]],
      { i(1, "condition"), i(2, "// Write your code here") }
    )
  ),

  s(
    "cppif",
    fmt(
      [[
        if ({}) {{
            {}
        }}
      ]],
      { i(1, "condition"), i(2, "// Write your code here") }
    )
  ),

  s(
    "cppelse",
    fmt(
      [[
        else {{
            {}
        }}
      ]],
      { i(1, "// Write your code here") }
    )
  ),

  s(
    "cppelseif",
    fmt(
      [[
        else if ({}) {{
            {}
        }}
      ]],
      { i(1, "condition"), i(2, "// Write your code here") }
    )
  ),

  s(
    "cppswitch",
    fmt(
      [[
        switch ({}) {{
            case {}:
                {};
                break;
            default:
                {};
        }}
      ]],
      {
        i(1, "variable"),
        i(2, "value"),
        i(3, "// Write your code here"),
        i(4, "// Write your code here"),
      }
    )
  ),

  s(
    "cppclass",
    fmt(
      [[
        class {} {{
          public:
              {}
        }};
      ]],
      { i(1, "name"), i(2, "code") }
    )
  ),



-- 2 |>>> MAIN & SUPPORT >>>
  s(
    "cppmain",
    fmt(
      [[
        auto main() -> int {{
            {}
            return 0;
        }}
      ]],
      { i(1, "// Write your code here") }
    )
  ),

  s(
    "cppsolve",
    fmt([[
  class Solution {{
    public:
    static void solve() {{
        {}
    }}
  }};

  auto main() -> int {{
      ios_base::sync_with_stdio(false);
      cin.tie(nullptr);
      cout.tie(nullptr);
      int t = 0;
      cin >> t;
      while((t--) != 0) {{
          Solution::solve();
      }}
      return 0;
  }}
  ]], { i(1, "// your code") })
  ),

  s(
    "cppfastio",
    t({
      "inline void fastio(){",
      "   ios_base::sync_with_stdio(false);",
      "   cin.tie(nullptr);",
      "   cout.tie(nullptr);",
      "}",
    })
  ),

  s("cpplib", fmt([[#include<{}>]], { i(1, "//library") })),

  s("cppcall", t("#include<bits/stdc++.h>")),

  s("cppusing", t("using namespace std;")),

  s("cppout", fmt([[cout << {} << '\n';]], { i(1) })),

  s("cppin", fmt([[cin >> {};]], { i(1) })),

  s(
    "cppvfunc",
    fmt(
      [[
        void {}({}) {{
            {}
        }}
      ]],
      { i(1, "functionName"), i(2, "parameters"), i(3, "// Write your code here") }
    )
  ),

  s(
    "cpprfunc",
    fmt(
      [[
        auto {}({}) -> {} {{
            {}
            return {};
        }}
      ]],
      { i(1, "functionName"), i(2, "parameters"), i(3, "return type") , i(4, "// Write your code here"), i(5, "val") }
    )
  ),

  s(
    "cppstruct",
    fmt(
      [[
        struct {}{{
          {}
        }};
      ]],
      {i(1, "struct name"), i(2, "// code here")}
    )
  ),
  -- <<< MAIN & SUPPORT <<<| 2 



  -- 3 |>>> TEMPLATE ALL & HEADER >>> 
  s(
    "cppsimple",
    fmt([[
      #include <iostream>
      using namespace std;
      
      class Solution {{
      public:
        static void solve(){{
          {}
        }}
      }};
      
      auto main() -> int {{
        ios_base::sync_with_stdio(false);
        cin.tie(nullptr);
        int t = 0;
        cin >> t;
        while((t--) != 0){{
          Solution::solve();
        }}
        return 0;
      }}
    ]], { i(1, "// your solution!")})
  ),

  s(
    "headerone",
      t({
        "#include <iostream>",
        "using namespace std;",
      })
  ),

  s(
    "headertwo",
      t({
        "#include <iostream>",
        "#include <vector>",
        "#include <climits>",
        "#include <algorithm>",
        "#include <ranges>",
        "#include <unordered_map>",
        "#include <map>",
        "#include <cmath>",
        "#include <numeric>",
        "#include <string>",
        "#include <sstream>",
        "#include <cctype>",
        "#include <iomanip>",
        "#include <set>",
        "using namespace std;",
      })
  ),

  s(
    "headerthree",
    t({
      "#include <iostream>",
      "#include <vector>",
      "#include <array>",
      "#include <deque>",
      "#include <queue>",
      "#include <stack>",
      "#include <set>",
      "#include <map>",
      "#include <unordered_map>",
      "#include <unordered_set>",
      "#include <algorithm>",
      "#include <ranges>",
      "#include <numeric>",
      "#include <string>",
      "#include <sstream>",
      "#include <iomanip>",
      "#include <cctype>",
      "#include <cmath>",
      "#include <complex>",
      "#include <tuple>",
      "#include <optional>",
      "#include <variant>",
      "#include <bitset>",
      "#include <chrono>",
      "#include <random>",
      "#include <limits>",
      "#include <functional>",
      "#include <cassert>",
      "#include <climits>",
      "#include <cfloat>",
      "using namespace std;",
      "",
    })
  ),
  -- <<< TEMPLATE ALL & HEADER <<<| 3



  -- 4 |>>> MACRO >>>
  s(
    "macro",
    t({
      "#define fixed(x) fixed << setprecision(x)",
      "#define all(x) (x).begin(), (x).end()",
      "#define rall(x) (x).rbegin(), (x).rend()",
      "#define pb push_back",
      "#define sz(x) int((x).size())",
      "#define read(a) for (auto &x : a) cin >> x",
      "#define fi first",
      "#define se second",
      "using LL = long long;",
      "using ULL = unsigned long long;",
      "using LD = long double;",
      "using VVI = vector<vector<int>>;",
      "using VI = vector<int>;",
      "using VB = vector<bool>;",
      "constexpr int INF = 1e9;",
      "constexpr int NINF = -1e9;",
      "constexpr double EPS = 1e-9;",
      "constexpr LL LINF = 1e18;",
      "constexpr LL NLINF = -1e18;",
      "constexpr LD LEPS = 1e-18;",
      "",
    })
  ),

  s(
    "macrominmax",
    fmt([[
      auto chmin(auto &a, const auto &b) -> bool {{
          if (b < a) {{ a = b; return true; }}
          return false;
      }}

      auto chmax(auto &a, const auto &b) -> bool {{
          if (b > a) {{ a = b; return true; }}
          return false;
      }}
    ]], {})
  ),
  -- <<< MACRO <<<| 4



  -- 5 |>>> DEBUGER & TESTER >>>
  s(
    "printc",
    t({
      "template <typename Container>",
      "void print(const Container &c, const string &sep = \" \", const string &end = \"\\n\") {",
      "    bool first = true;",
      "    for (auto &x : c) {",
      "        if (!first) cout << sep;",
      "        cout << x;",
      "        first = false;",
      "    }",
      "    cout << end;",
      "}",
    })
  ),

  s(
    "print2d",
    t({
      "template <typename Container2D>",
      "void print2D(const Container2D &grid, const string &sep = \" \", const string &endRow = \"\\n\") {",
      "    for (auto &row : grid) {",
      "        print(row, sep, endRow);",
      "    }",
      "}",
    })
  ),

  s(
    "printp",
    t({
      "template <typename PairContainer>",
      "void printPairVec(const PairContainer &c, const string &sep = \" \", const string &end = \"\\n\") {",
      "    bool first = true;",
      "    for (auto &p : c) {",
      "        if (!first) cout << sep;",
      "        cout << \"(\" << p.first << \", \" << p.second << \")\";",
      "        first = false;",
      "    }",
      "    cout << end;",
      "}",
    })
  ),

  s("debugvar", fmt([[cout << "\nVar debug: " << {} << '\n';]], { i(1, "variable") })),

  s(
    "debugarr",
    fmt([[
      cout << "\nArr debug: ";
      for (const auto& x : {}) {{
          cout << x << " ";
      }}
      cout << '\n';
    ]], { i(1, "array") })
  ),

  s("passtest", {
      t('cout << "CHECKPOINT REACHED -> '),
      i(1, "SIGN!"), -- tampilan default = SIGN!
      t('\\n";')
  }),
  -- <<< DEBUGGER & TESTER <<<| 5



  -- 6 |>>> PROFIL & BRANDING >>>
  s("cpprofil", {
    t({ "/*" }),
    t({ "", "Author  : Riveris" }),
    t({ "", "Date    : " }),
    f(datetime), 
    t({ "", "Problem : " }),
    i(1, "Platform"), t(" | "), i(2, "Kode"), t(" - "), i(3, "Judul-Soal"),
    t({ "", "*/" }),
  }),
  -- <<< PROFIL & BRANDING <<<| 6
}