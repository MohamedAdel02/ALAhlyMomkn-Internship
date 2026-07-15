
func maxNumber(_ arr: [Int]) -> Int {
    
    var maxNum = Int.min
    
    for n in arr {
        maxNum = max(maxNum, n)
    }
    return maxNum
}

let arr = [54, 65, 22, 76, -54, 78, 72, 35, 62]

print(maxNumber(arr))
