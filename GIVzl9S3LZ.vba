Sub FormatSheet()
    Dim ws As Worksheet
    Set ws = ActiveSheet

    ' Make the first row bold
    ws.Rows(1).Font.Bold = True

    ' Auto-fit columns
    ws.Columns.AutoFit

    ' Add background color to header row
    ws.Rows(1).Interior.Color = RGB(200, 200, 200)

End Sub