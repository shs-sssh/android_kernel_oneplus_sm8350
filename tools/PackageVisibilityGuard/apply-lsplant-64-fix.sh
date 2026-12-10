#!/usr/bin/env bash
set -euo pipefail
PROJECT_DIR="${1:?Usage: apply-lsplant-64-fix.sh <PackageVisibilityGuard-src>}"

python3 - "$PROJECT_DIR" <<'PY'
from pathlib import Path
import sys

root = Path(sys.argv[1])
cmake_file = root / "helper/src/main/cpp/CMakeLists.txt"
cpp_file = root / "helper/src/main/cpp/visibilityguard.cpp"
cmake = cmake_file.read_text()
cpp = cpp_file.read_text()

old = '''get_property(LSPLANT_INCLUDE TARGET lsplant::lsplant PROPERTY INTERFACE_INCLUDE_DIRECTORIES)
file(GLOB_RECURSE LSPLANT_MODULES "${LSPLANT_INCLUDE}/*.ixx")
target_sources(lsplant::lsplant INTERFACE
    FILE_SET CXX_MODULES BASE_DIRS ${LSPLANT_INCLUDE} FILES ${LSPLANT_MODULES})
set_target_properties(lsplant::lsplant PROPERTIES
    IMPORTED_CXX_MODULES_COMPILE_FEATURES "cxx_std_23"
    IMPORTED_CXX_MODULES_INCLUDE_DIRECTORIES "${LSPLANT_INCLUDE}")
'''
if cmake.count(old) != 1:
    raise SystemExit("Expected one LSPlant C++ module injection block; refusing unsafe patch")
cmake = cmake.replace(old, "")
cmake = "\\n".join(line for line in cmake.splitlines() if line.strip() != "set_target_properties(visibilityguard PROPERTIES CXX_SCAN_FOR_MODULES ON)") + "\\n"
if "CXX_SCAN_FOR_MODULES" in cmake or "LSPLANT_MODULES" in cmake:
    raise SystemExit("LSPlant C++ module configuration remains after patch")

if cpp.count("import lsplant;") != 1:
    raise SystemExit("Expected one 'import lsplant;' statement; refusing unsafe patch")
cpp = cpp.replace("import lsplant;", "#include <lsplant.hpp>")
if "import lsplant;" in cpp:
    raise SystemExit("C++ module import remains after patch")

cmake_file.write_text(cmake)
cpp_file.write_text(cpp)
print("Applied LSPlant 6.4 header-based integration fix.")
PY
