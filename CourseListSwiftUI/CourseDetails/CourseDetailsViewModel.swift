import SwiftUI

class CourseDetailsViewModel {
    var courseName: String {
        course.name
    }
    
    var imageData: Data {
        var imageData = Data()
        
        //  Так как функция fetchImage "выбрасывает" фото, то нам необходимо использовать блок do catch
        do {
            imageData = try NetworkManager.shared.fetchImageData(from: course.image)
        } catch {
            print(error)
        }
        
        return imageData
    }
    
    var numberOfLessons: String {
        "Number of lessons: \(course.name)"
    }
    
    var numberOfTests: String {
        "Number of tests: \(course.lastName)"
    }

    
    private let course: Course
    
    init(course: Course) {
        self.course = course
    }
}
