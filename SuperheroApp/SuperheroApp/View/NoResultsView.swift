//
//  NoResultsView.swift
//  SuperheroApp
//
//  Created by Kapil Maharjan on 31/5/2025.
//

import Foundation
import SwiftUI

struct NoResultsView : View{
    let searchText: String
    
    var body: some View {
        GeometryReader{ geometry in
            VStack {
                Spacer().frame(height: geometry.size.height/4)
                
                VStack(spacing: 8) {
                    Text("Oh No!")
                        .font(.title2)
                        .foregroundColor(.red)
                        .accessibilityLabel("Oh No")
                    
                    Text("No results found for \"\(searchText)\"")
                        .font(.subheadline)
                        .foregroundColor(.black.opacity(0.7))
                }
                .frame(maxWidth: .infinity)
                .frame(height: 150)
                .background(Color(.systemGray6)) // Light gray
                .cornerRadius(12)
                .overlay(
                    RoundedRectangle(cornerRadius: 12)
                        .stroke(Color.gray, lineWidth: 1)
                )
                .padding(.horizontal, 32)
                
                Spacer()
            }
            
        }
    }
}
#Preview {
    NoResultsView(searchText: "Batman")
}
