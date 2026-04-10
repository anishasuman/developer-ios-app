import SwiftUI

struct FileItemView: View {
    
    var file: URL

    var body: some View {
        VStack {
            
            if ["jpg","png"].contains(file.pathExtension.lowercased()) {
                Image(uiImage: UIImage(contentsOfFile: file.path) ?? UIImage())
                    .resizable()
                    .frame(width: 80, height: 80)
            } else {
                Image(systemName: "doc.fill")
                    .font(.largeTitle)
            }

            Text(file.lastPathComponent)
                .font(.caption)
        }
    }
}
