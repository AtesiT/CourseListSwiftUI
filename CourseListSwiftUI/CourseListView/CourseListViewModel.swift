import SwiftUI
import Combine

final class CourseListViewModel: ObservableObject {
    @Published var rows: [CourseDetailsViewModel] = []
    
    func fetchCourses() async {
        do {
            let courses = try await NetworkManager.shared.fetchCourses()
            rows = courses.map { CourseDetailsViewModel(course: $0) }
        } catch {
            print(error)
        }
    }
}
