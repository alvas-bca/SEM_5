md <- data.frame(
  ItemCode = c(1001, 1002, 1003, 1004, 1005),
  ItemCategory = c("Electronics", "Desktop_Supplies", "Office_Supplies", "USB", "CD_Drive"),
  ItemPrice = c(700, 350, 400, 800, 600)
)

print("Original Data Frame:")
print(md)

print("a. Items with price >= 350:")
print(subset(md, ItemPrice >= 350))

print("b. Items belonging to 'Office_Supplies' or 'Desktop_Supplies':")
print(subset(md, ItemCategory == "Desktop_Supplies" | ItemCategory == "Office_Supplies"))

print("c. Items with price between 300 and 700:")
print(subset(md, ItemPrice >= 300 & ItemPrice <= 700))

print("d. Sum of all item prices:")
print(sum(md$ItemPrice))

print("e. Create another DataFrame called itemDetails:")
itemDetails <- data.frame(
  ItemCode = c(1001, 1002, 1003, 1004, 1005),
  ItemQtyOnHand = c(15, 10, 25, 8, 12),
  ItemReorderLevel = c(5, 8, 10, 6, 9)
)
print(itemDetails)

print("f. Merged Data Frame:")
print(merge(md, itemDetails, by = "ItemCode"))
