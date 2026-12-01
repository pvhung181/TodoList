//
//  Common.swift
//  TodoList
//
//  Created by Pham Viet Hung on 1/12/26.
//

import Foundation
import UIKit

class CommonPermissionUtils {
    static func openAppSettings() {
        guard let settingsURL = URL(string: UIApplication.openSettingsURLString) else {
            return
        }

        UIApplication.shared.open(settingsURL) { result in
            
        }
    }
}
