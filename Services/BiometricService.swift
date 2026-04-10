import Foundation
import LocalAuthentication

class BiometricService {

    func authenticate(completion: @escaping (Bool) -> Void) {
        
        let context = LAContext()
        var error: NSError?

        // check if biometric available
        if context.canEvaluatePolicy(.deviceOwnerAuthenticationWithBiometrics, error: &error) {
            
            let reason = "Unlock your secure folder"

            context.evaluatePolicy(.deviceOwnerAuthenticationWithBiometrics, localizedReason: reason) { success, _ in
                
                DispatchQueue.main.async {
                    completion(success)
                }
            }
        } else {
            completion(false)
        }
    }
}
