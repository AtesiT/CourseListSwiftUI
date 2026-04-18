import Foundation

struct User: Decodable {
    let users: [Course]
}

struct Course: Decodable {
    let name: String
    let lastName: String
    let age: Int
    let image: String
    
    static func getCourse() -> Course {
        Course(name: "Name", lastName: "Surname", age: 20, image: "https://dummyjson.com/icon/emilys/128")
    }
}
