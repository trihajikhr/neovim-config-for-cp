-- bootstrap lazy.nvim, LazyVim and your plugins
require("config.lazy")

-- konfigurasi kompiler dinamis, bisa menangani banyak path, dan sudah dioptimalkan
require("lang.cpp-config-dinamis")

-- memanggil konfigurasi dari folder customs
require("customs.callback")