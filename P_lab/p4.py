import random
import time


def partition(nums, left, right):
    pivot = nums[left]
    i = left
    j = right + 1

    while True:
        i += 1
        while i <= right and nums[i] <= pivot:
            i += 1

        j -= 1
        while nums[j] > pivot:
            j -= 1

        if i >= j:
            break

        nums[i], nums[j] = nums[j], nums[i]

    nums[left], nums[j] = nums[j], nums[left]
    return j


def quick_sort(nums, left, right):
    if left < right:
        pivot_idx = partition(nums, left, right)
        quick_sort(nums, left, pivot_idx - 1)
        quick_sort(nums, pivot_idx + 1, right)


n = int(input("Enter the number of elements (more than 5000): "))
nums = [random.randint(1, 100) for _ in range(n)]

print(f"Before sorting: {nums}")

start_time = time.time()
quick_sort(nums, 0, len(nums) - 1)
end_time = time.time()

print(f"After sorting: {nums}")
print(f"Sorting time: {end_time - start_time:.6f} seconds")
