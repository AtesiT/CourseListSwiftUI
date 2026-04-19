import SwiftUI
import Combine

final class CourseListViewModel: ObservableObject {
    @Published var rows: [CourseDetailsViewModel] = []
    
    func fetchDataPressed() async {
        do {
            let courses = try await NetworkManager.shared.fetchCourses()
//            courses.forEach { course in
//                let courseDetailsViewModel = CourseDetailsViewModel(course: course)
//                rows.append(courseDetailsViewModel)
//            }
            rows = courses.map { CourseDetailsViewModel(course: $0) }
        } catch {
            print(error)
        }
    }
}
