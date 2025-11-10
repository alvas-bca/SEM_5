def selection_sort(nums):
    size = len(nums)
    for i in range(size - 1):
        min_idx = i
        for j in range(i + 1, size):
            if nums[j] < nums[min_idx]:
                min_idx = j
        nums[i], nums[min_idx] = nums[min_idx], nums[i]


nums = list(map(int, input("Enter array elements: ").split()))
selection_sort(nums)
print(nums)
