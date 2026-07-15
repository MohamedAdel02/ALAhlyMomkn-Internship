
func fizzBuzz (num: Int) -> String {
    
    if num % 3 == 0 && num % 5 == 0 {
        return "FizzBuzz"
    } else if num % 3 == 0 {
        return "Fizz"
    } else if num % 5 == 0 {
        return "Buzz"
    } else {
        return String(num)
    }
}


for i in 1...100 {
    print(fizzBuzz(num: i))
}


