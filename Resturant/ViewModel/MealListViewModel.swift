import SwiftUI

@MainActor
@Observable
final class AppetizerListViewModel {
    
    var appetizers: [Appetizer] = []
    var isLoading = false
    var error: APError?
    
    func getAppetizers() async {
        isLoading = true
        defer { isLoading = false } 
        
        do {
            appetizers = try await NetworkManager.shared.getMeals() // +
            self.error = nil
        }
        
        catch let apError as APError {
            self.error = apError
            appetizers = []
        }
        
        catch {
            self.error = .unableToComplete
            appetizers = []
        }
        
    }
}



