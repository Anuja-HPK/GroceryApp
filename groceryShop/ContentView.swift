//
//  ContentView.swift
//  groceryShop
//
//  Created by Anuja Hapukotuwa on 2025-10-23.
//

import SwiftUI

struct ContentView: View {
    @StateObject private var itemViewModel = ItemViewModel()
    
    var body: some View {
        
        NavigationStack {
           
            List(itemViewModel.items) { item in
                VStack
                HStack(spacing: 16) {
                    
                    Text(item.image)
                        .font(.system(size: 50))
                        .frame(width: 60)

                    
                    VStack(alignment: .leading, spacing: 4) {
                        Text(item.name)
                            .font(.headline)
                            .fontWeight(.medium)
                        
                        
                        Text(String(format: "$%.1f", item.price))
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                    }
                    
                    Spacer()
                    
                    HStack(spacing: 12) {
                        Button(action: {
                            itemViewModel.decreaseCount(for: item)
                        }) {
                            Image(systemName: "minus")
                                .foregroundColor(.primary)
                        }
                        .disabled(item.count == 0)
                        
                        Button(action: {
                            itemViewModel.increaseCount(for: item)
                        }) {
                            Image(systemName: "plus")
                                .foregroundColor(.primary)
                        }
                    }
                    .padding(.vertical, 8)
                    .padding(.horizontal, 12)
                    .background(Color(.systemGray6))
                    .clipShape(RoundedRectangle(cornerRadius: 10))
                    .buttonStyle(.borderless)
                    
                   
                    Text("\(item.count)")
                        .font(.title3)
                        .fontWeight(.medium)
                        .frame(minWidth: 30, alignment: .trailing)
                }
                .padding(.vertical, 8)
            }
            .listStyle(.plain) // Use .plain to get the horizontal line separators
            .navigationTitle("Buy Fresh Groceries")
        }
    }
}

#Preview {
    ContentView()
}
