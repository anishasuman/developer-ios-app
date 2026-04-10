import Foundation

class FileServices {

    func saveImage(data: Data, name: String) -> String {

        let folder = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)[0]

        let fileURL = folder.appendingPathComponent(name)

        try? data.write(to: fileURL)

        return fileURL.path
    }
}
