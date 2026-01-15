//
//  AppRouter.swift
//  zare
//
//  Created by nora ounoughi on 13/01/2026.
//
// Cerveau de l'app 
import SwiftUI

/// Les pages principales de l'app (navigation sans NavigationLink)
enum AppPage: Equatable {
    case home
    case write
    case thanks
    case history
    case settings
}

/// Routeur central : c'est lui qui décide quelle page afficher
@MainActor
final class AppRouter: ObservableObject {
    @Published var page: AppPage = .home

    /// Navigation simple (tu peux l'enrichir plus tard)
    func go(_ page: AppPage) {
        self.page = page
    }
}
