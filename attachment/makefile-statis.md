CXX       = clang++
CXXFLAGS  = -g

SRC    = code.cpp
TARGET = code.exe

.PHONY: all run clean

all: $(TARGET)

# Compile code.cpp → code.exe (named 'code')
$(TARGET): $(SRC)
	$(CXX) $(CXXFLAGS) $< -o $@

# Jalankan executable
run: $(TARGET)
	@echo [*] Checking if $(TARGET) is running...
	-tasklist | findstr /I $(TARGET) >nul && taskkill /f /im $(TARGET) >nul 2>&1 || echo [Zz] No running process.
	@echo [>]  Running $(TARGET)...
	./$(TARGET)

# Bersihkan hasil build
clean:
	-taskkill /f /im $(TARGET) >nul 2>&1
	if exist $(TARGET) del /q $(TARGET)
	if exist code.pdb del /q code.pdb
	if exist code.ilk del /q code.ilk
	if exist code del /q code
