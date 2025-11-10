print("Enter elements of Matrix A (2x2):")
a = int(input("A[0][0]: "))
b = int(input("A[0][1]: "))
c = int(input("A[1][0]: "))
d = int(input("A[1][1]: "))

print("\nEnter elements of Matrix B (2x2):")
e = int(input("B[0][0]: "))
f = int(input("B[0][1]: "))
g = int(input("B[1][0]: "))
h = int(input("B[1][1]: "))

p1 = a * (f - h)
p2 = (a + b) * h
p3 = (c + d) * e
p4 = d * (g - e)
p5 = (a + d) * (e + h)
p6 = (b - d) * (g + h)
p7 = (a - c) * (e + f)

c00 = p5 + p4 - p2 + p6
c01 = p1 + p2
c10 = p3 + p4
c11 = p1 + p5 - p3 - p7

print("\nResult of Strassen's Multiplication:")
print(f"[{c00}, {c01}]")
print(f"[{c10}, {c11}]")
