// It doesn't make sense to use Elixir here, because random access in Elixir
// lists is O(n) and we are targetting O(log(m+n)) in this exercise.

impl Solution {
    pub fn find_median_sorted_arrays(nums1: Vec<i32>, nums2: Vec<i32>) -> f64 {
        helper(&nums1, &nums2)
    }

    fn helper(nums1: &[i32], nums2: &[i32]) -> f64 {
        if (nums1.len() == 0) {
            to_float(median(nums2))
        } else if (nums2.len() == 0) {
            to_float(median(nums1))
        } else {
            match (median(nums1), median(nums2)) {
                // Short-circuit happy path
                (Error(m1_l, m1_r), Ok(m2)) if m1_l <= m2 && m2 <= m1_r => m2,
                (Ok(m1), Error(m2_l, m2_r)) if m2_l <= m1 && m1 <= m2_r => m1,

                // Symmetric cases for even + odd,
                (Error(m1_l, m1_r), Ok(m2)) => {}
                (Ok(m1), Error(m2_l, m2_r)) => (),

                // Both even
                (Error(m1_l, m1_r), Error(m2_l, m2_r)) => (),

                // Both odd
                (Ok(m1), Ok(m2)) => {
                    if m2 < m1 {
                        helper(nums1[..nums1.len() / 2], nums2[nums2.len() / 2..])
                    } else {
                        helper(nums1[nums1.len() / 2..], nums2[..nums2.len() / 2])
                    }
                }
            }
        }
    }

    fn median(nums: &[i32]) -> Result<i32, (i32, i32)> {
        if nums.len() > 0 {
            if nums.len() % 2 == 0 {
                Error((nums[nums.len() / 2], nums[nums.len() / 2 + 1]))
            } else {
                Ok(nums[nums.len() / 2])
            }
        } else {
            unreachable!()
        }
    }
}
