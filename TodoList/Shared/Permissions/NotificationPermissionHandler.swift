//
//  NotificationPermissionHandler.swift
//  TodoList
//
//  Created by Pham Viet Hung on 1/12/26.
//

import Foundation
import UserNotifications


@Observable
class NotificationPermissionHandler {
    var isNotificationGranted: Bool = false
    
    func requestPermission() async {
        let center = UNUserNotificationCenter.current()
        do {
            try await center.requestAuthorization(options: [.alert, .sound, .badge])
        } catch  {
            CommonPermissionUtils.openAppSettings()
        }
        let authorizationStatus = await center.notificationSettings().authorizationStatus
        isNotificationGranted = authorizationStatus == .authorized
    }
    
    func checkPermission() async {
        let center = UNUserNotificationCenter.current()
        let settings = await center.notificationSettings()
        let isGranted = settings.authorizationStatus == .authorized
        isNotificationGranted = isGranted
    }
}
