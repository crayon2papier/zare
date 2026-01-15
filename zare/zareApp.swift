//
//  zareApp.swift
//  zare
//
//  Created by nora ounoughi on 12/01/2026.
//

import SwiftUI

@main
struct zareApp: App {
    
    @StateObject private var router = AppRouter()
    
    var body: some Scene {
        WindowGroup {
            AppRootView()
                .environmentObject(router)
        }
    }
}
