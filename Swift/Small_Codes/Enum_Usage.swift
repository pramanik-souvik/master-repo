import Foundation

enum Direction: String, CaseIterable {
    case up, down, left, right

    var description: String {
        switch self {
        case .up: return "Moving Up "
        case .down: return "Moving Down "
        case .left: return "Moving Left "
        case .right: return "Moving Right "
        }
    }
}

let currentDirection: Direction = .up
print(currentDirection.description)

for dir in Direction.allCases {
    print("Available:", dir.rawValue.capitalized)
}