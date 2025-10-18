import random
import string
import os

def generate_random_filename(extension=".bas"):
    """Generate a random filename with the specified extension."""
    letters = string.ascii_lowercase + string.digits
    random_name = ''.join(random.choice(letters) for i in range(10))
    return random_name + extension

def create_vba_sum_function_file():
    """Create a VBA function file with a random name."""
    # VBA function code
    vba_code = '''' VBA function to calculate the sum of cells
Function SumCells(rng As Range) As Double
    Dim cell As Range
    Dim total As Double
    
    total = 0
    
    For Each cell In rng
        If IsNumeric(cell.Value) Then
            total = total + cell.Value
        End If
    Next cell
    
    SumCells = total
End Function

' Alternative function that accepts multiple ranges
Function SumMultipleRanges(ParamArray ranges() As Variant) As Double
    Dim i As Integer
    Dim rng As Range
    Dim cell As Range
    Dim total As Double
    
    total = 0
    
    For i = LBound(ranges) To UBound(ranges)
        If TypeName(ranges(i)) = "Range" Then
            Set rng = ranges(i)
            For Each cell In rng
                If IsNumeric(cell.Value) Then
                    total = total + cell.Value
                End If
            Next cell
        End If
    Next i
    
    SumMultipleRanges = total
End Function'''

    # Generate random filename
    random_filename = generate_random_filename(".bas")
    
    # Write the VBA code to the file
    with open(random_filename, 'w') as file:
        file.write(vba_code)
    
    print(f"VBA function saved to file: {random_filename}")
    return random_filename

if __name__ == "__main__":
    create_vba_sum_function_file()