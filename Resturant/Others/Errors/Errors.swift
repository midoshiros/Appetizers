

import Foundation

enum APError: Error, LocalizedError,Identifiable {

    case invalidURL
    case invalidData
    case invalidResponse
    case unableToComplete
   
    case invalidForm
    case invalidEmail
    
    var id: String { self.localizedDescription }
    
    var errorDescription: String? {
        switch self {
        case .invalidURL:
            return "The URL was invalid."
        case .invalidData:
            return "The data received from the server is invalid. Please contact support."
        case .invalidResponse:
            return "Invalid response from the server. Please try again later or contact support."
        case .unableToComplete:
            return "Unable to complete your request at this time. Please check your internet connection."
        case .invalidForm:
            return "please ensure all fields in the form have ben filled out ."
        case .invalidEmail:
            return "please ensure you write the Email  in proper way ."
 
        }
        
    }
    
   
}

