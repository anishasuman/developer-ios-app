import SwiftUI
import LocalAuthentication

struct HomeView: View {

    @State private var folders: [Folder] = []
    @State private var selectedFolder: Folder?

    @State private var showCreate = false
    @State private var showPasswordForFolder: Folder?
    @State private var enteredPassword = ""

    @State private var timer: Timer?
    @Environment(\.scenePhase) var scenePhase

    // 🔥 STATES
    @State private var showRename = false
    @State private var renameText = ""
    @State private var tempFolder: Folder?
    @State private var showWrongPassword = false

    // 🌙 DARK MODE
    @AppStorage("isDarkMode") private var isDarkMode = false

    let key = "folders_data"

    var body: some View {

        NavigationView {
            VStack {

                // 🔝 HEADER
                HStack {
                    Text("Folders")
                        .font(.largeTitle)
                        .bold()

                    Spacer()

                    // 🌙 THEME TOGGLE
                    Button {
                        isDarkMode.toggle()
                    } label: {
                        Image(systemName: isDarkMode ? "moon.fill" : "sun.max.fill")
                            .font(.title3)
                            .padding(10)
                            .background(Color.gray.opacity(0.2))
                            .clipShape(Circle())
                    }

                    // ➕ ADD BUTTON
                    Button {
                        showCreate = true
                    } label: {
                        Image(systemName: "plus")
                            .font(.title2)
                            .padding(10)
                            .background(Color.blue.opacity(0.2))
                            .clipShape(Circle())
                    }
                }
                .padding(.horizontal)
                .padding(.top)

                // 📂 LIST
                List {
                    ForEach(folders) { folder in

                        Button {
                            openFolder(folder)
                        } label: {

                            ZStack {

                                RoundedRectangle(cornerRadius: 20)
                                    .fill(isDarkMode ? Color(.systemGray5) : Color.white)
                                    .shadow(color: .black.opacity(0.08), radius: 8, x: 0, y: 4)

                                HStack {

                                    Image(systemName: folder.isSecure ? "lock.fill" : "folder.fill")
                                        .foregroundColor(.blue)
                                        .font(.title2)

                                    Text(folder.name)
                                        .font(.headline)

                                    Spacer()

                                    Image(systemName: "chevron.right")
                                        .foregroundColor(.gray)
                                }
                                .padding()
                            }
                        }
                        .buttonStyle(PressEffect())
                        .padding(.vertical, 5)

                        // 🔥 CONTEXT MENU
                        .contextMenu {
                            Button("Rename") {
                                tempFolder = folder
                                renameText = folder.name
                                showRename = true
                            }

                            Button(folder.isSecure ? "Make Normal" : "Make Secure") {
                                toggleSecurity(folder)
                            }
                        }
                    }
                    .onDelete(perform: deleteFolder)
                }
                .listStyle(.plain)
                .scrollContentBackground(.hidden)
            }

            // 🎨 BACKGROUND
            .background(
                LinearGradient(
                    colors: isDarkMode
                    ? [Color.black, Color.gray]
                    : [Color(.systemGray6), Color.white],
                    startPoint: .top,
                    endPoint: .bottom
                )
            )

            // ➕ CREATE
            .sheet(isPresented: $showCreate) {
                CreateFolderView(folders: $folders)
            }

            // 📂 OPEN
            .sheet(item: $selectedFolder) { folder in
                FolderDetailView(folder: folder)
            }

            // 🔐 PASSWORD
            .alert("Enter Password", isPresented: Binding(
                get: { showPasswordForFolder != nil },
                set: { if !$0 { showPasswordForFolder = nil } }
            )) {

                SecureField("Password", text: $enteredPassword)

                Button("Open") {
                    if let folder = showPasswordForFolder,
                       let saved = KeychainHelper.get(key: folder.name),
                       saved == enteredPassword {

                        selectedFolder = folder
                    } else {
                        showWrongPassword = true
                    }

                    enteredPassword = ""
                    showPasswordForFolder = nil
                }

                Button("Cancel", role: .cancel) {
                    enteredPassword = ""
                    showPasswordForFolder = nil
                }
            }

            // ❌ WRONG PASSWORD
            .alert("Wrong Password ❌", isPresented: $showWrongPassword) {
                Button("OK", role: .cancel) {}
            }

            // ✏️ RENAME
            .alert("Rename Folder", isPresented: $showRename) {
                TextField("New Name", text: $renameText)

                Button("Save") {
                    renameFolder()
                }

                Button("Cancel", role: .cancel) {}
            }

            .onAppear {
                load()
            }

            // 🔐 AUTO LOCK
            .onChange(of: selectedFolder?.id) { _, _ in
                startAutoLock()
            }

            // 🔐 BACKGROUND LOCK
            .onChange(of: scenePhase) { _, phase in
                if phase == .background {
                    selectedFolder = nil
                }
            }
        }
        // 🌙 APPLY THEME
        .preferredColorScheme(isDarkMode ? .dark : .light)
    }

