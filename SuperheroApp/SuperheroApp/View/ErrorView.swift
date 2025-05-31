//
//  NoResultsView.swift
//  SuperheroApp
//
//  Created by Kapil Maharjan on 31/5/2025.
//

import Foundation
import SwiftUI

struct ErrorView : View{
    let errorMessage: String
    
    var body: some View {
        GeometryReader{ geometry in
            VStack {
                Spacer().frame(height: geometry.size.height/4)
                
                VStack(spacing: 8) {
                    Text("Error")
                        .font(.title2)
                        .foregroundColor(.red)
                        .bold()
                        .accessibilityLabel("Error")
                    
                    Text(errorMessage)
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
    ErrorView(errorMessage: "Server Error")
}
