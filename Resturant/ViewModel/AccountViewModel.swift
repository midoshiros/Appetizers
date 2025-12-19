import SwiftUI

@Observable
@MainActor

final class AccountViewModel {
    
    private let userKey = "user"
    var user = User()
    
    var alert: AlertItem?
    
    
    func saveChanges() {
        guard isValidForm else { return }
        
        do {
            let data = try JSONEncoder().encode(user)
            UserDefaults.standard.set(data, forKey: userKey)
            alert = AlertContext.userSaveSuccess
        } catch {
            alert = AlertContext.invalidUserData
        }
    }
    
    
    func retrieveUser() {
        guard let data = UserDefaults.standard.data(forKey: userKey) else { return }
        
        do {
            user = try JSONDecoder().decode(User.self, from: data)
        } catch {
            alert = AlertContext.invalidUserData
        }
    }
    
    
    
    private var isValidForm: Bool {
        guard !user.firstName.isEmpty,
              !user.lastName.isEmpty,
              !user.email.isEmpty else {
            alert = AlertContext.invalidForm
            return false
        }
        
        guard user.email.isValidEmail else {
            alert = AlertContext.invalidEmail
            return false
        }
        
        return true
    }
    
    
}
