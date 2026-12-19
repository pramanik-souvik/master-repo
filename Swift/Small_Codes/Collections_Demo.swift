var numbers = [1, 2, 3, 4]
numbers += [5, 6]

let scores: [String: Int] = ["A": 90, "B": 85, "C": 92]

print("Numbers:", numbers)
print("Average Score:", scores.values.reduce(0, +) / scores.count)