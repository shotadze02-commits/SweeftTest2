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
print("N1 დავალება")
print(minSplit(9))
print(minSplit(26))
print(minSplit(172))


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
print("------------")
print("N2 დავალება")
print(sumOfDigits(7, 8))
print(sumOfDigits(17, 20))
print(sumOfDigits(10, 12))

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
print("------------")
print("N3 დავალება")
print(isProperly("(()())"))
print(isProperly(")(()"))
print(isProperly("(()())("))

/*
 4. გვაქვს N ფიცრისგან შემდგარი ხიდი. სიძველის გამო ზოგიერთი ფიცარი ჩატეხილია. ზურიკოს შეუძლია
 გადავიდეს შემდეგ ფიცარზე ან გადაახტეს ერთ ფიცარს. (რათქმაუნდა ჩატეხილ ფიცარზე ვერ გადავა)
 ჩვენი ამოცანაა დავითვალოთ რამდენი განსხვავებული კომბინაციით შეუძლია ზურიკოს ხიდის გადალახვა.
 გადმოგვეცემა ხიდის სიგრძე და ინფორმაცია ჩატეხილ ფიცრებზე. 0 აღნიშნავს ჩატეხილ ფიცარს 1_ანი კი მთელს.
 დასაწყისისთვის ზურიკო დგას ხიდის ერთ მხარეს (არა პირველ ფიცარზე) და გადალახვად ჩათვლება ხიდის
 მეორე მხარე (ბოლო ფიცრის შემდეგი ნაბიჯი)
 
 */
func countWays(_ n: Int, _ steps: [Int]) -> Int {
    var waysArr = Array(repeating: 0, count: n + 2)
    waysArr[0] = 1

    for i in 1...n+1 {
        if i == n + 1 || steps[i - 1] == 1 {
            waysArr[i] = waysArr[i - 1]
            if i >= 2 {
                waysArr[i] += waysArr[i - 2]
            }
        }
    }
    return waysArr[n + 1]
}
print("------------")
print("N4 დავალება")
print(countWays(3, [0, 1, 0]))
print(countWays(4, [0, 1, 1, 0]))
print(countWays(5, [1, 1, 0, 1, 1]))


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
print("------------")
print("N5 დავალება")
print(zeros(7))
print(zeros(12))
print(zeros(490))
