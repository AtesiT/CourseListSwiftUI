import SwiftUI

class CourseDetailsViewModel {
    var courseName: String {
        course.name
    }
    
    private let course: Course
    
    init(course: Course) {
        self.course = course
    }
}
