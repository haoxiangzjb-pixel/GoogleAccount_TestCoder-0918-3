Sub FormatExcelSheet()
    ' Declare variables
    Dim ws As Worksheet
    Set ws = ActiveSheet
    
    ' Format the header row
    With ws.Range("A1:E1")
        .Font.Bold = True
        .Font.Size = 12
        .Interior.Color = RGB(180, 180, 180)
        .Borders.LineStyle = xlContinuous
    End With
    
    ' Format data area
    With ws.Range("A2:E100")
        .Borders.LineStyle = xlContinuous
        .HorizontalAlignment = xlCenter
    End With
    
    ' Auto-fit columns
    ws.Columns("A:E").AutoFit
    
    ' Add title
    ws.Range("A1").Value = "Sample Data"
    
    ' Add sample data
    ws.Range("A2").Value = "Name"
    ws.Range("B2").Value = "Age"
    ws.Range("C2").Value = "Department"
    ws.Range("D2").Value = "Salary"
    ws.Range("E2").Value = "Join Date"
    
    ' Add sample rows
    ws.Range("A3").Value = "John Smith"
    ws.Range("B3").Value = 35
    ws.Range("C3").Value = "Marketing"
    ws.Range("D3").Value = 50000
    ws.Range("E3").Value = "1/15/2020"
    
    ws.Range("A4").Value = "Jane Doe"
    ws.Range("B4").Value = 28
    ws.Range("C4").Value = "Engineering"
    ws.Range("D4").Value = 75000
    ws.Range("E4").Value = "6/1/2019"
    
    MsgBox "Sheet formatting complete!"
End Sub