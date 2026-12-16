//
//  QuestBoardView.swift
//  LifeQuest
//
//  Created by Brigitte on 9/8/26.
//

import SwiftUI

struct QuestBoardView: View {

    @EnvironmentObject private var viewModel: QuestViewModel
    @State private var isShowingAddQuest: Bool = false

    var body: some View {
        GeometryReader { geometry in
            NavigationView {
                ZStack {
                    Color("BgColor")
                        .ignoresSafeArea()

                    List {
                        if viewModel.activeQuests.isEmpty {
                            Text("No active quests. Time to start a new One!")
                                .foregroundColor(.secondary)
                                .italic()
                                .listRowSeparator(.hidden)
                                .listRowBackground(Color.clear)
                        } else {
                            ForEach(viewModel.activeQuests) { quest in
                                QuestRowView(quest: quest)
                                    .listRowSeparator(.hidden)
                                    .listRowBackground(Color.clear)
                                    .padding(.vertical, geometry.size.width > geometry.size.height ? 0 : 2)
                            }
                        }
                    }
                    .listStyle(.plain)
                    .scrollContentBackground(.hidden)
                    .background(Color.clear)
                }
                .navigationTitle("Quest Board")
                .toolbar {
                    ToolbarItem(placement: .primaryAction) {
                        Button(action: {
                            isShowingAddQuest = true
                        }) {
                            Image(systemName: "plus")
                                .font(.system(size: 22, weight: .bold))
                                .foregroundColor(Color.blueButton)
                        }
                        .accessibilityIdentifier("AddQuestButton")
                    }
                }
                .sheet(isPresented: $isShowingAddQuest) {
                    AddQuestSheet()
                }
            }
        }
    }
}

#Preview {
    let previewViewModel = QuestViewModel(
        clock: SystemClock(),
        session: URLSession.shared
    )

    previewViewModel.activeQuests = [
        .dailyMock,
        .weeklyMock,
        .dailyCompletedMock,
        .dailyUpcomingMock,
        .dailyAbandonedMock,
        .dailyAbandonedMock2,
        .dailyAbandonedMock5,
        .weeklyAbandonedMock20,
        
    ]

    return QuestBoardView()
        .environmentObject(previewViewModel)
}
