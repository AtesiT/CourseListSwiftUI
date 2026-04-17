import SwiftUI

struct CourseListView: View {
    @StateObject private var viewModel = CourseListViewModel()
    
    var body: some View {
        NavigationView {
            ScrollView {
                ForEach(viewModel.courses, id: \.name) { course in
                    Text(course.name)
                }
            }
            .navigationBarTitle("Course")
            .navigationBarItems(trailing: Button("Fetch Data") {
                Task {
                    await viewModel.fetchDataPressed()
                }
            })
        }
    }
}

#Preview {
    CourseListView()
}
