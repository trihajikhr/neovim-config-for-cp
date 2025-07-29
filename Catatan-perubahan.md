# Catatan Perubahan

## Alpha-nvim potensi Error!
Ketika menggunakan Alpha-nvim, terdapat error pada plugins **snacks_picker**, ada di path:
```bash
C:\Users\ASUS\AppData\Local\nvim-data\lazy\LazyVim\lua\lazyvim\plugins\extras\editor\snacks_picker.lua
```

Kesalahan berbunyi seperti ini:
```bash
Failed to run config for alpha-nvim

...yVim/lua/lazyvim/plugins/extras/editor/snacks_picker.lua:174: attempt to call field 'button' (a nil value)

# stacktrace:
  - LazyVim\lua\lazyvim\plugins\extras\editor\snacks_picker.lua:174 _in_ **values**
```

Karena sulit diatasi, akhirnya dibuka file asli dari `snacks_picker.lua`, dan langsung dikomentari saja bagian kode yang problematik, tepatnya dibaris 174, atau table yang ini:

```lua
  -- KOMENTARI BAGIAN INI UNTUK MEMASTIKAN ALPHA-NVIM BEKERJA!
  {
    "goolord/alpha-nvim",
    optional = true,
    opts = function(_, dashboard)
      local button = dashboard.button("p", " " .. " Projects", [[<cmd> lua Snacks.picker.projects() <cr>]])
      button.opts.hl = "AlphaButtons"
      button.opts.hl_shortcut = "AlphaShortcut"
      table.insert(dashboard.section.buttons.val, 4, button)
    end,
  },
```

Bagian itu dikomentari untuk sementara, sehingga tidak menimbulkan error ketika menggunakan dasboard Alpha-nvim. Namun solusi ini hanya bertahan sementara, karena ketika kita melakukan `:Lazy update` atau `:Lazy sync`, maka komnetar pada program tersebut akan langsung hilang tertimpa pada file original repository LazyVim yang kita pull.

Untuk sementara, gunakan cara manuali ini! Dan cari tahu cara mengatasinya!