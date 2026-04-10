Hi 👋
This is my iOS project where I built a **Developer IOS App** using SwiftUI.
The main idea behind this app is simple — to let users **store their personal files safely inside folders with proper security**.

I created this project to learn how real apps handle **security, file storage, and authentication** in iOS.

💡 What this app does

This app allows users to:

* Create folders
* Store files (images, documents, etc.)
* Protect folders using **password or Face ID**
* Access files only after proper authentication

📂 Main Features

🗂️ Folder Management

* Create new folders
* Rename folders
* Delete folders
* Convert:

  * Normal → Secure folder
  * Secure → Normal folder

🔐 Security Features (Important Part)

This was the most interesting part of my project:

* User can set a **custom password**
* Or enable **Face ID / Touch ID**
* Folder opens only after successful authentication

👉 I used:

* **Keychain** → to store passwords securely (not plain text)
* **LocalAuthentication** → for Face ID / Touch ID

📁 File Handling

Inside each folder, user can:

* Add files using:

  * 📸 Camera
  * 🖼️ Photo Library
  * 📄 File Picker

* Files are stored locally using **FileManager**

* Data remains saved even after restarting the app

🖼️ File Display

* User can switch between:

  * Grid view
  * List view

* Images show preview thumbnails

* Other files show icons

🔄 Smart Behaviors

* ⏱️ Folder auto-locks after 15 seconds
* 🔒 App locks when it goes to background
* User must authenticate again

🎨 UI Experience

* Clean and simple design using SwiftUI
* Light / Dark mode support 🌙☀️
* Smooth touch effects (bubble animation)
* Easy to use for beginners

🛠️ Technologies I Used

* SwiftUI
* UIKit (for Image Picker)
* LocalAuthentication
* FileManager
* Keychain

📂 Project Structure (Simple View)

id="0xj3xk"
Views → UI screens (Home, Folder, Create)
Models → Folder data
Services → Keychain & security logic
Assets → App icon and resources

🚀 What I Learned

Through this project, I learned:

* How to build UI using SwiftUI
* How to store files locally
* How to implement **secure authentication**
* How to handle **app lifecycle events**
* How to think like a real app developer

🔐 Why this project is special

Instead of just UI, I focused on:

* Real-world use case (privacy & security)
* Secure password storage (Keychain)
* Biometric authentication
* Auto-lock logic

---

🧪 How to Run

1. Open project in Xcode
2. Select simulator or iPhone
3. Run the app ▶️

👩‍💻 About Me
I’m currently learning iOS development and building projects to improve my skills.
This project is part of my journey to become a better developer 🚀

🌟 Final Note

This project is not just about making an app,
it’s about understanding how **real secure apps work behind the scenes**.

👉 Thank you for checking my project 😊
# developer-ios-app
Secure iOS app using SwiftUI with password &amp; Face ID authentication for safely storing personal files.
