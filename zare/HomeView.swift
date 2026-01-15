//
//  HomeView.swift
//  zare
//
//  Created by nora ounoughi on 13/01/2026.
//

import SwiftUI

struct HomeView: View {
    @EnvironmentObject private var router: AppRouter

    var body: some View {
        VStack(spacing: 16) {
            Text("HOME")
                .font(.largeTitle).bold()

            Button("Écrire aujourd’hui") {
                router.go(.write)
            }

            Button("Voir l’historique") {
                router.go(.history)
            }
        }
        .padding()
    }
}


#Preview {
    let router = AppRouter()
    router.page = .home

    return HomeView()
        .environmentObject(router)
}
