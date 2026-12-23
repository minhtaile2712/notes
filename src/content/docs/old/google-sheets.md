---
title: google-sheets
---

# Google Sheets

In your sheet, go to Extensions → Apps Script

```js
function onEdit(e) {
  const SHEET_NAME = 'Sheet1'; // <-- change to your tab's name
  const TRACK_COL = 3; // column C
  const ADDED_COL = 1; // column A
  const MODIFIED_COL = 2; // column B
  const HEADER_ROWS = 1;

  const range = e.range;
  const sheet = range.getSheet();

  if (sheet.getName() !== SHEET_NAME) return;
  if (TRACK_COL < range.getColumn() || TRACK_COL > range.getLastColumn()) return;

  const now = new Date();
  const firstRow = Math.max(range.getRow(), HEADER_ROWS + 1);
  const lastRow = range.getLastRow();

  for (let row = firstRow; row <= lastRow; row++) {
    const value = sheet.getRange(row, TRACK_COL).getValue();
    const addedCell = sheet.getRange(row, ADDED_COL);
    const modifiedCell = sheet.getRange(row, MODIFIED_COL);

    if (value === '') {
      // Content deleted -> treat the record as removed
      addedCell.clearContent();
      modifiedCell.clearContent();
    } else if (addedCell.isBlank()) {
      // New record
      addedCell.setValue(now);
    } else {
      // Existing record changed
      modifiedCell.setValue(now);
    }
  }
}
```

Turn on File → Settings → Calculation → Iterative calculation → On. Then in A2:

`=IF(C2="", "", IF(A2="", NOW(), A2))`

How to set it up:
Select the column (or range of cells) where you want the date picker.

Click Data in the top menu, then select Data validation.

In the sidebar that appears, click + Add rule.

Under Criteria, select Is valid date.

Click Done.

How to use it:
Double-click any cell in that column to open an interactive calendar widget.

Select a date from the calendar.

To add the time portion, double-click to pick the date, then type a space and the time (e.g., 14:30 or 2:30 PM) right after the date.

In your Google Sheet, click Extensions > Apps Script.

```js
function onEdit(e) {
  var range = e.range;
  var sheet = range.getSheet();

  // Set your Target Sheet Name (e.g., "Sheet1")
  var sheetName = 'Sheet1';

  // Column where you enter new data (e.g., Column 2 for Column B)
  var watchColumn = 2;

  // Column where the Timestamp should go (e.g., Column 1 for Column A)
  var timestampColumn = 1;

  if (sheet.getName() === sheetName && range.getColumn() === watchColumn) {
    var timestampCell = sheet.getRange(range.getRow(), timestampColumn);

    // Only add a timestamp if the target cell is currently blank
    if (range.getValue() !== '' && timestampCell.getValue() === '') {
      timestampCell.setValue(new Date());
    }
  }
}
```

Step 1: Enable Iterative Calculation
Go to File > Settings > Calculation.

Turn Iterative calculation to ON.

Set Max number of iterations to 1.

Click Save settings.

Step 2: Add the Formula
Assuming:

Your Data Column is B (starting at B2).

Your Timestamp Column is A (starting at A2).

In cell A2, enter the following formula and drag it down:
`=IF(B2="", "", IF(A2="", NOW(), A2))`
