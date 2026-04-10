import SwiftUI

struct FolderDetailView: View {
    
    var folder: Folder
    @Environment(\.dismiss) var dismiss

    @State private var files: [URL] = []
    @State private var isGrid = true

    @State private var showImagePicker = false
    @State private var showCamera = false
    @State private var showFilePicker = false

    var body: some View {
        
        VStack {

            // 🔙 TOP BAR
            HStack {
                Button("Back") { dismiss() }
                Spacer()
                Button("Close") { dismiss() }
            }
            .padding()

            // 🔘 GRID / LIST TOGGLE
            Button(isGrid ? "List View" : "Grid View") {
                isGrid.toggle()
            }

            // 📂 FILE VIEW
            if files.isEmpty {
                Spacer()
                Text("No Files")
                Spacer()
            } else {
                
                if isGrid {
                    LazyVGrid(columns: [GridItem(), GridItem()]) {
                        ForEach(files, id: \.self) { file in
                            FileItemView(file: file)
                                .onLongPressGesture {
                                    deleteFile(file)
                                }
                        }
                    }
                    .padding()
                } else {
                    List {
                        ForEach(files, id: \.self) { file in
                            FileItemView(file: file)
                        }
                        .onDelete(perform: delete)
                    }
                }
            }

            // 🔽 BOTTOM BUTTONS
            HStack {
                Button("Gallery") { showImagePicker = true }
                Spacer()
                Button("Camera") { showCamera = true }
                Spacer()
                Button("File") { showFilePicker = true }
            }
            .padding()
        }

        // 📸 GALLERY
        .sheet(isPresented: $showImagePicker) {
            ImagePicker(sourceType: .photoLibrary) { image in
                if let img = image {
                    saveImage(img)
                }
            }
        }

        // 📷 CAMERA
        .sheet(isPresented: $showCamera) {
            ImagePicker(sourceType: .camera) { image in
                if let img = image {
                    saveImage(img)
                }
            }
        }

        // 📄 FILE PICKER
        .sheet(isPresented: $showFilePicker) {
            FilePicker { url in
                if let fileURL = url {
                    saveFile(fileURL)
                }
            }
        }

        .onAppear {
            loadFiles()
        }
    }

    // MARK: FILE FUNCTIONS

    func loadFiles() {
        let path = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)[0]
        let folderURL = path.appendingPathComponent(folder.name)
        
        files = (try? FileManager.default.contentsOfDirectory(at: folderURL, includingPropertiesForKeys: nil)) ?? []
    }

    func saveImage(_ image: UIImage) {
        let path = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)[0]
        let folderURL = path.appendingPathComponent(folder.name)

        try? FileManager.default.createDirectory(at: folderURL, withIntermediateDirectories: true)

        let fileURL = folderURL.appendingPathComponent(UUID().uuidString + ".jpg")

        if let data = image.jpegData(compressionQuality: 0.8) {
            try? data.write(to: fileURL)
            loadFiles()
        }
    }

    func saveFile(_ url: URL) {
        let path = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)[0]
        let folderURL = path.appendingPathComponent(folder.name)

        try? FileManager.default.createDirectory(at: folderURL, withIntermediateDirectories: true)

        let destURL = folderURL.appendingPathComponent(url.lastPathComponent)

        try? FileManager.default.copyItem(at: url, to: destURL)
        loadFiles()
    }

    func deleteFile(_ url: URL) {
        try? FileManager.default.removeItem(at: url)
        loadFiles()
    }

    func delete(at offsets: IndexSet) {
        for index in offsets {
            deleteFile(files[index])
        }
    }
}
