def find_all_subset(s, d):
    subsets = [[]]
    found = False

    for num in s:
        new_subsets = []
        for subset in subsets:
            target_subset = subset + [num]
            if sum(target_subset) == d:
                print("Subset found:", target_subset)
                found = True
            new_subsets.append(target_subset)
        subsets.extend(new_subsets)

    if not found:
        print("No Subset Found")


s = list(map(int, input("Enter Set: ").split()))
d = int(input("Enter Target Sum: "))
find_all_subset(s, d)
