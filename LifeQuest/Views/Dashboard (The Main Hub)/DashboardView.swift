//
//  CharacterViewModel.swift
//  LifeQuest
//
//  Created by Icy on 9/8/26.
//


import SwiftUI

struct DashboardView: View {

    @EnvironmentObject var characterVM: CharacterViewModel
    @EnvironmentObject var questVM: QuestViewModel
    @EnvironmentObject var shopVM: ShopViewModel

    var body: some View {
        GeometryReader { geometry in
            NavigationStack {
                ZStack {
                    Color("BgColor")
                        .ignoresSafeArea()

                    if geometry.size.width > geometry.size.height {
                        landscapeLayout(geometry: geometry)
                    } else {
                        portraitLayout
                    }
                }
                .navigationTitle("Dashboard")
                .toolbarBackground(Color("BgColor"), for: .navigationBar)
                .toolbarBackground(.visible, for: .navigationBar)
            }
        }
    }

    private var portraitLayout: some View {
        VStack(spacing: 0) {

            statsSection

            Spacer(minLength: 10)

            dashboardArtwork(height: 160)

            Spacer(minLength: 10)

            navigationButtons
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }

    private func landscapeLayout(geometry: GeometryProxy) -> some View {
        VStack(spacing: 4) {

            HStack(spacing: 8) {

                statsSection
                    .frame(width: geometry.size.width * 0.48)
                    .scaleEffect(0.75, anchor: .top)
                    .frame(
                        width: geometry.size.width * 0.48,
                        height: geometry.size.height * 0.72,
                        alignment: .top
                    )

                dashboardArtwork(height: geometry.size.height * 0.60)
                    .frame(maxWidth: .infinity)
            }
            .frame(maxHeight: .infinity, alignment: .top)

            navigationButtons
                .padding(.vertical, 0)
        }
        .padding(.horizontal, 8)
        .padding(.vertical, 4)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }

    private var statsSection: some View {
        VStack(spacing: 12) {

            HStack {
                Text("Level: \(characterVM.character.level)")
                    .font(.system(size: 28, weight: .bold, design: .rounded))
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .shadow(color: .black, radius: 0)
                    .foregroundColor(Color("BaseFontColor"))

                ZStack {
                    ForEach(0..<8) { i in
                        Text("Gold: \(characterVM.character.gold)")
                            .font(.title2)
                            .fontWeight(.semibold)
                            .tracking(1.5)
                            .foregroundColor(.goldOutline)
                            .offset(
                                x: 1 * cos(Double(i) * .pi / 4),
                                y: 1 * sin(Double(i) * .pi / 4)
                            )
                    }

                    Text("Gold: \(characterVM.character.gold)")
                        .font(.title2)
                        .fontWeight(.semibold)
                        .tracking(1.5)
                        .foregroundColor(Color.yellow)
                }
            }

            StatMeterView(
                title: "XP",
                current: characterVM.character.currentXP,
                max: 1000,
                color: Color.greenHP
            )

            Divider()
                .padding(.vertical, 4)

            VStack(spacing: 12) {
                StatMeterView(
                    title: "Strength",
                    current: characterVM.character.strength,
                    max: 99,
                    color: Color.redSt
                )

                StatMeterView(
                    title: "Focus",
                    current: characterVM.character.focus,
                    max: 99,
                    color: Color.yellowF
                )

                StatMeterView(
                    title: "Intelligence",
                    current: characterVM.character.intelligence,
                    max: 99,
                    color: Color.blueI
                )

                StatMeterView(
                    title: "Charisma",
                    current: characterVM.character.charisma,
                    max: 99,
                    color: Color.purpleC
                )
            }
        }
        .padding(.horizontal)
    }

    private func dashboardArtwork(height: CGFloat) -> some View {
        GeometryReader { geometry in
            Image("DashboardArt")
                .resizable()
                .scaledToFill()
                .frame(
                    width: geometry.size.width,
                    height: geometry.size.height * 1.3
                )
                .offset(y: 20)
        }
        .frame(height: height)
        .clipped()
        .padding(.horizontal)
    }

    private var navigationButtons: some View {
        HStack(spacing: 20) {

            NavigationLink(destination: QuestBoardView()) {
                Text("Quest Board")
                    .fontWeight(.semibold)
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.blueButton)
                    .clipShape(RoundedRectangle(cornerRadius: 10))
            }
            .accessibilityIdentifier("QuestBoardViewButton")

            NavigationLink(destination: ShopView()) {
                Text("Reward Shop")
                    .fontWeight(.semibold)
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.blueButton)
                    .clipShape(RoundedRectangle(cornerRadius: 10))
            }
            .accessibilityIdentifier("ShopViewButton")
        }
        .padding()
    }
}

#Preview {
    let previewCharacterVM = CharacterViewModel()

    previewCharacterVM.addGold(amount: 500)
    previewCharacterVM.gainXP(amount: 2500)
    previewCharacterVM.addStat(category: .strength, amount: 30)
    previewCharacterVM.addStat(category: .focus, amount: 25)
    previewCharacterVM.addStat(category: .intelligence, amount: 70)
    previewCharacterVM.addStat(category: .charisma, amount: 25)

    return DashboardView()
        .environmentObject(previewCharacterVM)
        .environmentObject(QuestViewModel())
        .environmentObject(ShopViewModel())
}
