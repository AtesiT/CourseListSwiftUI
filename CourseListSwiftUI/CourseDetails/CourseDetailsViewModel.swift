import SwiftUI

class CourseDetailsViewModel: ObservableObject {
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

    @Published var isFavorite: Bool {
        didSet {
            //  DataManager мы пока не создавали
            DataManager.shared.saveFavoriteStatus(for: course.name, with: isFavorite)
        }
    }
    
    private let course: Course
    
    init(course: Course) {
        self.course = course
        //  DataManager ещё не создали мы
        isFavorite = DataManager.shared.loadFavoriteStatus(for: course.name)
    }
    
    func favoriteButtonPressed() {
        isFavorite.toggle()
    }
}
