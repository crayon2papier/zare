//
//  AppRootView.swift
//  zare
//
//  Created by nora ounoughi on 13/01/2026.
//

import SwiftUI

struct AppRootView: View {
    @EnvironmentObject private var router: AppRouter

    var body: some View {
        ZStack {
            switch router.page {
            case .home:
                HomeView()

            case .write:
                WriteView()

            case .thanks:
                ThanksView()

            case .history:
                HistoryView()

            case .settings:
                SettingsView()
            }
        }
        .animation(.easeInOut(duration: 0.25), value: router.page)
    }
}

#Preview {
    AppRootView()
        .environmentObject(AppRouter())
}

