
nums <- scan("src/aoc2026/day01/day01.txt", quiet = TRUE)
nums <- scan(text = x, quiet = TRUE)

freq <- sort(table(nums), decreasing = TRUE)
top_nums <- as.numeric(names(freq)[1:3])
answer_1=top_nums[1]*top_nums[2]*top_nums[3]

freq_dec <- sort(table(nums), decreasing = FALSE)
low_nums <- as.numeric(names(freq_dec)[1:3])
answer_2=low_nums[1]*low_nums[2]*low_nums[3]
