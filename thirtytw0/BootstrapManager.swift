
import Foundation

final class BootstrapManager {

    static let shared = BootstrapManager()

    enum State {
        case notInstalled
        case installing
        case installed
        case failed(String)
    }

    private(set) var state: State = .notInstalled

    private init() {}

    var isInstalled: Bool {
        if case .installed = state {
            return true
        }
        return false
    }
}
