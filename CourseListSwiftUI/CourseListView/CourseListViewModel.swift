import SwiftUI

final class CourseListViewModel: ObservableObject {
    @Published var courses: [Course] = []
    
    func fetchDataPressed() async {
        do {
            let courses = try await NetworkManager.shared.fetchCourses()
        } catch {
            print(error)
        }
    }
}
