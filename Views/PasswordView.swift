import SwiftUI

struct PasswordView: View {
    
    var folder: Folder
    var onSuccess: () -> Void

    @Environment(\.dismiss) var dismiss
    @State private var input = ""
    @State private var error = false

    var body: some View {
        
        VStack(spacing: 20) {
            
            Text("Enter Password")

            SecureField("Password", text: $input)
                .textFieldStyle(.roundedBorder)

            if error {
                Text("Wrong Password ❌")
                    .foregroundColor(.red)
            }

            Button("Unlock") {

                let savedPassword = KeychainHelper.get(key: folder.name)

                if input == savedPassword {
                    dismiss()
                    onSuccess()
                } else {
                    error = true
                }
            }
        }
        .padding()
    }
}
