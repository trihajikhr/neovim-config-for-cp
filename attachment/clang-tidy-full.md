Checks: >
  clang-analyzer-*,
  modernize-*,
  performance-*,
  bugprone-*,
  misc-*,
  cppcoreguidelines-*,
  readability-*,


# --- CP based --- 
# clang-analyzer-*,
# modernize-*,
# performance-*,
# bugprone-*,
# misc-*,

# --- Optional param (toggle param) -- #
# abseil-*,
# altera-*,
# android-*,
# boost-*,
# cert-*,
# concurrency-*,
# cppcoreguidelines-*,
# darwin-*,
# fuchsia-*,
# google-*,
# hicpp-*,
# linuxkernel-*,
# llvm-*,
# llvmlibc-*,
# mpi-*,
# objc-*,
# openmp-*,
# portability-*,
# readability-*,
# zircon-*,

WarningsAsErrors: '*'
# '*' artinya menyalakan semua error yang ada, kosongkan dengan
# '' jika ingin tidak terlalu berisik, tapi tetap tergantung selera 
# Nonaktifkan linter dengan komentar //NOLINT

ExtraArgs: ['-std=c++23']

# NONAKTIFKAN OPSI INI JIKA INGIN MENGGUNAKAN SETTING BAWAAN!
# ATAU BEBERAPA LINT akan MENJADI TIDAK BEKERJA!!!!
# CheckOptions:
# contoh param untuk eksperiman
# - { key: readability-identifier-naming.VariableMinLength, value: 3 }
# - { key: modernize-loop-convert.MinConfidence, value: reasonable }