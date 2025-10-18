import struct
import random
import string

# Define point structure (2 floats, x and y coordinates)
point_data = (3.5, 7.2)  # Example point coordinates

# Generate random filename
random_name = 'point_' + ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.dat'

# Pack the point data as two 32-bit floats (same as f32 in Zig)
packed_data = struct.pack('ff', point_data[0], point_data[1])

# Write the packed data to the file
with open(random_name, 'wb') as f:
    f.write(packed_data)

print(f"Point saved to file: {random_name}")
print(f"Point coordinates: x={point_data[0]}, y={point_data[1]}")