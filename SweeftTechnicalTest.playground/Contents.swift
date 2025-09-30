import UIKit

/*
 1. გვაქვს 1,5,10,20 და 50 თეთრიანი მონეტები. დაწერეთ ფუნქცია, რომელსაც გადაეცემა თანხა (თეთრებში)
 და აბრუნებს მონეტების მინიმალურ რაოდენობას, რომლითაც შეგვიძლია ეს თანხა დავახურდაოთ.
 */
func minSplit(_ amount: Int) -> Int {
    let tetrebi = [50, 20, 10, 5, 1]
    var minXurda = 0
    var value = amount

    for coin in tetrebi {
        if value >= coin {
            let count = value / coin
            value -= count * coin
            minXurda += count
        }
    }
    return minXurda
}
minSplit(9)
minSplit(26)
minSplit(172)


/*
 2. დაწერეთ ფუნქცია რომელიც დააჯამებს ციფრებს ორ რიცსხვს შორის.
 მაგალითად გადმოგვეცემა 19 და 22. მათ შორის ციფრების ჯამი იქნება :
 */

func sumOfDigits(_ start: Int, _ end: Int) -> Int {
    guard start <= end else { return 0 }
    return (start...end)
        .map { String($0).compactMap { Int(String($0)) }.reduce(0, +) }
        .reduce(0, +)
}

sumOfDigits(10, 12)

/*
 3. მოცემულია String რომელიც შედგება „(" და „)" ელემენტებისგან. დაწერეთ ფუნქცია რომელიც აბრუნებს
 ფრჩხილები არის თუ არა მათემატიკურად სწორად დასმული.
 */

func isProperly(_ sequence: String) -> Bool {
    
var strCount = 0
    for char in sequence {
        if char == "(" {
            strCount += 1
        } else if char == ")" {
            strCount -= 1
            if strCount < 0 {
                return false
            }
        }
    }
    return strCount == 0
}
isProperly("(()())(")

/*
 5. გადმოგეცემათ მთელი რიცხვი N. დაწერეთ ფუნქცია რომელიც დაითვლის რამდენი 0ით ბოლოვდება N!
 (ფაქტორიალი)
 */

func zeros(_ N: Int) -> Int {
    var count = 0
    var divisor = 5
    while N / divisor > 0 {
        count += N / divisor
        divisor *= 5
    }
    return count
}
zeros(12)