    // MARK: OPEN

    func openFolder(_ folder: Folder) {
        if folder.isSecure {
            if folder.isBiometricEnabled {
                biometric(folder: folder)
            } else {
                showPasswordForFolder = folder
            }
        } else {
            selectedFolder = folder
        }
    }

    // MARK: BIOMETRIC

    func biometric(folder: Folder) {
        let context = LAContext()
        var error: NSError?

        if context.canEvaluatePolicy(.deviceOwnerAuthenticationWithBiometrics, error: &error) {

            context.evaluatePolicy(.deviceOwnerAuthenticationWithBiometrics,
                                   localizedReason: "Open Secure Folder") { success, _ in

                DispatchQueue.main.async {
                    if success {
                        selectedFolder = folder
                    } else {
                        showPasswordForFolder = folder
                    }
                }
            }

        } else {
            showPasswordForFolder = folder
        }
    }

    // MARK: AUTO LOCK

    func startAutoLock() {
        timer?.invalidate()
        timer = Timer.scheduledTimer(withTimeInterval: 15, repeats: false) { _ in
            DispatchQueue.main.async {
                selectedFolder = nil
            }
        }
    }

    // MARK: DELETE

    func deleteFolder(at offsets: IndexSet) {
        for index in offsets {
            let folder = folders[index]
            KeychainHelper.delete(key: folder.name)
            deleteFolderDirectory(name: folder.name)
        }

        folders.remove(atOffsets: offsets)
        save()
    }

    func deleteFolderDirectory(name: String) {
        let path = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)[0]
        let folderURL = path.appendingPathComponent(name)
        try? FileManager.default.removeItem(at: folderURL)
    }

    // MARK: RENAME

    func renameFolder() {
        if let index = folders.firstIndex(where: { $0.id == tempFolder?.id }) {

            let oldName = folders[index].name
            folders[index].name = renameText

            if let pass = KeychainHelper.get(key: oldName) {
                KeychainHelper.delete(key: oldName)
                KeychainHelper.save(key: renameText, value: pass)
            }

            save()
        }
    }

    // MARK: TOGGLE

    func toggleSecurity(_ folder: Folder) {
        if let index = folders.firstIndex(where: { $0.id == folder.id }) {

            folders[index].isSecure.toggle()

            if !folders[index].isSecure {
                KeychainHelper.delete(key: folder.name)
            }

            save()
        }
    }

    // MARK: SAVE

    func save() {
        if let data = try? JSONEncoder().encode(folders) {
            UserDefaults.standard.set(data, forKey: key)
        }
    }

    // MARK: LOAD

    func load() {
        if let data = UserDefaults.standard.data(forKey: key),
           let decoded = try? JSONDecoder().decode([Folder].self, from: data) {
            folders = decoded
        }
    }
}

// 🌊 BUBBLE TOUCH EFFECT
struct PressEffect: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .overlay(
                Circle()
                    .fill(Color.gray.opacity(configuration.isPressed ? 0.2 : 0))
                    .scaleEffect(configuration.isPressed ? 1.5 : 0.1)
                    .animation(.easeOut(duration: 0.3), value: configuration.isPressed)
            )
            .scaleEffect(configuration.isPressed ? 0.95 : 1)
    }
}
