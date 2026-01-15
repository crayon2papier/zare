//
//  HistoryView.swift
//  zare
//
//  Created by nora ounoughi on 13/01/2026.
//

import SwiftUI

struct HistoryView: View {
    @EnvironmentObject private var router: AppRouter

    var body: some View {
        VStack(spacing: 16) {
            Text("HISTORY")
                .font(.largeTitle).bold()

            HStack(spacing: 12) {
                Button("Écrire") {
                    router.go(.write)
                }
                Button("Réglages") {
                    router.go(.settings)
                }
            }

            Button("Retour Home (debug)") {
                router.go(.home)
            }
            
            // Ajouter sheet presentation qd on clique sur les cards
        }
        .padding()
    }
}

#Preview {
    let router = AppRouter()
    router.page = .history

    return HistoryView()
        .environmentObject(router)
}
