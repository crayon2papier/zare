//
//  WriteView.swift
//  zare
//
//  Created by nora ounoughi on 13/01/2026.
//

import SwiftUI

struct WriteView: View {
    @EnvironmentObject private var router: AppRouter

    var body: some View {
        VStack(spacing: 16) {
            Text("WRITE")
                .font(.largeTitle).bold()

            Button("Enregistrer") {
                router.go(.thanks)
            }

            Button("Retour Home (debug)") {
                router.go(.home)
            }
        }
        .padding()
    }
}


#Preview {
    let router = AppRouter()
    router.page = .write

    return WriteView()
        .environmentObject(router)
}
