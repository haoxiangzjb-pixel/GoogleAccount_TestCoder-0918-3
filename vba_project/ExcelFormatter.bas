Attribute VB_Name = "ExcelFormatter"
Sub FormatExcelSheet()

    ' Declare variables for the worksheet and range
    Dim ws As Worksheet
    Dim dataRange As Range

    ' Set the active sheet or a specific sheet to a variable
    ' This example uses the currently active sheet
    Set ws = ActiveSheet

    ' Define the range to format, for example, A1 to D10
    ' You can modify this range as needed
    Set dataRange = ws.Range("A1:D10")

    ' Format the header row (Row 1)
    With ws.Rows(1)
        .Font.Bold = True
        .Interior.Color = RGB(200, 200, 200) ' Light grey background
        .HorizontalAlignment = xlCenter
    End With

    ' Auto-fit the columns within the defined range
    dataRange.Columns.AutoFit

    ' Add borders to the defined range
    With dataRange.Borders
        .LineStyle = xlContinuous
        .Weight = xlThin
        .ColorIndex = 1 ' Black color
    End With

    ' Format the last column (D) as currency
    ' Assumes column D is the 4th column
    ws.Columns(4).NumberFormat = "$#,##0.00"

    MsgBox "Excel sheet formatting complete!"

End Sub