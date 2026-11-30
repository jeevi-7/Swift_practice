// Creating a basic Struct

struct Student {
    var name = "Jeevi"
    var age = 21
}

let s1 = Student()

print(s1.name)
print(s1.age)


// Struct with an initiali

struct Student {
    var name: String
    var age: Int

    init(name: String, age: Int) {
        self.name = name
        self.age = age
    }
}

let s1 = Student(name: "Jeevi", age: 21)

print(s1.name)
print(s1.age)


// Methods inside a Struct

struct Student {
    var name: String
    var age: Int

    func display() {
        print("Student Name: \(name)")
        print("Student Age: \(age)")
    }
}

let s1 = Student(name: "Jeevi", age: 21)

s1.display()
