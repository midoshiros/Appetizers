import SwiftUI

struct AccountView: View {
    
    @State var vM = AccountViewModel()
    
    @FocusState private var foucasedTextField: FormTextField?
    
    enum FormTextField {
        case firstName, lastName, email
    }
    
    var body: some View {
        NavigationStack {
            Form {
                
                Section(header: Text("Personal Info")) {
                    
                    TextField("First Name", text: $vM.user.firstName)
                        
                        .focused($foucasedTextField, equals: .firstName)
                        .onSubmit { foucasedTextField = .lastName }
                        .submitLabel(.next)
                    
                    TextField("Last Name", text: $vM.user.lastName)
                        .focused($foucasedTextField, equals: .lastName)
                        .onSubmit { foucasedTextField = .email }
                        .submitLabel(.next)
                    
                    TextField("Email", text: $vM.user.email)
                        .focused($foucasedTextField, equals: .email)
                        .keyboardType(.emailAddress)
                        .textInputAutocapitalization(.never)
                        .autocorrectionDisabled()
                        .onSubmit { foucasedTextField = nil }
                        .submitLabel(.continue)
                    
                    DatePicker(
                        "Birthday",
                        selection: $vM.user.birthdate,
                        displayedComponents: .date
                    )
                    
                    Button("Save Changes") {
                        vM.saveChanges()
                    }
                }
                
                
                Section(header: Text("Requests")) {
                    Toggle("Extra Napkins", isOn: $vM.user.extraNapkins)
                    Toggle("Frequent Refills", isOn: $vM.user.frequentRefills)
                }
                .toggleStyle(.switch)
                .tint(.brandPrimary)
            }//form
            .navigationTitle("👤 Account")
            
            .toolbar {
                ToolbarItemGroup(placement: .keyboard) {
                    Button("Dismiss") { foucasedTextField = nil }
                }
            }
            
            .alert(item: $vM.alert) { alert in
                Alert(
                    title: alert.title,
                    message: alert.message,
                    dismissButton: alert.dismissButton
                )
            }
            
            .onAppear {
                vM.retrieveUser()
            }
            
            
        }
    }
}

#Preview {
    AccountView()
}
