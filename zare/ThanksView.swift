//
//  ThanksView.swift
//  zare
//
//  Created by nora ounoughi on 13/01/2026.
//

import SwiftUI

struct ThanksView: View {
    @EnvironmentObject private var router: AppRouter

    var body: some View {
        VStack(spacing: 16) {
            Text("THANKS")
                .font(.largeTitle).bold()

            Text("Message de remerciement + citation (plus tard)")
                .multilineTextAlignment(.center)

            Button("Suite → Historique") {
                router.go(.history)
            }
        }
        .padding()
    }
}

#Preview {
    let router = AppRouter()
    router.page = .thanks

    return ThanksView()
        .environmentObject(router)
}
