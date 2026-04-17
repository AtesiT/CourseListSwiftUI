import Foundation

//  Errors
enum NetworkError: Error {
    case noData
    case invalidURL
    case decodingError
}

//  Main class
final class NetworkManager {
    static let shared = NetworkManager()
    
    private init() {}
    
    //  Parse Courses
    func fetchCourses() async throws -> [Course] {
        guard let url = URL(string: API.courseURL.rawValue) else {
            throw NetworkError.invalidURL
        }
        let (data, _) = try await URLSession.shared.data(from: url)
        let decoder = JSONDecoder()
        decoder.keyDecodingStrategy = .convertFromSnakeCase
        guard let courses = try? decoder.decode([Course].self, from: data) else {
            throw NetworkError.decodingError
        }
        return courses
    }
    
    //  Parse Image
    func fetchImageData(from url: String) throws -> Data {
        guard let imageURL = URL(string: url) else { throw NetworkError.invalidURL }
        guard let imageData = try? Data(contentsOf: imageURL) else { throw NetworkError.noData }
        return imageData
    }
}

enum API: String {
    case courseURL = "https://dummyjson.com/users"
}

