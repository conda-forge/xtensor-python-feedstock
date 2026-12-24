cmake -G "NMake Makefiles" %CMAKE_ARGS% ^
      -D BUILD_TESTS=OFF ^
      -D CMAKE_INSTALL_PREFIX=%LIBRARY_PREFIX% ^
      -D Python3_EXECUTABLE="%PYTHON%" ^
      -D PYTHON_EXECUTABLE="%PYTHON%" ^
      %SRC_DIR%
if errorlevel 1 exit 1

nmake
if errorlevel 1 exit 1

nmake install
if errorlevel 1 exit 1
