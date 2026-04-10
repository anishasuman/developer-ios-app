import Foundation

struct FileItem: Identifiable, Codable {
    var id = UUID()
    var name: String
    var path: String
}
