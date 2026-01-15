//
//  SettingsView.swift
//  zare
//
//  Created by nora ounoughi on 13/01/2026.
//

import SwiftUI

struct SettingsView: View {
    @EnvironmentObject private var router: AppRouter

    var body: some View {
        VStack(spacing: 16) {
            Text("SETTINGS")
                .font(.largeTitle).bold()

            Text("Thème / citation / notif (plus tard)")

            Button("Fermer → Historique") {
                router.go(.history)
            }
        }
        .padding()
    }
}


#Preview {
    let router = AppRouter()
    router.page = .settings

    return SettingsView()
        .environmentObject(router)
}
