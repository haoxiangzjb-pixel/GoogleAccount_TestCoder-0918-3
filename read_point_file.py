import struct
import glob

# Find the point file
point_files = glob.glob('/workspace/point_*.dat')
if point_files:
    filename = point_files[0]
    print(f"Reading point data from: {filename}")
    
    # Read the file
    with open(filename, 'rb') as f:
        data = f.read()
    
    # Unpack the data as two 32-bit floats
    x, y = struct.unpack('ff', data)
    
    print(f"Point coordinates: x={x}, y={y}")
else:
    print("No point file found")