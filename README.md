# 🔐 Secure Folder iOS App

Hello! 👋
I’m excited to share my iOS project where I created a Secure Folder App using **SwiftUI**.

The idea behind this app is simple yet important — to give users a safe place to store their personal files inside folders protected by passwords and biometric authentication. It’s all about **privacy and convenience**.

---

## 💡 My Thought Process & Approach

I wanted to build more than just a pretty interface. My goal was to create something that feels like a real, reliable app you’d use daily.

* Clean separation of UI and business logic for maintainability
* Strong focus on security using Keychain and biometric authentication
* Practical file storage via FileManager
* Real-world app behaviors like auto-lock and background security to protect user data

---

## 📂 How the Project is Organized

### 🟦 Models

#### 📄 Folder.swift

This manages folder details such as its name, whether it’s secure, and if biometrics are enabled. It helps keep everything organized and easy to work with.

---

### 🟩 Views

#### 📄 HomeView.swift

This is the main hub where users see all their folders. Here they can open, rename, delete, or toggle folder security. The app also auto-locks folders after 15 seconds of inactivity and when it goes to the background, keeping data safe.

#### 📄 CreateFolderView.swift

A straightforward screen to create new folders, with options to name them, enable security, and set passwords or biometrics.

#### 📄 FolderDetailView.swift

Inside a folder, users can view files in grid or list formats, add new files from camera, gallery, or file picker, and delete files as needed.

#### 📄 FileItemView.swift

Displays individual files with either a preview or an icon, making it easy to recognize content at a glance.

#### 📄 ImagePicker.swift & FilePicker.swift

These handle selecting images or documents using native iOS tools seamlessly integrated with SwiftUI.

---

### 🟨 Services

#### 📄 KeychainHelper.swift

Responsible for securely storing passwords so they’re never saved in plain text, adding a strong layer of protection.

---

## 🔐 Security Features

* Passwords securely stored in Keychain
* Biometric authentication support (Face ID / Touch ID)
* Auto-lock after inactivity
* Immediate lock when app moves to background

---

## 📦 Data Storage

* Files managed with FileManager
* Folder metadata saved in UserDefaults for quick access

---

## 🔄 User Flow at a Glance

* Create a folder
* Choose if it’s secure or normal
* Add files inside
* Open the folder with authentication if secured
* Auto-lock kicks in after 15 seconds of inactivity

---

## 🎨 UI Highlights

* Clean, modern SwiftUI design
* Supports light and dark mode
* Touch feedback animations for a smooth experience
* Card-style folder layout for easy browsing

---

## 🚀 What I Learned Through Building This

* Deepened my SwiftUI skills
* Gained hands-on experience with file handling via FileManager
* Implemented secure password storage with Keychain
* Worked with biometric authentication APIs
* Learned how to manage app lifecycle events effectively

---

## ⚠️ Challenges & How I Overcame Them

This project was a fantastic learning journey because I faced and solved several real issues:

* Folder not opening despite correct password: Fixed by correctly fetching and comparing passwords from Keychain and resetting states after attempts.
* Biometric authentication not triggering: Added a fallback to password authentication and ensured device capability checks were in place.
* App icon build errors: Resolved by properly configuring AppIcon assets inside the project.
* Files not showing after adding: Ensured UI refreshed by reloading file data correctly after additions.
* Image picker integration issues: Used UIKit bridging with UIViewControllerRepresentable for smooth camera and gallery access.
* Auto-lock timer glitches: Managed timer lifecycle carefully to ensure it worked as expected.

---

## 💥 What This Project Demonstrates

* Practical problem-solving and debugging skills
* Strong understanding of iOS security best practices
* Ability to create user-friendly yet secure applications
* Careful attention to detail and edge cases

---

## 🧪 How to Try It Yourself

1. Open the project in Xcode
2. Select a simulator or a physical device
3. Hit Run and explore the app! ▶️

---

## 👩‍💻 About Me

Hi! I’m **Anisha Kumari**. I’m passionate about learning iOS development and enjoy building apps that solve real problems and keep user data safe.

---

## ⭐ Thoughts

This project isn’t just code — it’s a reflection of how secure, thoughtful apps should be built in the real world. I hope it shows my commitment to both user experience and security.
