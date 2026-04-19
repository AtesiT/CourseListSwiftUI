import SwiftUI

struct CourseListView: View {
    @StateObject private var viewModel = CourseListViewModel()
    
    var body: some View {
        NavigationView {
            List(viewModel.rows, id: \.courseName) { courseDetailsViewModel in
//                Text(courseDetailsViewModel.courseName)
                NavigationLink(destination: CourseDetailsView(viewModel: courseDetailsViewModel)) {
                    RowView(viewModel: courseDetailsViewModel)
                }
            }
            .navigationTitle("Courses")
//            ScrollView {
//                ForEach(viewModel.rows, id: \.name) { course in
//                    Text(course.name)
//                }
//            }
//            .navigationBarTitle("Course")
//            .navigationBarItems(trailing: Button("Fetch Data") {
//                Task {
//                    await viewModel.fetchDataPressed()
//                }
//            })
        }
        .task {
            await viewModel.fetchCourses()
        }
    }
}

#Preview {
    CourseListView()
}
