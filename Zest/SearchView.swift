//
//  SearchView.swift
//  Zest
//
//  Created by Development Laptop on 2025-10-29.
//

import SwiftUI

struct SearchView: View {
    
    @State private var searchText: String = ""
    
    var body: some View {
        NavigationStack {
        }
        .navigationTitle("Zest")
        .searchable(text: $searchText,
                    prompt: "Search by ingredient (e.g. chicken)")
    }
}

#Preview {
    SearchView()
}
