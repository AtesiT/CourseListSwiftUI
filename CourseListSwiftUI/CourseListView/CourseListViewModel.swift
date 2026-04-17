import SwiftUI

final class CourseListViewModel: ObservableObject {
    @Published var courses: [Course] = []
    
    func fetchDataPressed() async {
        do {
            let courses = try await NetworkManager.shared.fetchCourses()
            self.courses = courses
        } catch {
            print(error)
        }
    }
}
