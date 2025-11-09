p <- 70
if (p > 9) {
  print("p is greater than 9")
}

p <- 1
if (p > 9) {
  print("p is greater than 9")
} else {
  print("p is 9 or less")
}

marks <- 95
if (marks >= 90) {
  print("Grade A+")
} else if (marks >= 80) {
  print("Grade B")
} else if (marks >= 70) {  # Fixed: changed 'score' to 'marks'
  print("Grade D+")
} else {
  print("Grade F")
}

for (i in 2:7) {
  print(paste("Iteration", i))
}

#repeat Loop (with break)
i <- 1
repeat {
  print(i)
  i <- i + 2
  if (i > 10) break
}

#next Statement (skip to next iteration)
for (i in 2:7) {
  if (i == 4) next
  print(i)
}

#break Statement (exit the loop)
for (i in 2:9) {
  if (i == 5) break
  print(i)
}

#mean()
num <- c(5, 10, 15, 20, 30, 40)
print(mean(num))
print(sum(num))
print(length(num))

#round()
pi_val <- 3.1416
print(round(pi_val, 2))

print(paste("Hello", "World"))

#Simple function to add two numbers
adding <- function(j, k) {
  return(j + k)
}
print(adding(8, 10))

#Function to check if a number is even
isEven <- function(x) {
  if (x %% 2 == 0) {
    return(TRUE)
  } else {
    return(FALSE)
  }
}
print(isEven(5))

#Function with default parameter
greet <- function(name = "User") {
  paste("Hello", name)
}
print(greet())
print(greet("Navin"))

#Anonymous (Lambda) Function with sapply()
numbers <- 1:9
squared <- sapply(numbers, function(x) x^2)
print(squared)

#Exercise 1
#function to determine grade
getGrade <- function(score) {
  if(score >= 90) {return("Excellent")}
  else if(score >= 75){return("Good")}
  else if(score >= 50){return("Pass")}
  else{ return("Fail")}
}
score <- 80
result <- getGrade(score)
print(result)

#Exercise 2
#numeric vector from 1 to 10
numbers <- 1:10

for (i in numbers) {
  square <- i^2
  print(paste("The square of", i, "is", square))
}

#Exercise 3
count <- 1
while(count<20){
  #if the number is even
  if(count %% 2 == 0){print(count)}
  count <- count + 1
}
#Exercise 4
multiply <- function(a, b) {
  return(a * b)
}
print(multiply(3,2))

#Exercise 5
calc <- function(n) {
  # Calculate statistics
  meanVal <- mean(n)
  medianVal <- median(n)
  sdVal <- sd(n)
  
  return(list(
    mean = meanVal,
    median = medianVal,
    standard_deviation = sdVal
  ))
}
v <- c(10, 20, 30, 40, 50)
print(calc(v))

#Exercise 6
grading <- function(score) {
  if(score >= 90) {return("A+")}
  else if(score >= 75){return("B+")}
  else if(score >= 50){return("C")}
  else{ return("F")}
}
score <- 80
result <- grading(score)
print(result)

#Exercise 7
# Read the CSV file from your specified location
students <- read.csv("D:/Versity space/Study matterials/Data Science/labwork/students.csv")

# Display the first 5 rows
print("First 5 rows of the dataset:")
print(head(students, 5))

# Display the structure of the dataset
print("Structure of the dataset:")
print(str(students))