# Makefile (Final - Output rapi dan clean file debug)

CXX 		:= clang-cl
CXXFLAGS 	:= /Zi /W4 /std:c++20
LDFLAGS     ?=

SRC         ?= main.cpp
SRC_DIR     := $(dir $(SRC))
BIN_NAME    := $(basename $(notdir $(SRC)))

OUT_EXE    := $(SRC_DIR)$(BIN_NAME).exe
PDB_FILE   := $(SRC_DIR)$(BIN_NAME).pdb
ILK_FILE   := $(SRC_DIR)$(BIN_NAME).ilk

.PHONY: all run run-only clean

all:
	@echo "Compiler: $(CXX)"
	@echo "[O] Compiling: $(SRC)"
	$(CXX) $(CXXFLAGS) "$(SRC)" -o "$(OUT_EXE)" $(LDFLAGS)
	@echo "[V] Build complete: $(OUT_EXE)"


run: all
	@echo "[R] Running: $(OUT_EXE)"
	@$(OUT_EXE)

run-only:
	@echo "[R] Running: $(OUT_EXE)"
	@$(OUT_EXE)

clean:
	@echo "[S] Cleaning build files..."
	powershell -Command "Remove-Item -Force -ErrorAction SilentlyContinue '$(OUT_EXE)', '$(PDB_FILE)', '$(ILK_FILE)'"
	@echo "[V] Clean complete"