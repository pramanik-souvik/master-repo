// Swift Generics Demo
func swapValues<T: CustomStringConvertible>(_ a: inout T, _ b: inout T) {
    print(" Swapping values: \(a) ⇄ \(b)")
    (a, b) = (b, a)
    print(" Swapped result: \(a) ⇄ \(b)\n")
}

var intA = 42, intB = 99
swapValues(&intA, &intB)

var strA = "Swift", strB = "Generic"
swapValues(&strA, &strB)

struct Point: CustomStringConvertible {
    var x: Int, y: Int
    var description: String { "(\(x), \(y))" }
}

var p1 = Point(x: 2, y: 3)
var p2 = Point(x: 7, y: 8)
swapValues(&p1, &p2)