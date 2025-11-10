def insertion_sort(nums):
    size = len(nums)
    for i in range(1, size):
        val = nums[i]
        j = i - 1
        while j >= 0 and nums[j] > val:
            nums[j + 1] = nums[j]
            j -= 1
        nums[j + 1] = val


nums = list(map(int, input("Enter elements: ").split()))
insertion_sort(nums)
print("Sorted list:", nums)
