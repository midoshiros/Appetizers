import Foundation
import SwiftUI


final class NetworkManager: Sendable {
    
    static  let shared = NetworkManager()
   
    private let baseURL = "https://raw.githubusercontent.com/midoshir-os/data/refs/heads/main/all"
    private let session: URLSession
    
    private init(){ session = URLSession(configuration: .default) }
    
    
    func getMeals() async throws -> [Appetizer] {
       
        guard let url = URL(string: baseURL ) else {
            throw APError.invalidURL
        }
        
        let (data, response) = try await session.data(from: url)
        
        try validateResponse(response)
        
        return try JSONDecoder().decode(AppetizerResponse.self, from: data).request
    }
    
    
    private func validateResponse(_ response: URLResponse) throws {
        
        guard let httpResponse = response as? HTTPURLResponse, (200...299).contains(httpResponse.statusCode) else {
            throw APError.invalidResponse
        }
    }

}


final class ImageCache {
    static let shared = ImageCache()
    private let cache = NSCache<NSString, UIImage>()
    
    private init() {
        cache.countLimit = 100
        cache.totalCostLimit = 50 * 1024 * 1024 // 50 MB
    }
    
    func image(for url: String) async throws -> UIImage {
        let key = url as NSString
        
        // Return cached image if available
        if let cached = cache.object(forKey: key) {
            return cached
        }
        
        // Download and cache
        guard let imageURL = URL(string: url) else {
            throw APError.invalidURL
        }
        
        let (data, _) = try await URLSession.shared.data(from: imageURL)
        
        guard let image = UIImage(data: data) else {
            throw APError.invalidData
        }
        
        cache.setObject(image, forKey: key)
        return image
    }
}


struct CachedAsyncImage<Content: View, Placeholder: View>: View {
    let url: String
    let content: (Image) -> Content
    let placeholder: () -> Placeholder
    
    @State private var loadedImage: UIImage?
    
    var body: some View {
        Group {
            if let uiImage = loadedImage {
                content(Image(uiImage: uiImage))
            } else {
                placeholder()
            }
        }
        .task {
            do {
                loadedImage = try await ImageCache.shared.image(for: url)
            } catch {
                print("Failed to load image: \(error)")
            }
        }
    }
}
