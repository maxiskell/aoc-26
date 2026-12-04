local function getsortedfreqs(nums, sortfn)
	local freqs = {}
	local sortedfreqs = {}

	for _, n in ipairs(nums) do
		freqs[n] = (freqs[n] or 0) + 1
	end

	for k, v in pairs(freqs) do
		table.insert(sortedfreqs, { number = k, freq = v })
	end

	table.sort(sortedfreqs, sortfn)

	return sortedfreqs
end

local function prodtopthree(freqs)
	local result = 1

	for i = 1, math.min(3, #freqs) do
		result = result * freqs[i].number
	end

	return result
end

local nums = {}
for line in io.lines() do
	table.insert(nums, line)
end

print("Part 1: " .. prodtopthree(getsortedfreqs(nums, function(a, b)
	return a.freq > b.freq
end)))
print("Part 2: " .. prodtopthree(getsortedfreqs(nums, function(a, b)
	return a.freq < b.freq
end)))
