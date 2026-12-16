//
//  ShopView.swift
//  LifeQuest
//
//  Created by Brigitte on 9/8/26.
//

import SwiftUI

struct ShopView: View {
    @EnvironmentObject private var shopViewModel: ShopViewModel
    @EnvironmentObject private var characterViewModel: CharacterViewModel
    
    @State private var isShowingAddReward = false
    
    var body: some View {
        NavigationView {
            ZStack {
                Color("BgColor")
                    .ignoresSafeArea()
                
                VStack {
                    HStack {
                        ZStack {
                            ForEach(0..<8) { i in
                                Image(systemName: "circle.grid.hex.fill")
                                    .font(.title)
                                    .foregroundColor(Color.goldOutline)
                                    .offset(
                                        x: 1.4 * cos(Double(i) * .pi / 4),
                                        y: 1.4 * sin(Double(i) * .pi / 4)
                                    )
                            }

                            Image(systemName: "circle.grid.hex.fill")
                                .font(.title)
                                .foregroundColor(Color.yellow)
                        }
                        Text("Available Gold: \(characterViewModel.character.gold)")
                            .font(.title2)
                            .bold()
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding()
                    .background(Color.blueButton.opacity(0.12))
                    .cornerRadius(12)
                    .padding(.horizontal)
                    .padding(.top, 8)
                    
                    List {
                        if shopViewModel.availableRewards.isEmpty {
                            Text("No rewards available. Time to add some motivation!")
                                .foregroundColor(.secondary)
                                .italic()
                                .listRowSeparator(.hidden)
                                .listRowBackground(Color.clear)
                        } else {
                            ForEach(shopViewModel.availableRewards) { reward in
                                RewardRowView(reward: reward)
                                    .listRowSeparator(.hidden)
                                    .padding(.vertical, 2)
                                    .listRowBackground(Color.clear)
                            }
                        }
                    }
                    .listStyle(.plain)
                    .scrollContentBackground(.hidden)
                    .background(Color.clear)
                }
            }
            .navigationTitle("Reward Shop")
            .toolbar{
                ToolbarItem(placement: .primaryAction){
                    Button(action: {
                        isShowingAddReward = true
                    }){
                        Image(systemName: "plus")
                            .font(.system(size: 22, weight: .bold))
                            .foregroundColor(Color.blueButton)
                    }
                    .accessibilityIdentifier("AddRewardButton")
                }
            }
            .sheet(isPresented: $isShowingAddReward){
                AddRewardSheet()
            }
        }
    }
}

#Preview("Shop View") {
    let previewShopVM = ShopViewModel()
    let previewCharVM = CharacterViewModel()
    previewCharVM.character.gold = 120
    previewShopVM.availableRewards = [.mockReward]
    return ShopView()
        .environmentObject(previewShopVM)
        .environmentObject(previewCharVM)
}
