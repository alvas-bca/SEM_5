def find_min_max(nums, low, high):

    if low == high:
        return nums[low], nums[high]

    mid = (low + high) // 2

    left_min, left_max = find_min_max(nums, low, mid)
    right_min, right_max = find_min_max(nums, mid + 1, high)

    return min(left_min, right_min), max(left_max, right_max)


nums = list(map(int, input("Enter array elements: ").split()))
min_val, max_val = find_min_max(nums, 0, len(nums) - 1)

print("Minimum:", min_val)
print("Maximum:", max_val)
