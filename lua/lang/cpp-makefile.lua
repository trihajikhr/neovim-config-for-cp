-- lua/lang/cpp_make.lua
-- File ini khusus untuk keymap yang memanggil Makefile secara dinamis
-- Telah diperbaiki agar kompatibel dengan subfolder dan Windows

vim.api.nvim_create_autocmd("FileType", {
  pattern = "cpp",
  callback = function()

    -- Fungsi utilitas untuk membersihkan spasi di awal/akhir string
    local function trim_path(path)
      return path:gsub("^%s+", ""):gsub("%s+$", "")
    end

    -- Deteksi OS dan set pemisah path
    local is_windows = vim.loop.os_uname().version:match("Windows")
    local path_sep = is_windows and "\\" or "/"

    -- Fungsi pembantu (helper) untuk menjalankan make command di terminal baru.
    local function run_make_in_terminal(target, extra_make_args)
      vim.cmd("w") -- Simpan file saat ini
      -- Dapatkan jalur lengkap file, bukan hanya nama filenya
      local filename_with_full_path = trim_path(vim.fn.expand("%:p"))
      local file_dir = trim_path(vim.fn.expand("%:p:h"))

      -- Coba cari Makefile di direktori file atau di root proyek
      local makefile_path = file_dir .. path_sep .. "Makefile"
      local current_working_dir = file_dir -- Default ke direktori file

      if vim.fn.filereadable(makefile_path) == 0 then
        -- Jika tidak ada di direktori file, coba di root proyek
        local project_root = trim_path(vim.fn.getcwd())
        makefile_path = project_root .. path_sep .. "Makefile"
        if vim.fn.filereadable(makefile_path) == 0 then
          vim.notify("❌ Makefile tidak ditemukan di direktori file atau root proyek!", vim.log.levels.ERROR)
          return
        end
        current_working_dir = project_root -- Ubah direktori kerja ke root proyek
      end

      -- Perintah make: cd ke direktori kerja, lalu panggil make dengan SRC dan OUTPUT_DIR
      -- Ini adalah perubahan krusial untuk memastikan file build diletakkan di tempat yang benar
      local make_command_string = string.format('pushd "%s" && make -f "%s" SRC="%s" OUTPUT_DIR="%s" %s %s && popd',
        current_working_dir,
        makefile_path,
        filename_with_full_path,
        file_dir, -- Mengirim direktori output
        target,
        extra_make_args or ""
      )

      vim.cmd(string.format('belowright split | terminal %s', make_command_string))
    end

    -- === Keymap untuk kompilasi (default make) ===
    vim.keymap.set("n", "<leader>dm", function()
      run_make_in_terminal("all", "")
    end, { buffer = true, noremap = true, silent = true, desc = "Makefile: Compile with Debug Flags" })

    -- === Keymap untuk menjalankan program ===
    vim.keymap.set("n", "<leader>dR", function()
      run_make_in_terminal("run", "")
    end, { buffer = true, noremap = true, silent = true, desc = "Makefile: Run Program" })

    -- === Keymap untuk membersihkan file build ===
    vim.keymap.set("n", "<leader>ds", function()
      run_make_in_terminal("clean", "")
    end, { buffer = true, noremap = true, silent = true, desc = "Makefile: Clean Build Files" })

    -- === Keymap untuk menjalankan program tanpa build ulang ===
  vim.keymap.set("n", "<leader>da", function()
    run_make_in_terminal("run-only", "")
  end, { buffer = true, noremap = true, silent = true, desc = "Makefile: Run Existing Binary" })


  end,
})
