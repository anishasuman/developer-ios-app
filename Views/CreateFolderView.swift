import SwiftUI

struct CreateFolderView: View {
    
    @Binding var folders: [Folder]
    @Environment(\.dismiss) var dismiss

    @State private var name = ""
    @State private var isSecure = false
    @State private var password = ""
    @State private var useBiometric = false

    let key = "folders_data"

    var body: some View {
        
        VStack(spacing: 25) {
            
            // 🔝 Top Bar
            HStack {
                Button("Back") {
                    dismiss()
                }
                Spacer()
                Button("Close") {
                    dismiss()
                }
            }
            .padding(.horizontal)

            // 🧾 Title
            Text("Create Folder")
                .font(.largeTitle)
                .bold()
                .padding(.top)

            // 📦 Card UI
            VStack(spacing: 20) {
                
                // 📁 Name Field
                TextField("Folder Name", text: $name)
                    .padding()
                    .background(Color(.systemGray6))
                    .cornerRadius(10)

                // 🔐 Secure Toggle
                HStack {
                    Text("Secure Folder")
                    Spacer()
                    Toggle("", isOn: $isSecure)
                        .labelsHidden()
                }

                // 🔑 Password
                if isSecure {
                    SecureField("Enter Password", text: $password)
                        .padding()
                        .background(Color(.systemGray6))
                        .cornerRadius(10)

                    // 🔐 Biometric
                    HStack {
                        Text("Use Face ID / Touch ID")
                        Spacer()
                        Toggle("", isOn: $useBiometric)
                            .labelsHidden()
                    }
                }

            }
            .padding()
            .background(Color.white)
            .cornerRadius(15)
            .shadow(color: .gray.opacity(0.2), radius: 10)

            // 🚀 Create Button
            Button(action: {
                saveFolder()
            }) {
                Text("Create Folder")
                    .font(.headline)
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(name.isEmpty ? Color.gray : Color.blue)
                    .cornerRadius(12)
            }
            .disabled(name.isEmpty || (isSecure && password.isEmpty))
            .padding(.horizontal)

            Spacer()
        }
        .padding()
        .background(Color(.systemGroupedBackground))
    }

    func saveFolder() {
        // Empty name
        if name.trimmingCharacters(in: .whitespaces).isEmpty {
            return
        }

        // Duplicate name
        if folders.contains(where: { $0.name == name }) {
            return
        }
        let folder = Folder(
            name: name,
            isSecure: isSecure,
            isBiometricEnabled: useBiometric
        )
        
        folders.append(folder)

        if isSecure {
            KeychainHelper.save(key: name, value: password)
        }

        save()
        dismiss()
    }

    func save() {
        if let data = try? JSONEncoder().encode(folders) {
            UserDefaults.standard.set(data, forKey: key)
        }
    }
    
}
