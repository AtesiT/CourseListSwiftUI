import SwiftUI

struct CourseImage: View {
    let imageData: Data
    
    var body: some View {
        getImage(from: imageData)
    }
    
    private func getImage(from data: Data) -> Image {
        guard let image = UIImage(data: data) else {
            return Image(systemName: "xmark.shield")
        }
        return Image(uiImage: image)
    }
}

#Preview {
    CourseImage(imageData: <#Data#>)
}
