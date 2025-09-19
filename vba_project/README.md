# Excel Sheet Formatter VBA Macro

This project contains a VBA macro that formats an Excel sheet with common formatting options.

## How to use:

1. Open Excel
2. Press Alt + F11 to open the VBA editor
3. Insert a new module (Right-click on VBAProject > Insert > Module)
4. Copy and paste the code from `format_macro.vba` into the module
5. Close the VBA editor
6. Run the macro by pressing Alt + F8, selecting "FormatExcelSheet", and clicking "Run"

## What the macro does:

- Formats header row with bold font, larger size, and gray background
- Adds borders to all cells in the data range
- Auto-fits columns for better visibility
- Centers alignment for all cells
- Adds a title row at the top
- Shows a completion message when finished

## File contents:

- `format_macro.vba`: Contains the VBA macro code