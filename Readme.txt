================================================================================
  FCALT - Console Calculator
  Version 1.0
  Developer: ExEintel
================================================================================

DESCRIPTION
--------------------------------------------------------------------------------
FCALT is a simple console-based calculator written in Fortran.
It supports basic arithmetic operations: addition, subtraction,
multiplication, division, and exponentiation.

SYSTEM REQUIREMENTS
--------------------------------------------------------------------------------
- Windows / Linux / macOS
- Fortran compiler (gfortran recommended, part of MinGW GCC)

BUILD INSTRUCTIONS
--------------------------------------------------------------------------------
Using gfortran (MinGW GCC):

  gfortran -o fcalt.exe main.f

Run the resulting fcalt.exe from the command line.

USAGE
--------------------------------------------------------------------------------
1. Launch fcalt.exe
2. Select an operation from the menu (1-6)
3. Enter two numbers when prompted
4. View the result
5. Repeat or choose 6 to exit

OPERATIONS
--------------------------------------------------------------------------------
  1. Add (+)          - a + b
  2. Subtract (-)     - a - b
  3. Multiply (*)     - a * b
  4. Divide (/)       - a / b (division by zero is handled)
  5. Power (^)        - a ** b
  6. Exit

FILE STRUCTURE
--------------------------------------------------------------------------------
  fcalt.exe   - Compiled executable
  Readme.txt  - This documentation file
  main.f      - Fortran source code

NOTES
--------------------------------------------------------------------------------
- All numeric input and output uses real numbers.
- Division by zero triggers an error message instead of crashing.
- Invalid input (non-numeric) is detected and prompts the user again.

CHANGELOG
--------------------------------------------------------------------------------
  v1.0 - Initial release.

================================================================================
